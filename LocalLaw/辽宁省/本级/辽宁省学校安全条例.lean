import Std

/- 《辽宁省学校安全条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2006-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省学校安全条例»

/- 原文
第二十九条　学校主管部门应当会同公安、交通、文化、卫生、工商、城市管理行
政执法等部门，定期对下列学校安全事项进行检查：
（一）安全管理工作责任制的落实情况；
（二）安全教育的开展情况；
（三）学校教学和生活设施、设备的安全情况；
（四）学生食品卫生状况；
（五）消防安全情况；
（六）车辆安全使用情况；
（七）学校周边环境的安全状况；
（八）娱乐场所和互联网上网服务营业场所违法容留未成年人情况；
（九）法律、法规规定需要检查的其他事项。
-/

/- 定期检查第一项和第二项。对责任制落实和安全教育开展情况，学校主管部门应当会同有关部门定期检查。 -/
def periodicSchoolReview (joint periodic reviewsResponsibility reviewsEducation : Bool) : Bool :=
  joint && periodic && reviewsResponsibility && reviewsEducation

theorem periodic_review_covers_both_topics (joint periodic : Bool) :
    periodicSchoolReview joint periodic true false = false ∧
    periodicSchoolReview joint periodic false true = false := by
  simp [periodicSchoolReview]

example : periodicSchoolReview true true true true = true := by decide
example : periodicSchoolReview false true true true = false := by decide

/- 原文
第三十一条　鼓励学校参加学校责任保险，所需经费纳入年度经费预算，由政府或民办学校举办者予以保障，并以学校为单位支付。
提倡学生父母或者其他监护人自愿为学生办理意外伤害保险。学校可以为办理保险提供方便条件，但不得从中收取任何费用。
-/

/- 学校责任险经费与代办意外险。责任险经费纳入年度预算，由政府或民办学校举办者保障，并由学校统一支付。学校提供代办便利不得收费。 -/
inductive LiabilityInsuranceFunder where
  | government | privateSchoolSponsor | other
  deriving DecidableEq

def insuranceFundingCompliant (annualBudget schoolPays : Bool)
    (funder : LiabilityInsuranceFunder) : Bool :=
  annualBudget && schoolPays && (funder != .other)

def insuranceHandlingCompliant (annualBudget schoolPays : Bool)
    (funder : LiabilityInsuranceFunder) (handlingFee : Nat) : Prop :=
  insuranceFundingCompliant annualBudget schoolPays funder = true ∧ handlingFee = 0

theorem compliant_funding_does_not_permit_handling_fee
    (annualBudget schoolPays : Bool) (funder : LiabilityInsuranceFunder) (fee : Nat) :
    ¬ insuranceHandlingCompliant annualBudget schoolPays funder (fee + 1) := by
  simp [insuranceHandlingCompliant]

example : insuranceHandlingCompliant true true .privateSchoolSponsor 0 := by unfold insuranceHandlingCompliant; decide
example : ¬ insuranceHandlingCompliant true true .government 1 := by unfold insuranceHandlingCompliant; decide

end LocalLaw.«辽宁省».«本级».«辽宁省学校安全条例»
