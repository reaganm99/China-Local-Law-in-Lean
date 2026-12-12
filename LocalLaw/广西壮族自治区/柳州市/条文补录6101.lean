import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第六条（节选）　莲花山保护管理机构的主要职责：（一）贯彻执行有关法律、法规和本条例；（二）组织开展莲花山保护宣传教育活动；
列举前两项归类核对
-/
def check_eea38aadb2d2_6 : Rule :=
  ⟨"莲花山保护管理机构的主要职责", .member, "贯彻执行有关法律、法规和本条例", "组织开展莲花山保护宣传教育活动"⟩
theorem rule_eea38aadb2d2_6 (e : Evidence) (i : Position) :
    review check_eea38aadb2d2_6 e i = .listed ↔
    e.applies check_eea38aadb2d2_6 i (words check_eea38aadb2d2_6 i) = .yes ∧
    e.fact check_eea38aadb2d2_6 i (words check_eea38aadb2d2_6 i) = .yes :=
  positive_iff check_eea38aadb2d2_6 e i
example : tests check_eea38aadb2d2_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
