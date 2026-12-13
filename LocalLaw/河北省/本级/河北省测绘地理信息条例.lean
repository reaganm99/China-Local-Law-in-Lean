import Std

/- 《河北省测绘地理信息条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
-/

namespace LocalLaw.«河北省».«本级».«河北省测绘地理信息条例»

/- 原文
第十七条　从事测绘活动的单位应当依法取得相应等级的测绘资质。
测绘单位不得超越资质等级许可的范围从事测绘活动，不得以其他测绘单位的名义从事测绘活动，不得允许其他单位以本单位的名义从事测绘活动。
-/

/- 测绘单位资质与名义管理。单位须依法取得相应等级资质并遵守资质许可范围与双方名义限制 -/
def surveyEntityComplies
    (qualified inScope usesAnotherName lendsOwnName : Bool) : Prop :=
  qualified = true ∧ inScope = true ∧
    usesAnotherName = false ∧ lendsOwnName = false

theorem borrowedNameViolatesSurveyRules (lendsOwnName : Bool) :
    ¬ surveyEntityComplies true true true lendsOwnName := by
  intro compliant
  cases compliant.2.2.1

example : surveyEntityComplies true true false false := by
  unfold surveyEntityComplies
  decide

example : ¬ surveyEntityComplies true false false false := by
  unfold surveyEntityComplies
  decide

/- 原文
第五十条　违反本条例规定，未取得测绘资质擅自从事测绘活动的，责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，并处没收测绘工具。
以欺骗手段取得测绘资质从事测绘活动的，吊销测绘资质证书，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，并处没收测绘工具。
-/

/- 单位资质违法的行政处罚。无资质测绘与骗取资质后测绘均适用约定报酬一至二倍罚款及没收，并按违法类型分别责令停止或吊销资质，情节严重加没收工具 -/
inductive SurveyQualificationViolation where
  | unqualified | fraudulentlyQualified
  deriving DecidableEq

def surveyQualificationSanctions
    (violation : SurveyQualificationViolation) (serious : Bool)
    (agreedPay fine : Nat)
    (stop revoke confiscateIncome confiscateResults confiscateTools : Bool) : Prop :=
  agreedPay ≤ fine ∧ fine ≤ 2 * agreedPay ∧
  (stop = true ↔ violation = .unqualified) ∧
  (revoke = true ↔ violation = .fraudulentlyQualified) ∧
  confiscateIncome = true ∧ confiscateResults = true ∧ confiscateTools = serious

theorem seriousFraudulentSurveySanctions
    (agreedPay fine : Nat) (stop revoke income results tools : Bool)
    (imposed : surveyQualificationSanctions .fraudulentlyQualified true
      agreedPay fine stop revoke income results tools) :
    revoke = true ∧ tools = true :=
  ⟨imposed.2.2.2.1.mpr rfl, imposed.2.2.2.2.2.2⟩

example : surveyQualificationSanctions .unqualified false 100 200
    true false true true false := by
  unfold surveyQualificationSanctions
  decide

example : ¬ surveyQualificationSanctions .fraudulentlyQualified true 100 201
    false true true true true := by
  unfold surveyQualificationSanctions
  decide

end LocalLaw.«河北省».«本级».«河北省测绘地理信息条例»
