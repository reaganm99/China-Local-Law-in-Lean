import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十四条（节选）　县级以上人民政府绿化委员会办事机构可以采取依法拍卖林木、绿地冠名权或者接受捐赠等方式，筹集义务植树绿化资金。
整句前提与选择办理
-/
def check_0c077ca88687_14 : Rule :=
  ⟨"县级以上人民政府绿化委员会办事机构", "县级以上人民政府绿化委员会办事机构", "", "采取依法拍卖林木、绿地冠名权或者接受捐赠等方式，筹集义务植树绿化资金", .choice⟩
theorem rule_0c077ca88687_14 (e : Evidence) :
    review check_0c077ca88687_14 e = outcome check_0c077ca88687_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c077ca88687_14.context = .yes ∧ e.party check_0c077ca88687_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c077ca88687_14.action = .yes ∧ qualification check_0c077ca88687_14 e = .yes :=
  review_iff check_0c077ca88687_14 e
example : tests check_0c077ca88687_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
