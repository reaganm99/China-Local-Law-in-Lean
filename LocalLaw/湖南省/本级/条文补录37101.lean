import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十五条（节选）　受要约方无正当理由不得拒绝，并应当自收到要约书之日起二十日内给予答复。
受要约方的答复与拒绝条件
-/
-- 自收件起按适用规则核算经过日数。即使拒绝有正当理由也核对答复时间。
def offerResponse_89b834292f78_25 (refusal justified answered : Bool) (elapsedDays : Nat) : Bool :=
  (!refusal || justified) && answered && decide (elapsedDays ≤ 20)
theorem rule_89b834292f78_25 : offerResponse_89b834292f78_25 false false true 20 = true ∧ offerResponse_89b834292f78_25 true false true 18 = false := by decide
example : offerResponse_89b834292f78_25 false false true 20 = true := by decide
example : offerResponse_89b834292f78_25 true true true 19 = true := by decide
example : offerResponse_89b834292f78_25 true false true 18 = false := by decide
example : offerResponse_89b834292f78_25 true true true 21 = false := by decide
example : offerResponse_89b834292f78_25 false true false 10 = false := by decide

end LocalLaw.Supplement
