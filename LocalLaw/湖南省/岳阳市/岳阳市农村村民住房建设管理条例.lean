import Std

/- 《岳阳市农村村民住房建设管理条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市农村村民住房建设管理条例»

/- 原文
第二条　本条例适用于本市行政区域内城镇（集镇）规划建设用地范围以外的集体土地上农村村民新建、改建和扩建住房（以下简称村民住房建设）及其管理和监督。
-/

/- 村民住房建设的空间适用范围。本市城镇规划建设用地以外的集体土地上村民新建改建扩建住房及相关监督管理适用 -/
def villageHousingCovered (inCity outsidePlannedLand collectiveLand villageHousing : Bool) : Bool :=
  inCity && outsidePlannedLand && collectiveLand && villageHousing

theorem plannedLandExcluded (inCity collectiveLand villageHousing : Bool) :
    villageHousingCovered inCity false collectiveLand villageHousing = false := by
  cases inCity <;> rfl

example : villageHousingCovered true true true true = true := rfl
example : villageHousingCovered true true false true = false := rfl

/- 原文
第十三条　村民住房建设选址禁止在下列区域选址：
（一）永久基本农田和国家一级生态公益林地；
（二）山洪地质灾害易发地段和地下采空区；
（三）行洪、灌溉、排涝通道等水利设施管理范围；
（四）饮用水水源一级保护区；
（五）公路建筑控制区和铁路建筑限界范围；
（六）历史文化名镇、名村核心保护区和历史文化街区；
（七）供水、供电、供气和通讯等设施管理范围；
（八）需修复的污染或者有污染风险的地块；
（九）法律、法规规定的其他禁止住房建设区域。
-/

/- 村民住房禁止选址。永久基本农田或历史文化名村核心保护区属于列明的禁止选址 -/
def prohibitedHousingSite (permanentFarmland historicVillageCore : Bool) : Bool :=
  permanentFarmland || historicVillageCore

theorem permanentFarmlandProhibited (historicVillageCore : Bool) :
    prohibitedHousingSite true historicVillageCore = true := rfl

example : prohibitedHousingSite false true = true := rfl
example : prohibitedHousingSite false false = false := rfl

end LocalLaw.«湖南省».«岳阳市».«岳阳市农村村民住房建设管理条例»
