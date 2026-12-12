import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第六条（节选）　历史文化名城保护资金使用范围包括：（一）历史文化名城的各类保护规划、相关文物保护单位及历史建筑修缮方案的编制和修改；（二）不可移动文物、历史建筑的维修经费补助；
列举前两项归类核对
-/
def check_6327cbbf263b_6 : Rule :=
  ⟨"历史文化名城保护资金使用范围包括", .member, "历史文化名城的各类保护规划、相关文物保护单位及历史建筑修缮方案的编制和修改", "不可移动文物、历史建筑的维修经费补助"⟩
theorem rule_6327cbbf263b_6 (e : Evidence) (i : Position) :
    review check_6327cbbf263b_6 e i = .listed ↔
    e.applies check_6327cbbf263b_6 i (words check_6327cbbf263b_6 i) = .yes ∧
    e.fact check_6327cbbf263b_6 i (words check_6327cbbf263b_6 i) = .yes :=
  positive_iff check_6327cbbf263b_6 e i
example : tests check_6327cbbf263b_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
