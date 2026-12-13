import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第二十条（节选）　旅游行程中解除合同的，旅行社应当协助旅游者返回出发地或者旅游者指定的合理地点。
条件与规范方向核对
-/
def check_8aa33b648334_20 : Rule :=
  ⟨"旅游行程中解除合同", .condition, "旅行社", .duty, "协助旅游者返回出发地或者旅游者指定的合理地点"⟩
theorem rule_8aa33b648334_20 (e : Evidence) :
    (review check_8aa33b648334_20 e = .missing ∨ review check_8aa33b648334_20 e = .prohibited) ↔
    conflict check_8aa33b648334_20 e := conflict_iff check_8aa33b648334_20 e
example : tests check_8aa33b648334_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十七条（节选）　虹山湖公园内的机关企事业单位搬迁后，原占有、使用的土地应当用于公园绿地、公用设施建设。
事项发生阶段核对
-/
def check_5948e66cd92b_17 : Rule :=
  ⟨"虹山湖公园内的机关企事业单位搬迁", .after, "原占有、使用的土地", .duty, "用于公园绿地、公用设施建设"⟩
theorem rule_5948e66cd92b_17 (e : Evidence) :
    (review check_5948e66cd92b_17 e = .missing ∨ review check_5948e66cd92b_17 e = .prohibited) ↔
    conflict check_5948e66cd92b_17 e := conflict_iff check_5948e66cd92b_17 e
example : tests check_5948e66cd92b_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
