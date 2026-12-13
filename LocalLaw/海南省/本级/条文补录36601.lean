import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十七条（节选）　参加基本医疗保险的退休人员，按下列办法享受基本医疗保险统筹基金支付待遇和个人账户待遇：（1）累计缴费年限，男性满三十年、女性满二十五年的，按照本条例规定标准足额享受基本医疗保险待遇；（2）累计缴费年限未达到前项规定的，每减少一年，其享受的基本医疗保险待遇标准相应降低百分之三。
退休人员缴费与待遇条件
-/
-- 已参保退休人员的整年情形。补缴时由外部传入核定后的年数，不倒推补缴前的支付资格。
def insuranceReduction_42f4603e0bfc_27 (male : Bool) (creditedYears : Nat) : Nat :=
  3 * ((if male then 30 else 25) - creditedYears)
theorem rule_42f4603e0bfc_27 (m : Bool) (y : Nat) :
    insuranceReduction_42f4603e0bfc_27 m y = 0 ↔ (if m then 30 else 25) ≤ y := by
  cases m <;> simp [insuranceReduction_42f4603e0bfc_27] <;> omega
example : insuranceReduction_42f4603e0bfc_27 true 30 = 0 := by decide
example : insuranceReduction_42f4603e0bfc_27 true 29 = 3 := by decide
example : insuranceReduction_42f4603e0bfc_27 false 24 = 3 := by decide
example : insuranceReduction_42f4603e0bfc_27 false 25 = 0 := by decide
example : insuranceReduction_42f4603e0bfc_27 true 25 ≠ 0 := by decide

end LocalLaw.Supplement
