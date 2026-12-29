#include "ScriptMgr.h"
#include "Chat.h"
#include "DB2Stores.h"
#include "Item.h"
#include "ObjectMgr.h"
#include "Player.h"

class addheritage_commandscript : public CommandScript
{
public:
    addheritage_commandscript() : CommandScript("addheritage_commandscript") { }

    std::vector<ChatCommand> GetCommands() const override
    {
        static std::vector<ChatCommand> commandTable =
        {
            { "addheritage", rbac::RBAC_PERM_COMMAND_ADDITEM, false, &HandleAddHeritageCommand, "" },
        };
        return commandTable;
    }

    static uint32 WeaponMask(uint8 cls)
    {
        auto mask = [](std::initializer_list<uint32> list)
        {
            uint32 result = 0;
            for (uint32 subClass : list)
                result |= 1 << subClass;
            return result;
        };

        switch (cls)
        {
            case CLASS_WARRIOR:      return mask({ 0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 18 });
            case CLASS_PALADIN:      return mask({ 0, 1, 4, 5, 6, 7, 8 });
            case CLASS_HUNTER:       return mask({ 0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 18 });
            case CLASS_ROGUE:        return mask({ 0, 2, 3, 4, 7, 13, 15, 18 });
            case CLASS_PRIEST:       return mask({ 4, 10, 15, 19 });
            case CLASS_DEATH_KNIGHT: return mask({ 0, 1, 4, 5, 6, 7, 8 });
            case CLASS_SHAMAN:       return mask({ 0, 1, 4, 5, 10, 13, 15 });
            case CLASS_MAGE:
            case CLASS_WARLOCK:      return mask({ 7, 10, 15, 19 });
            case CLASS_MONK:         return mask({ 0, 4, 6, 7, 10, 13 });
            case CLASS_DRUID:        return mask({ 4, 5, 6, 10, 13, 15 });
            default:                 return 0;
        }
    }

    static uint32 ArmorSubClass(uint8 cls)
    {
        switch (cls)
        {
            case CLASS_WARRIOR:
            case CLASS_PALADIN:
            case CLASS_DEATH_KNIGHT: return ITEM_SUBCLASS_ARMOR_PLATE;
            case CLASS_HUNTER:
            case CLASS_SHAMAN:       return ITEM_SUBCLASS_ARMOR_MAIL;
            case CLASS_ROGUE:
            case CLASS_MONK:
            case CLASS_DRUID:        return ITEM_SUBCLASS_ARMOR_LEATHER;
            default:                 return ITEM_SUBCLASS_ARMOR_CLOTH;
        }
    }

    static bool HasUsableStat(ItemTemplate const* proto, uint8 cls)
    {
        bool str = cls == CLASS_WARRIOR || cls == CLASS_PALADIN || cls == CLASS_DEATH_KNIGHT;
        bool agi = cls == CLASS_HUNTER || cls == CLASS_ROGUE || cls == CLASS_MONK || cls == CLASS_DRUID || cls == CLASS_SHAMAN;
        bool intel = cls == CLASS_MAGE || cls == CLASS_PRIEST || cls == CLASS_WARLOCK || cls == CLASS_PALADIN ||
            cls == CLASS_SHAMAN || cls == CLASS_MONK || cls == CLASS_DRUID;

        bool hasPrimary = false;
        for (uint32 i = 0; i < MAX_ITEM_PROTO_STATS; ++i)
        {
            bool match;
            switch (proto->GetItemStatType(i))
            {
                case ITEM_MOD_STRENGTH:    match = str; break;
                case ITEM_MOD_AGILITY:     match = agi; break;
                case ITEM_MOD_INTELLECT:   match = intel; break;
                case ITEM_MOD_AGI_STR_INT: match = str || agi || intel; break;
                case ITEM_MOD_AGI_STR:     match = agi || str; break;
                case ITEM_MOD_AGI_INT:     match = agi || intel; break;
                case ITEM_MOD_STR_INT:     match = str || intel; break;
                default: continue;
            }
            if (match)
                return true;
            hasPrimary = true;
        }
        return !hasPrimary;
    }

    static bool IsForPlayer(ItemTemplate const* proto, Player const* player)
    {
        uint8 cls = player->getClass();

        if (!(proto->GetAllowableClass() & player->getClassMask()) || !(proto->GetAllowableRace() & player->getRaceMask()))
            return false;

        if (proto->GetClass() == ITEM_CLASS_WEAPON)
            return (WeaponMask(cls) & (1 << proto->GetSubClass())) && HasUsableStat(proto, cls);

        if (proto->GetClass() != ITEM_CLASS_ARMOR)
            return false;

        if (proto->GetSubClass() == ITEM_SUBCLASS_ARMOR_SHIELD)
        {
            if (cls != CLASS_WARRIOR && cls != CLASS_PALADIN && cls != CLASS_SHAMAN)
                return false;
        }
        else if (proto->GetSubClass() != ITEM_SUBCLASS_ARMOR_MISCELLANEOUS && proto->GetInventoryType() != INVTYPE_CLOAK)
        {
            if (proto->GetSubClass() != ArmorSubClass(cls))
                return false;
        }

        return HasUsableStat(proto, cls);
    }

    static bool HandleAddHeritageCommand(ChatHandler* handler, char const* /*args*/)
    {
        Player* target = handler->getSelectedPlayerOrSelf();
        if (!target)
            return false;

        uint32 added = 0;
        uint32 failed = 0;

        for (HeirloomEntry const* heirloom : sHeirloomStore)
        {
            uint32 itemId = heirloom->ItemID;
            ItemTemplate const* proto = sObjectMgr->GetItemTemplate(itemId);
            if (!proto || !IsForPlayer(proto, target) || target->HasItemCount(itemId, 1, true))
                continue;

            ItemPosCountVec dest;
            if (target->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, itemId, 1) != EQUIP_ERR_OK)
            {
                ++failed;
                continue;
            }

            if (Item* item = target->StoreNewItem(dest, itemId, true, Item::GenerateItemRandomPropertyId(itemId)))
            {
                target->SendNewItem(item, 1, true, false);
                ++added;
            }
        }

        handler->PSendSysMessage("Heritage : %u ajoutes, %u sans place (%s).", added, failed, target->GetName().c_str());
        return true;
    }
};

void AddSC_addheritage_commandscript()
{
    new addheritage_commandscript();
	//Stitch TMP
	TC_LOG_ERROR("server", "addheritage: script charge");
}
