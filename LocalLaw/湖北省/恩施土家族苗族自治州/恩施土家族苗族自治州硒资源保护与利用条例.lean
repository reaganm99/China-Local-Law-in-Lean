import Std

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州硒资源保护与利用条例»

/- 原文
第十一条　硒资源分布区域内，禁止以下行为：
（一）擅自开采硒矿、破坏硒土壤；
（二）擅自取水，但家庭生活和零星散养、圈养畜禽饮用等少量取水的除外；
（三）法律法规规定的其他破坏硒资源的行为。
-/

/- 硒资源分布区域内的擅自取水。擅自取水适用禁令，符合条文所述少量取水例外的除外。 -/
def unauthorizedWithdrawalProhibited
    (inDistributionArea unauthorized smallAmount qualifyingPurpose : Bool) : Bool :=
  inDistributionArea && unauthorized && !(smallAmount && qualifyingPurpose)

theorem nonSmallUnauthorizedWithdrawalProhibited (qualifyingPurpose : Bool) :
    unauthorizedWithdrawalProhibited true true false qualifyingPurpose = true := by
  rfl

example : unauthorizedWithdrawalProhibited true true true true = false := by decide
example : unauthorizedWithdrawalProhibited true true false true = true := by decide
example : unauthorizedWithdrawalProhibited true true true false = true := by decide

/- 原文
第二十八条　违反本条例，未经批准擅自取水或未依照批准的取水许可规定条件取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，并处三万元以上十万元以下的罚款。
-/

/- 违反条例取水的罚款区间。未经批准擅自取水和违反批准的取水许可条件取水均适用三万至十万元的罚款，另有责令停止和限期补救要求。 -/
def withdrawalFineWithinArticle
    (violatesRegulation approved contraryToPermit : Bool) (amount : Nat) : Prop :=
  violatesRegulation = true ∧
    (approved = false ∨ (approved = true ∧ contraryToPermit = true)) ∧
    30000 ≤ amount ∧ amount ≤ 100000

theorem permitConditionBreachFineBounds (amount : Nat) :
    withdrawalFineWithinArticle true true true amount ↔
      30000 ≤ amount ∧ amount ≤ 100000 := by
  simp [withdrawalFineWithinArticle]

example : withdrawalFineWithinArticle true true true 100000 := by
  unfold withdrawalFineWithinArticle
  decide
example : withdrawalFineWithinArticle true false false 30000 := by
  unfold withdrawalFineWithinArticle
  decide
example : ¬ withdrawalFineWithinArticle true false false 29999 := by
  unfold withdrawalFineWithinArticle
  decide
example : ¬ withdrawalFineWithinArticle true true false 30000 := by
  unfold withdrawalFineWithinArticle
  decide

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州硒资源保护与利用条例»
