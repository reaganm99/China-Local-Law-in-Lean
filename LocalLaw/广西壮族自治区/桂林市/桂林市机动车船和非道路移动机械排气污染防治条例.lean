import Std

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
桂林市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市机动车船和非道路移动机械排气污染防治条例»

/- 原文
第十六条　机动船舶发动机及有关设备应当由船舶检验机构进行排放检验，经检验符合法定排放标准的，方可运营。
-/

/- 机动船舶发动机及有关设备的排放检验。运营须经船舶检验机构检验且符合法定排放标准。 -/
def meetsOperationEmissionCondition (shipBodyInspection meetsStatutoryStandard : Bool) : Bool :=
  shipBodyInspection && meetsStatutoryStandard

theorem operationRequiresInspectionByShipInspectionBody (standard : Bool) :
    meetsOperationEmissionCondition false standard = false := by
  cases standard <;> decide

example : meetsOperationEmissionCondition true true = true := by decide
example : meetsOperationEmissionCondition true false = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市机动车船和非道路移动机械排气污染防治条例»
