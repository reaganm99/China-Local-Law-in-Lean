import Std

/- 《大连市城市绿化管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市城市绿化管理条例»

/- 原文
第十三条　城市绿化工程建设资金，按照下列途径解决：
（一）城市管理主管部门负责建设、改造的园林绿化工程项目，由市及区（市）、县政府统筹安排；
（二）城市新建、扩建、改建区内的园林绿化，除应当由城市管理主管部门承担的部分外，应当由建设单位在基本建设工程投资中列支；
（三）厂区、院区内的园林绿化，由单位在自有资金中解决；
（四）居住区绿化，由开发建设或者产权单位负责投资。
-/

/- 第二项。新建、扩建或改建区绿化资金中，按规定由主管部门承担的部分排除在建设单位基本建设工程投资列支义务之外 -/
def chargeGreeneryToConstructionBudget
    (inNewExpandedOrRenovatedArea authorityShare : Bool) : Bool :=
  inNewExpandedOrRenovatedArea && !authorityShare

theorem authorityShareExcludedFromDeveloperBudget (inArea : Bool) :
    chargeGreeneryToConstructionBudget inArea true = false := by
  cases inArea <;> rfl

example : chargeGreeneryToConstructionBudget true false = true := rfl
example : chargeGreeneryToConstructionBudget false false = false := rfl

/- 原文
第十五条　城市绿化的养护管理工作按照下列规定分工负责：
（一）城市公共绿地、防护绿地、风景林地和风景名胜区绿地等，由城市管理主管部门的所属机构负责养护管理；
（二）居住区绿地，已实行物业管理的，由物业管理单位负责养护管理。未实行物业管理的，由房屋管理单位负责养护管理。无房屋管理单位的，由区（市）、县政府根据实际情况确定的单位负责养护管理；
（三）各单位厂区、院区内绿地，由各单位负责养护管理；
（四）军事禁区、管理区内的绿地，城市管理主管部门同部队协商确定养护管理责任；
（五）城镇居民自有庭院内的花草树木，由所有人或者受委托人负责养护管理。
城市管理主管部门对绿化养护管理负责监督检查，并给予技术指导。
-/

/- 第一款第二项。居住区绿地有物业管理时由物业管理单位负责，未实行物业管理时先看有无房屋管理单位 -/
inductive GreeneryCaretaker where
  | propertyManager | housingManager | localGovernmentDesignee
  deriving DecidableEq

def residentialGreeneryCaretaker (propertyManagement housingManager : Bool) :
    GreeneryCaretaker :=
  if propertyManagement then .propertyManager
  else if housingManager then .housingManager
  else .localGovernmentDesignee

theorem residentialGreeneryFallback :
    residentialGreeneryCaretaker false false = .localGovernmentDesignee := rfl

example : residentialGreeneryCaretaker false true = .housingManager := rfl
example : residentialGreeneryCaretaker true true ≠ .housingManager := by decide

end LocalLaw.«辽宁省».«大连市».«大连市城市绿化管理条例»
