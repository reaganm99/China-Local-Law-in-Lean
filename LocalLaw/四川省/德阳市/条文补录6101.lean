import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第三条（节选）　包括以下资源：（一）起稿、刻版、印线、施彩、印花、拓墨等传统绵竹年画的特色制作工艺；（二）用于制作绵竹年画的板材、纸张、颜料、毛笔等传统材料、工具的制作方法以及具有一定代表性的雕版、粉笺纸等相关实物；
列举前两项归类核对
-/
def check_2ce8be850ce8_3 : Rule :=
  ⟨"包括以下资源", .member, "起稿、刻版、印线、施彩、印花、拓墨等传统绵竹年画的特色制作工艺", "用于制作绵竹年画的板材、纸张、颜料、毛笔等传统材料、工具的制作方法以及具有一定代表性的雕版、粉笺纸等相关实物"⟩
theorem rule_2ce8be850ce8_3 (e : Evidence) (i : Position) :
    review check_2ce8be850ce8_3 e i = .listed ↔
    e.applies check_2ce8be850ce8_3 i (words check_2ce8be850ce8_3 i) = .yes ∧
    e.fact check_2ce8be850ce8_3 i (words check_2ce8be850ce8_3 i) = .yes :=
  positive_iff check_2ce8be850ce8_3 e i
example : tests check_2ce8be850ce8_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
