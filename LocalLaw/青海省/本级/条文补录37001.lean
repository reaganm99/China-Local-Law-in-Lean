import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第三十四条（节选）　渔业资源增殖保护费，为年捕捞总产值（以国家不变价计算）的百分之四，由捕捞者在办理捕捞许可证时一次缴纳。
缴纳渔业资源增殖保护费
-/
-- 年产值按国家不变价核定。核对缴款人、缴款次数、办理时点及金额比例。
def fisheryFee_a0f29f0a6fec_34 (byFisher singlePayment onLicensing : Bool) (annualValue fee : Nat) : Bool :=
  byFisher && singlePayment && onLicensing && decide (100 * fee = 4 * annualValue)
theorem rule_a0f29f0a6fec_34 : fisheryFee_a0f29f0a6fec_34 true true true 3500 140 = true ∧ fisheryFee_a0f29f0a6fec_34 true true true 3500 141 = false := by decide
example : fisheryFee_a0f29f0a6fec_34 true true true 3500 140 = true := by decide
example : fisheryFee_a0f29f0a6fec_34 true true true 3500 141 = false := by decide
example : fisheryFee_a0f29f0a6fec_34 true false true 3500 140 = false := by decide
example : fisheryFee_a0f29f0a6fec_34 true true false 3500 140 = false := by decide

end LocalLaw.Supplement
