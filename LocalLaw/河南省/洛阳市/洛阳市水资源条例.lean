import Std

/- 《洛阳市水资源条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市水资源条例»

/- 原文
第二十九条　高新、伊滨（经开）、龙门等功能区管委会按照管理权限和职能，参照本条例规定，履行水资源的保护管理职责。
-/

/- 全文。所列功能区管委会依权限和职能参照履行水资源保护管理职责。 -/
def functionalZoneWater29 (functionalZoneCommittee withinManagementPower waterResourceProtection : Bool) : Bool := functionalZoneCommittee && withinManagementPower && waterResourceProtection
theorem functionalZoneWater29Positive : functionalZoneWater29 true true true = true := rfl
example : functionalZoneWater29 true true true = true := rfl
example : functionalZoneWater29 true false true = false := rfl

end LocalLaw.«河南省».«洛阳市».«洛阳市水资源条例»
