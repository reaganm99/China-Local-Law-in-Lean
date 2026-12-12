import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第十四条（节选）　贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生污染的物料堆场、露天仓库，应当采取以下防尘措施：（一）划分物料堆放区域和道路的界限，硬化物料堆放区域和道路，保持清洁；（二）物料密闭贮存，不能密闭的，设置高于堆放物高度的严密围挡并采取有效覆盖措施；
列举前两项分别核对
-/
def check_0caaa235db99_14 : Rule :=
  ⟨"贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生污染的物料堆场、露天仓库，应当采取以下防尘措施", .must, "划分物料堆放区域和道路的界限，硬化物料堆放区域和道路，保持清洁", "物料密闭贮存，不能密闭的，设置高于堆放物高度的严密围挡并采取有效覆盖措施"⟩
theorem rule_0caaa235db99_14 (e : Evidence) (i : Position) :
    review check_0caaa235db99_14 e i = .fulfilled ↔
    e.applies check_0caaa235db99_14 i (words check_0caaa235db99_14 i) = .yes ∧
    e.fact check_0caaa235db99_14 i (words check_0caaa235db99_14 i) = .yes :=
  positive_iff check_0caaa235db99_14 e i
example : tests check_0caaa235db99_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
