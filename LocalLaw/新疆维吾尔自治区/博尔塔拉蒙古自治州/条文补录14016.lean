import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十条（节选）　报告内容属于一个部门工作的，自治州人民政府可以委托有关部门的主要负责人向常务委员会报告。
条件与规范方向核对
-/
def check_f49b044c4245_30 : Rule :=
  ⟨"报告内容属于一个部门工作", .condition, "自治州人民政府", .option, "委托有关部门的主要负责人向常务委员会报告"⟩
theorem rule_f49b044c4245_30 (e : Evidence) :
    (review check_f49b044c4245_30 e = .missing ∨ review check_f49b044c4245_30 e = .prohibited) ↔
    conflict check_f49b044c4245_30 e := conflict_iff check_f49b044c4245_30 e
example : tests check_f49b044c4245_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
