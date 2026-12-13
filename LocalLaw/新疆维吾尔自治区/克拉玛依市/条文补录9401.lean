import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十八条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_7867c84ff0fc_38 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_7867c84ff0fc_38 (e : Evidence) :
    review check_7867c84ff0fc_38 e = success check_7867c84ff0fc_38.mode ↔
    e.scope check_7867c84ff0fc_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7867c84ff0fc_38.authority = .yes ∧ e.version check_7867c84ff0fc_38.authority = .yes ∧
    route check_7867c84ff0fc_38 e = .yes ∧ e.performed check_7867c84ff0fc_38.act = .yes ∧
    e.conformity check_7867c84ff0fc_38.authority check_7867c84ff0fc_38.act = .yes :=
  success_iff check_7867c84ff0fc_38 e
example : tests check_7867c84ff0fc_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第二十一条（节选）　经营食用农产品的超市、社区菜店、临时市场、便利店的管理，可以参照本条例的有关规定执行。
按参照援引核对办理
-/
def check_a2056ca709d1_21 : Rule :=
  ⟨"经营食用农产品的超市、社区菜店、临时市场、便利店的管理，可以", "参照", "本条例的有关规定", "执行", .analogous⟩
theorem rule_a2056ca709d1_21 (e : Evidence) :
    review check_a2056ca709d1_21 e = success check_a2056ca709d1_21.mode ↔
    e.scope check_a2056ca709d1_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a2056ca709d1_21.authority = .yes ∧ e.version check_a2056ca709d1_21.authority = .yes ∧
    route check_a2056ca709d1_21 e = .yes ∧ e.performed check_a2056ca709d1_21.act = .yes ∧
    e.conformity check_a2056ca709d1_21.authority check_a2056ca709d1_21.act = .yes :=
  success_iff check_a2056ca709d1_21 e
example : tests check_a2056ca709d1_21 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
