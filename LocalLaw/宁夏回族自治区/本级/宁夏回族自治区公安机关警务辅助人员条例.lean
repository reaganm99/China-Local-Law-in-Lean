import Std

/- 《宁夏回族自治区公安机关警务辅助人员条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-09-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公安机关警务辅助人员条例»

/- 原文
第十七条　自治区公安机关应当会同同级人力资源社会保障、财政部门核定全区辅警薪酬标准，报自治区人民政府批准后实施。
辅警薪酬标准实行动态调整机制。
-/

/- 限全区辅警薪酬标准的核定和实施程序。。核定由自治区公安机关会同同级人社、财政部门进行，实施以前须经自治区人民政府批准。 -/
def salaryImplementation (jointReview laborFinanceReview approved : Bool) : Bool :=
  jointReview && laborFinanceReview && approved

theorem salaryImplementationRequiresApproval (approved : Bool) :
    salaryImplementation true true approved = approved := by
  cases approved <;> rfl

example : salaryImplementation true true true = true := rfl
example : salaryImplementation true true false = false := rfl

/- 原文
第十九条　辅警和其所在的公安机关应当依法参加基本养老、医疗、工伤、失业、生育等社会保险，缴存住房公积金。
公安机关应当为辅警办理人身意外伤害保险，定期组织辅警参加健康检查。
辅警享有的假期和其他相关待遇，执行国家和自治区有关规定。
-/

/- 限第一款所列基本社会保险与住房公积金事项。。所列五项基本社会保险均应依法参加，并应缴存住房公积金。 -/
structure Benefits where
  pension : Bool
  medical : Bool
  injury : Bool
  unemployment : Bool
  maternity : Bool
  housingFund : Bool

def listedBenefitsSatisfied (benefits : Benefits) : Bool :=
  benefits.pension && benefits.medical && benefits.injury &&
    benefits.unemployment && benefits.maternity && benefits.housingFund

theorem housingContributionDoesNotReplaceInjuryInsurance (injury : Bool) :
    listedBenefitsSatisfied ⟨true, true, injury, true, true, true⟩ = injury := by
  cases injury <;> rfl

example : listedBenefitsSatisfied ⟨true, true, true, true, true, true⟩ = true := rfl
example : listedBenefitsSatisfied ⟨true, true, false, true, true, true⟩ = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公安机关警务辅助人员条例»
