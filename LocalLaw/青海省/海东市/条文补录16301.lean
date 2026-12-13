import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十四条（节选）　下列场所禁止吸烟，并设置明显的禁烟标志，但划定的吸烟区或者设置的吸烟室除外：（一）影剧院、图书馆、博物馆、体育馆等公共场所；（二）车站候车室、机场候机厅以及公共交通工具内；
按引导语核对前两项的归属
-/
def check_872408d1a3ee_24 : Rule :=
  ⟨"下列场所禁止吸烟，并设置明显的禁烟标志，但划定的吸烟区或者设置的吸烟室除外", .member, "影剧院、图书馆、博物馆、体育馆等公共场所", "车站候车室、机场候机厅以及公共交通工具内"⟩
theorem rule_872408d1a3ee_24 (e : Evidence) (i : Position) :
    review check_872408d1a3ee_24 e i = .listed ↔
    e.applies check_872408d1a3ee_24 i (words check_872408d1a3ee_24 i) = .yes ∧
    e.fact check_872408d1a3ee_24 i (words check_872408d1a3ee_24 i) = .yes :=
  positive_iff check_872408d1a3ee_24 e i
example : tests check_872408d1a3ee_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
