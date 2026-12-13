import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十四条（节选）　餐饮经营者在销售各种食品、烟酒和其他商品以及提供服务时，应当明码标价，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c815a808ddc9_34 : Rule :=
  ⟨"餐饮经营者在销售各种食品、烟酒和其他商品以及提供服务时，", "本分句依上下文确定的适用主体", "", "明码标价", .duty⟩
theorem rule_c815a808ddc9_34 (e : Evidence) :
    review check_c815a808ddc9_34 e = outcome check_c815a808ddc9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c815a808ddc9_34.context = .yes ∧ e.party check_c815a808ddc9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c815a808ddc9_34.action = .yes ∧ qualification check_c815a808ddc9_34 e = .yes :=
  review_iff check_c815a808ddc9_34 e
example : tests check_c815a808ddc9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第二十条（节选）　各级海水浴场管理部门依据本条例规定对海水浴场实施监督检查时，检查人员应当出示有效证件，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89e5066661fc_20 : Rule :=
  ⟨"各级海水浴场管理部门依据本条例规定对海水浴场实施监督检查时", "检查人员", "", "出示有效证件", .duty⟩
theorem rule_89e5066661fc_20 (e : Evidence) :
    review check_89e5066661fc_20 e = outcome check_89e5066661fc_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e5066661fc_20.context = .yes ∧ e.party check_89e5066661fc_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e5066661fc_20.action = .yes ∧ qualification check_89e5066661fc_20 e = .yes :=
  review_iff check_89e5066661fc_20 e
example : tests check_89e5066661fc_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
