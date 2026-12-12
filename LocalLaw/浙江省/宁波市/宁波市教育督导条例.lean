import Std

/- 《宁波市教育督导条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市教育督导条例»

/- 原文
第十条　教育督导机构应当对本行政区域内校外培训机构等其他教育机构的下列事项每年至少实施一次专项督导：
（一）办学资质和教师资格；
（二）办学场所和设施的安全；
（三）培训合同的签订、履行以及培训的内容；
（四）费用的收取、退还；
（五）广告宣传的真实性、合法性；
（六）在职教师在培训机构兼职情况；
（七）其他应当督导的事项。
-/

/- 辖区内其他教育机构的专项督导频次。对辖区内校外培训机构等其他教育机构的法定事项每年至少专项督导一次 -/
def meetsSpecialSupervisionFrequency (annualCount : Nat) : Prop := 1 ≤ annualCount
theorem zeroSupervisionsFailsMinimum (annualCount : Nat) :
    ¬ meetsSpecialSupervisionFrequency annualCount ↔ annualCount = 0 := by
  unfold meetsSpecialSupervisionFrequency
  omega
example : meetsSpecialSupervisionFrequency 1 := by unfold meetsSpecialSupervisionFrequency; decide
example : ¬ meetsSpecialSupervisionFrequency 0 := by unfold meetsSpecialSupervisionFrequency; decide

/- 原文
第十九条　被督导单位对督导意见拒不整改或者整改不力的，教育督导机构应当给予通报批评，向有关人民政府或者主管部门提出责任追究的建议，并向被督导单位下发督办单，督促限期整改，将教育督导结果和整改情况通报被督导单位的主管部门或者同级人民政府。
-/

/- 对督导意见的整改表现及后续处置。被督导单位拒不整改或整改不力时，应通报批评、提出追责建议、下发督办单、督促限期整改并通报结果和整改情况 -/
def meetsRectificationResponse
    (refuses ineffective criticism accountability notice deadline report : Bool) : Prop :=
  (refuses = true ∨ ineffective = true) →
    criticism = true ∧ accountability = true ∧ notice = true ∧ deadline = true ∧ report = true
theorem refusalRequiresSupervisionNotice (ineffective : Bool) :
    ¬ meetsRectificationResponse true ineffective true true false true true := by
  simp [meetsRectificationResponse]
example : meetsRectificationResponse false true true true true true true := by
  simp [meetsRectificationResponse]
example : ¬ meetsRectificationResponse false true false true true true true := by
  simp [meetsRectificationResponse]

end LocalLaw.«浙江省».«宁波市».«宁波市教育督导条例»
