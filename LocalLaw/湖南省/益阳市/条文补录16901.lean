import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十四条（节选）　贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料堆场及堆场作业，应当符合下列扬尘污染防治要求：（一）储存上述易产生扬尘的物料应当密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染；（二）划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；
按共同前提逐项核对前两项归属
-/
def check_729396205fcc_24 : Rule :=
  ⟨"贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料堆场及堆场作业，应当符合下列扬尘污染防治要求", .member, "储存上述易产生扬尘的物料应当密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染", "划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁"⟩
theorem rule_729396205fcc_24 (e : Evidence) (i : Position) :
    review check_729396205fcc_24 e i = .listed ↔
    e.applies check_729396205fcc_24 i (words check_729396205fcc_24 i) = .yes ∧
    e.fact check_729396205fcc_24 i (words check_729396205fcc_24 i) = .yes :=
  positive_iff check_729396205fcc_24 e i
example : tests check_729396205fcc_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
