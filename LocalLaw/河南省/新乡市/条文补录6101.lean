import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第三条（节选）　本条例所称不可移动文物包括：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑；
列举前两项归类核对
-/
def check_0b76e1a64b9a_3 : Rule :=
  ⟨"本条例所称不可移动文物包括", .member, "具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑"⟩
theorem rule_0b76e1a64b9a_3 (e : Evidence) (i : Position) :
    review check_0b76e1a64b9a_3 e i = .listed ↔
    e.applies check_0b76e1a64b9a_3 i (words check_0b76e1a64b9a_3 i) = .yes ∧
    e.fact check_0b76e1a64b9a_3 i (words check_0b76e1a64b9a_3 i) = .yes :=
  positive_iff check_0b76e1a64b9a_3 e i
example : tests check_0b76e1a64b9a_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
