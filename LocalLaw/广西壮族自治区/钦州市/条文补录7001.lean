import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十四条（节选）　自产自销承诺失实的，开办者有权拒绝其进入自产食用农产品销售区进行交易。
条件与规范方向核对
-/
def check_9e8259f8f749_14 : Rule :=
  ⟨"自产自销承诺失实", .condition, "开办者", .right, "拒绝其进入自产食用农产品销售区进行交易"⟩
theorem rule_9e8259f8f749_14 (e : Evidence) :
    (review check_9e8259f8f749_14 e = .missing ∨ review check_9e8259f8f749_14 e = .prohibited) ↔
    conflict check_9e8259f8f749_14 e := conflict_iff check_9e8259f8f749_14 e
example : tests check_9e8259f8f749_14 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十八条（节选）　提请市人民代表大会及其常务委员会会议审议的法规案，在提请审议前，提案人应当对法规草案中有关执法主体的职责和权限划分等问题做好协调工作，对与部门规章、自治区人民政府规章不一致的规定等重大问题做好充分论证工作，对法规草案实施的社会效果和可能出现的问题进行评估。
事项发生阶段核对
-/
def check_43791976b6d3_18 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会会议审议的法规案，在提请审议", .before, "提案人", .duty, "对法规草案中有关执法主体的职责和权限划分等问题做好协调工作，对与部门规章、自治区人民政府规章不一致的规定等重大问题做好充分论证工作，对法规草案实施的社会效果和可能出现的问题进行评估"⟩
theorem rule_43791976b6d3_18 (e : Evidence) :
    (review check_43791976b6d3_18 e = .missing ∨ review check_43791976b6d3_18 e = .prohibited) ↔
    conflict check_43791976b6d3_18 e := conflict_iff check_43791976b6d3_18 e
example : tests check_43791976b6d3_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
