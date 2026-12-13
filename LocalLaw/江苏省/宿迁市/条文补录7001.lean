import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十八条（节选）　物业服务企业将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，就该部分专项服务事项仍然应当向业主负责。
条件与规范方向核对
-/
def check_9df7081475d8_48 : Rule :=
  ⟨"物业服务企业将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人", .condition, "就该部分专项服务事项仍然", .duty, "向业主负责"⟩
theorem rule_9df7081475d8_48 (e : Evidence) :
    (review check_9df7081475d8_48 e = .missing ∨ review check_9df7081475d8_48 e = .prohibited) ↔
    conflict check_9df7081475d8_48 e := conflict_iff check_9df7081475d8_48 e
example : tests check_9df7081475d8_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第二十条（节选）　建设项目经验收合格后，海绵城市设施应当随主体工程一并交付。
事项发生阶段核对
-/
def check_2e2b94654fd9_20 : Rule :=
  ⟨"建设项目经验收合格", .after, "海绵城市设施", .duty, "随主体工程一并交付"⟩
theorem rule_2e2b94654fd9_20 (e : Evidence) :
    (review check_2e2b94654fd9_20 e = .missing ∨ review check_2e2b94654fd9_20 e = .prohibited) ↔
    conflict check_2e2b94654fd9_20 e := conflict_iff check_2e2b94654fd9_20 e
example : tests check_2e2b94654fd9_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
