import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十一条（节选）　保护名录的范围包括：（一）北关历史文化街区、历史城区和历史文化风貌区；（二）历史建筑；
列举前两项归类核对
-/
def check_58af7047817d_11 : Rule :=
  ⟨"保护名录的范围包括", .member, "北关历史文化街区、历史城区和历史文化风貌区", "历史建筑"⟩
theorem rule_58af7047817d_11 (e : Evidence) (i : Position) :
    review check_58af7047817d_11 e i = .listed ↔
    e.applies check_58af7047817d_11 i (words check_58af7047817d_11 i) = .yes ∧
    e.fact check_58af7047817d_11 i (words check_58af7047817d_11 i) = .yes :=
  positive_iff check_58af7047817d_11 e i
example : tests check_58af7047817d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
