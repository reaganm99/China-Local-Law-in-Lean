import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十四条（节选）　估价费标准按照赃物的估价金额计收：一千元以下的，收三十元；超过一千元至十万元的，其超过部分按1％收费；超过十万元至五十万元的，其超过部分按0.9％收费；超过五十万元至一百万元的，其超过部分按0.7％收费；超过一百万元至五百万元的，其超过部分按0.5％收费；超过五百万元的，其超过部分按0.3％收费。
按超出部分分档计算估价费
-/
-- 输入为整元估价，返回千分之一元数。每档仅对落在该档内的金额计费。
def valuationFee_fb53560c8771_14 (yuan : Nat) : Nat :=
  30000 + (min yuan 100000 - 1000) * 10 + (min yuan 500000 - 100000) * 9 +
  (min yuan 1000000 - 500000) * 7 + (min yuan 5000000 - 1000000) * 5 +
  (yuan - 5000000) * 3
theorem rule_fb53560c8771_14 (x : Nat) (h : x ≤ 1000) :
    valuationFee_fb53560c8771_14 x = 30000 := by unfold valuationFee_fb53560c8771_14; omega
example : valuationFee_fb53560c8771_14 1000 = 30000 := by decide
example : valuationFee_fb53560c8771_14 1001 = 30010 := by decide
example : valuationFee_fb53560c8771_14 100000 = 1020000 := by decide
example : valuationFee_fb53560c8771_14 100001 = 1020009 := by decide
example : valuationFee_fb53560c8771_14 500001 = 4620007 := by decide
example : valuationFee_fb53560c8771_14 1000001 = 8120005 := by decide
example : valuationFee_fb53560c8771_14 5000001 = 28120003 := by decide
example : valuationFee_fb53560c8771_14 100001 ≠ 100001 * 9 := by decide

end LocalLaw.Supplement
