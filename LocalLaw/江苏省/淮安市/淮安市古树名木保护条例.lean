import Std

/-!
《淮安市古树名木保护条例》 · 2025年8月26日通过，2025年9月30日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202512/t20251205_1191919.shtml

第8条第一款　古树按树龄分级。500 年及以上一级，300 年至不足 500 年二级，100 年至不足 300 年三级。

已按第二条核实古树身份，排除人工培育、以生产木材为主要目的的商品林中的树木。
本例仅处理普通分级，排除第二款省政府提级情形及第九条名木不受树龄限制的情形。
-/

namespace LocalLaw.«江苏省».«淮安市».«古树分级»

/- 原文 · 第八条（全文）
第八条　对古树按照下列标准实行分级保护：
（一）树龄五百年以上的古树，实行一级保护；
（二）树龄三百年以上不满五百年的古树，实行二级保护；
（三）树龄一百年以上不满三百年的古树，实行三级保护。
对省人民政府决定提级保护的古树，按照提级后的等级保护。
-/
inductive Level where
  | first | second | third

def assigned (age : Nat) : Level → Prop
  | .first => 500 ≤ age
  | .second => 300 ≤ age ∧ age < 500
  | .third => 100 ≤ age ∧ age < 300

theorem unique_level (age : Nat) (h : 100 ≤ age) :
    ∃ level : Level, assigned age level ∧ ∀ other, assigned age other → other = level := by
  by_cases high : 500 ≤ age
  · refine ⟨.first, high, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega
  by_cases mid : 300 ≤ age
  · refine ⟨.second, ⟨mid, by omega⟩, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega
  · refine ⟨.third, ⟨h, by omega⟩, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega

example : assigned 299 .third ∧ assigned 300 .second := by simp [assigned]
example : assigned 499 .second ∧ assigned 500 .first := by simp [assigned]

end LocalLaw.«江苏省».«淮安市».«古树分级»
