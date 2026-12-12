import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第九条（节选）　大佛寺石窟保护的对象包括：（一）构成大佛寺石窟整体的历史风貌和自然环境；（二）保护范围内洞窟建筑、洞窟崖面、古遗址等；
列举前两项归类核对
-/
def check_09534db470f8_9 : Rule :=
  ⟨"大佛寺石窟保护的对象包括", .member, "构成大佛寺石窟整体的历史风貌和自然环境", "保护范围内洞窟建筑、洞窟崖面、古遗址等"⟩
theorem rule_09534db470f8_9 (e : Evidence) (i : Position) :
    review check_09534db470f8_9 e i = .listed ↔
    e.applies check_09534db470f8_9 i (words check_09534db470f8_9 i) = .yes ∧
    e.fact check_09534db470f8_9 i (words check_09534db470f8_9 i) = .yes :=
  positive_iff check_09534db470f8_9 e i
example : tests check_09534db470f8_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
