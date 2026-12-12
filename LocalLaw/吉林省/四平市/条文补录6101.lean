import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第十一条（节选）　个人养犬的，应当携犬并持下列材料办理养犬登记：（一）本人居民身份证及户口簿；（二）房产证明或者房屋租赁合同；
列举前两项分别核对
-/
def check_039b165116c3_11 : Rule :=
  ⟨"个人养犬的，应当携犬并持下列材料办理养犬登记", .must, "本人居民身份证及户口簿", "房产证明或者房屋租赁合同"⟩
theorem rule_039b165116c3_11 (e : Evidence) (i : Position) :
    review check_039b165116c3_11 e i = .fulfilled ↔
    e.applies check_039b165116c3_11 i (words check_039b165116c3_11 i) = .yes ∧
    e.fact check_039b165116c3_11 i (words check_039b165116c3_11 i) = .yes :=
  positive_iff check_039b165116c3_11 e i
example : tests check_039b165116c3_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
