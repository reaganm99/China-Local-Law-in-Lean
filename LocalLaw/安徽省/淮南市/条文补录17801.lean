import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十条（节选）　自助餐服务经营者应当提醒消费者按需、分次取餐，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6d7eafdbf981_10 : Rule :=
  ⟨"本条适用范围与共同条件", "自助餐服务经营者", "", "提醒消费者按需、分次取餐", .duty⟩
theorem rule_6d7eafdbf981_10 (e : Evidence) :
    review check_6d7eafdbf981_10 e = outcome check_6d7eafdbf981_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d7eafdbf981_10.context = .yes ∧ e.party check_6d7eafdbf981_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d7eafdbf981_10.action = .yes ∧ qualification check_6d7eafdbf981_10 e = .yes :=
  review_iff check_6d7eafdbf981_10 e
example : tests check_6d7eafdbf981_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第八条（节选）　对违反本条例规定、妨害城市市容和环境卫生的行为，城管执法机构可以暂扣违法经营的物品和实施违法行为的工具，要求违法行为人到指定的地点接受处罚。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c9f6a70c9f2_8 : Rule :=
  ⟨"对违反本条例规定、妨害城市市容和环境卫生的行为", "城管执法机构", "", "暂扣违法经营的物品和实施违法行为的工具，要求违法行为人到指定的地点接受处罚", .choice⟩
theorem rule_8c9f6a70c9f2_8 (e : Evidence) :
    review check_8c9f6a70c9f2_8 e = outcome check_8c9f6a70c9f2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9f6a70c9f2_8.context = .yes ∧ e.party check_8c9f6a70c9f2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9f6a70c9f2_8.action = .yes ∧ qualification check_8c9f6a70c9f2_8 e = .yes :=
  review_iff check_8c9f6a70c9f2_8 e
example : tests check_8c9f6a70c9f2_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
