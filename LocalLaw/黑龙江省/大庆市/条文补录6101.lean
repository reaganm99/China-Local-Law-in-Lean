import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第二十九条（节选）　业主委员会应当建立工作档案，工作档案主要包括下列内容：（一）业主名册；（二）管理规约、业主大会议事规则；
列举前两项归类核对
-/
def check_cbae8a51b995_29 : Rule :=
  ⟨"业主委员会应当建立工作档案，工作档案主要包括下列内容", .member, "业主名册", "管理规约、业主大会议事规则"⟩
theorem rule_cbae8a51b995_29 (e : Evidence) (i : Position) :
    review check_cbae8a51b995_29 e i = .listed ↔
    e.applies check_cbae8a51b995_29 i (words check_cbae8a51b995_29 i) = .yes ∧
    e.fact check_cbae8a51b995_29 i (words check_cbae8a51b995_29 i) = .yes :=
  positive_iff check_cbae8a51b995_29 e i
example : tests check_cbae8a51b995_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
