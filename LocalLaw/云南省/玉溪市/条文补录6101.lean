import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第九条（节选）　名城保护对象包括：（一）旧县历史文化街区、御城历史文化街区；（二）河西历史文化名镇；
列举前两项归类核对
-/
def check_6b0a80e7f27c_9 : Rule :=
  ⟨"名城保护对象包括", .member, "旧县历史文化街区、御城历史文化街区", "河西历史文化名镇"⟩
theorem rule_6b0a80e7f27c_9 (e : Evidence) (i : Position) :
    review check_6b0a80e7f27c_9 e i = .listed ↔
    e.applies check_6b0a80e7f27c_9 i (words check_6b0a80e7f27c_9 i) = .yes ∧
    e.fact check_6b0a80e7f27c_9 i (words check_6b0a80e7f27c_9 i) = .yes :=
  positive_iff check_6b0a80e7f27c_9 e i
example : tests check_6b0a80e7f27c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
