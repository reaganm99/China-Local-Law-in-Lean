import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十条（节选）　各级人民政府应当在下列区域有计划地实行退耕还林还草或者采取其他保护措施：（一）擅自开垦的荒地；（二）二十五度以上陡坡耕地；
列举前两项分别核对
-/
def check_b8d03d69c54a_20 : Rule :=
  ⟨"各级人民政府应当在下列区域有计划地实行退耕还林还草或者采取其他保护措施", .must, "擅自开垦的荒地", "二十五度以上陡坡耕地"⟩
theorem rule_b8d03d69c54a_20 (e : Evidence) (i : Position) :
    review check_b8d03d69c54a_20 e i = .fulfilled ↔
    e.applies check_b8d03d69c54a_20 i (words check_b8d03d69c54a_20 i) = .yes ∧
    e.fact check_b8d03d69c54a_20 i (words check_b8d03d69c54a_20 i) = .yes :=
  positive_iff check_b8d03d69c54a_20 e i
example : tests check_b8d03d69c54a_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
