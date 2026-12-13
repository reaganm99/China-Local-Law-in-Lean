import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十二条（节选）　贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘污染的物料堆场经营管理者，应当采取以下扬尘污染防治措施：（一）物料堆场地面进行硬底化处理，实行密闭管理；不能密闭的，设置不低于堆放物料高度的严密围挡，并采取有效覆盖、喷淋等措施防治扬尘污染；（二）在密闭式堆场装卸或传送物料的，在装卸处配备吸尘装置、喷淋设备等扬尘污染防治设施；在非密闭式堆场装卸或传送物料的，采取覆盖、喷淋等扬尘污染防治措施；
按共同前提逐项核对前两项归属
-/
def check_a75f9036b285_12 : Rule :=
  ⟨"贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘污染的物料堆场经营管理者，应当采取以下扬尘污染防治措施", .member, "物料堆场地面进行硬底化处理，实行密闭管理；不能密闭的，设置不低于堆放物料高度的严密围挡，并采取有效覆盖、喷淋等措施防治扬尘污染", "在密闭式堆场装卸或传送物料的，在装卸处配备吸尘装置、喷淋设备等扬尘污染防治设施；在非密闭式堆场装卸或传送物料的，采取覆盖、喷淋等扬尘污染防治措施"⟩
theorem rule_a75f9036b285_12 (e : Evidence) (i : Position) :
    review check_a75f9036b285_12 e i = .listed ↔
    e.applies check_a75f9036b285_12 i (words check_a75f9036b285_12 i) = .yes ∧
    e.fact check_a75f9036b285_12 i (words check_a75f9036b285_12 i) = .yes :=
  positive_iff check_a75f9036b285_12 e i
example : tests check_a75f9036b285_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
