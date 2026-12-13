import Std

/- 《无锡市房屋安全管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市房屋安全管理条例»

/- 原文
第十四条　房屋装修涉及改建、扩建或者改变外立面，依法需要办理建设工程规划许可、建筑工程施工许可等手续的，应当按照相关规定办理。
-/

/- 房屋装修涉及改建、扩建或改变外立面，且依法需要办理相关手续。用布尔参数抽象工程类型及是否依法需要办理规划许可、施工许可等手续。符合工程类型与法定要求两类条件时，触发本条的办理义务。 -/
def triggersRenovationProcedures (reconstruction extension facadeChange legallyRequired : Bool) : Bool :=
  (reconstruction || extension || facadeChange) && legallyRequired

theorem facadeChangeRequiresApplicableProcedures
    (reconstruction extension : Bool) :
    triggersRenovationProcedures reconstruction extension true true = true := by
  cases reconstruction <;> cases extension <;> decide

example : triggersRenovationProcedures false true false true = true := by decide
example : triggersRenovationProcedures false false true false = false := by decide
example : triggersRenovationProcedures false false false true = false := by decide

/- 原文
第二十条　非住宅装修投资额或者建筑面积在国家和省规定标准以下，按照本条例住宅装修规定执行。
其他非住宅装修的管理，按照国家和省、市有关规定执行。
-/

/- 非住宅装修是否适用本条例住宅装修规定。用两个布尔参数表示投资额、建筑面积分别是否符合国家和省规定的相应标准以下条件。两者之一成立时，按照本条例住宅装修规定执行。 -/
def nonResidentialRenovationUsesResidentialRules
    (investmentWithinStandards areaWithinStandards : Bool) : Bool :=
  investmentWithinStandards || areaWithinStandards

theorem qualifyingAreaSufficesForResidentialRules (investmentWithinStandards : Bool) :
    nonResidentialRenovationUsesResidentialRules investmentWithinStandards true = true := by
  cases investmentWithinStandards <;> decide

example : nonResidentialRenovationUsesResidentialRules true false = true := by decide
example : nonResidentialRenovationUsesResidentialRules false true = true := by decide
example : nonResidentialRenovationUsesResidentialRules false false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市房屋安全管理条例»


/- 《无锡市房屋安全管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市房屋安全管理条例».Extra8

/- 原文
第八条　房屋安全责任人应当承担下列房屋安全责任：
按照规划、设计的要求和房屋权属证明记载的用途合理使用房屋；
（二）定期检查、维护房屋及附属物，及时消除安全隐患；
（三）按照规定委托房屋安全鉴定；
（四）治理危险房屋；
（五）监督房屋使用人安全使用房屋；
（六）法律、法规规定的其他房屋安全责任。
-/

/- 全文。房屋责任人须履行合理使用、定检维护、消除隐患、依法委托鉴定、治理危险房屋和监督使用等责任。 -/
def buildingDutyMet8 (responsible usesAsApproved inspection maintenance hazardRemoval appraisal dangerousBuildingTreatment supervises otherLegalDuties : Bool) : Bool := responsible && usesAsApproved && inspection && maintenance && hazardRemoval && appraisal && dangerousBuildingTreatment && supervises && otherLegalDuties
theorem buildingDutyMet8Positive : buildingDutyMet8 true true true true true true true true true = true := rfl
example : buildingDutyMet8 true true true true true true true true true = true := rfl
example : buildingDutyMet8 true true true true true false true true true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市房屋安全管理条例».Extra8
