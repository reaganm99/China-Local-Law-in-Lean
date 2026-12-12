import Std

/- 《河北省哲学社会科学促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
-/

namespace LocalLaw.«河北省».«本级».«河北省哲学社会科学促进条例»

/- 原文
第二十七条　省哲学社会科学工作主管部门和财政、教育行政、科技等部门以及社科联，应当创新哲学社会科学资金分配、资助、管理制度。扩大科研项目经费管理自主权，探索实行哲学社会科学财政科研经费包干制和负面清单管理。
-/

/- 第二十七条资金制度创新主体及事项。省哲学社会科学工作主管部门、财政教育行政科技等部门以及社科联应当创新资金分配、资助、管理制度 -/
inductive ArticleTwentySevenOffice where
  | provincialLead
  | finance
  | educationAdministration
  | scienceAndTechnology
  | otherListedDepartment
  | federationOfSocialSciences
  | outsideScope

inductive ArticleTwentySevenSystem where
  | allocation
  | funding
  | management
  | unrelated

def articleTwentySevenDuty
    (office : ArticleTwentySevenOffice) (system : ArticleTwentySevenSystem) : Bool :=
  (match office with
    | .outsideScope => false
    | _ => true) &&
  (match system with
    | .unrelated => false
    | _ => true)

theorem allocationDutyImpliesFundingAndManagementDuties
    (office : ArticleTwentySevenOffice)
    (allocationDuty : articleTwentySevenDuty office .allocation = true) :
    articleTwentySevenDuty office .funding = true ∧
      articleTwentySevenDuty office .management = true := by
  cases office <;> simp_all [articleTwentySevenDuty]

example : articleTwentySevenDuty .federationOfSocialSciences .management = true := rfl
example : articleTwentySevenDuty .outsideScope .funding = false := rfl

/- 原文
第三十二条　鼓励社会力量依法通过捐赠、设立学术基金、投资兴建哲学社会科学普及场馆和设施等方式，支持哲学社会科学事业发展。
开展捐赠活动或者设立学术基金的，按照有关规定享受国家优惠政策。
-/

/- 第三十二条捐赠与学术基金的优惠政策。开展捐赠活动或者设立学术基金的，按照有关规定享受国家优惠政策 -/
def articleThirtyTwoPreference (donation academicFund underApplicableRules : Bool) : Bool :=
  underApplicableRules && (donation || academicFund)

theorem eitherContributionQualifiesUnderApplicableRules (donation academicFund : Bool)
    (contributes : donation = true ∨ academicFund = true) :
    articleThirtyTwoPreference donation academicFund true = true := by
  rcases contributes with h | h
  · simp [articleThirtyTwoPreference, h]
  · simp [articleThirtyTwoPreference, h]

example : articleThirtyTwoPreference false true true = true := rfl
example : articleThirtyTwoPreference true false false = false := rfl
example : articleThirtyTwoPreference false false true = false := rfl

end LocalLaw.«河北省».«本级».«河北省哲学社会科学促进条例»
