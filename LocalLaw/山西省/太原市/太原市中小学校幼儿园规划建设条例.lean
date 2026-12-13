import Std

/- 《太原市中小学校幼儿园规划建设条例》
太原市人民代表大会常务委员会 · 施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
-/

namespace LocalLaw.«山西省».«太原市».«太原市中小学校幼儿园规划建设条例»

/- 原文
第二十三条　中小学校、幼儿园建设资金按照下列渠道筹措：
（一）市、县（市、区）人民政府的财政拨款；
（二）依法征收的教育费附加、地方教育费附加和土地出让收益计提百分之十；
（三）社会组织和个人的捐资；
（四）建设单位纳入综合开发计划的建设资金；
（五）法律、法规规定的其他渠道筹措的资金。
-/

/- 土地出让收益计提。以自然数表示同一货币单位的收益和计提额，直接核对百分之十的比例，不设舍入方式 -/
def IsLandRevenueAllocation (revenue allocation : Nat) : Prop :=
  10 * allocation = revenue

theorem landRevenueAllocationUnique (revenue first second : Nat)
    (hFirst : IsLandRevenueAllocation revenue first)
    (hSecond : IsLandRevenueAllocation revenue second) : first = second := by
  unfold IsLandRevenueAllocation at hFirst hSecond
  omega

example : IsLandRevenueAllocation 2500 250 := by
  unfold IsLandRevenueAllocation
  decide

example : ¬ IsLandRevenueAllocation 2500 251 := by
  unfold IsLandRevenueAllocation
  decide

/- 原文
第四十二条　本条例施行前，建设单位配建的中小学校、幼儿园未移交教育行政部门的，由市、县（市、区）人民政府组织，经教育行政部门与建设单位协商一致，由有批准权的人民政府批准，可以收回中小学校、幼儿园的建设用地使用权。
-/

/- 施行前配建未移交情形。以布尔事实记录配建、未移交、组织、协商和批准条件 -/
def MayRecoverSchoolLand (builtBefore notTransferred governmentOrganized
    agreementReached competentApproval : Bool) : Bool :=
  builtBefore && notTransferred && governmentOrganized && agreementReached &&
    competentApproval

theorem approvalRequiredForRecovery (builtBefore notTransferred governmentOrganized
    agreementReached : Bool) :
    MayRecoverSchoolLand builtBefore notTransferred governmentOrganized
      agreementReached false = false := by
  simp [MayRecoverSchoolLand]

example : MayRecoverSchoolLand true true true true true = true := by decide
example : MayRecoverSchoolLand true true true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市中小学校幼儿园规划建设条例»
