import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第十二条（节选）　在长渠遗产管理范围和保护范围内，从事交通、通信、电力、供水、供气等建设活动，或者在渠道上修建泵站、涵闸等取（退）水工程的，其建设方案应当符合长渠遗产专项规划要求，征得水行政主管部门同意，并在建设过程中接受水行政主管部门监督管理。
条件与规范方向核对
-/
def check_43be02072cd9_12 : Rule :=
  ⟨"在长渠遗产管理范围和保护范围内，从事交通、通信、电力、供水、供气等建设活动，或者在渠道上修建泵站、涵闸等取（退）水工程", .condition, "其建设方案", .duty, "符合长渠遗产专项规划要求，征得水行政主管部门同意，并在建设过程中接受水行政主管部门监督管理"⟩
theorem rule_43be02072cd9_12 (e : Evidence) :
    (review check_43be02072cd9_12 e = .missing ∨ review check_43be02072cd9_12 e = .prohibited) ↔
    conflict check_43be02072cd9_12 e := conflict_iff check_43be02072cd9_12 e
example : tests check_43be02072cd9_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
