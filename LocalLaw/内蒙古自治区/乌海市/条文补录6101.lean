import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第五条（节选）　海勃湾生态涵养区管理机构的主要职责：（一）贯彻执行国家、自治区有关法律、法规、规章和方针、政策以及本条例规定；（二）制定和实施海勃湾生态涵养区各项管理制度；
列举前两项归类核对
-/
def check_c28a15f0abe8_5 : Rule :=
  ⟨"海勃湾生态涵养区管理机构的主要职责", .member, "贯彻执行国家、自治区有关法律、法规、规章和方针、政策以及本条例规定", "制定和实施海勃湾生态涵养区各项管理制度"⟩
theorem rule_c28a15f0abe8_5 (e : Evidence) (i : Position) :
    review check_c28a15f0abe8_5 e i = .listed ↔
    e.applies check_c28a15f0abe8_5 i (words check_c28a15f0abe8_5 i) = .yes ∧
    e.fact check_c28a15f0abe8_5 i (words check_c28a15f0abe8_5 i) = .yes :=
  positive_iff check_c28a15f0abe8_5 e i
example : tests check_c28a15f0abe8_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
