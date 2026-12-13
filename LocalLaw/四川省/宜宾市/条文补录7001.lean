import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四十三条（节选）　常务委员会分组会议或者联组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_6debdb6cee23_43 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_6debdb6cee23_43 (e : Evidence) :
    (review check_6debdb6cee23_43 e = .missing ∨ review check_6debdb6cee23_43 e = .prohibited) ↔
    conflict check_6debdb6cee23_43 e := conflict_iff check_6debdb6cee23_43 e
example : tests check_6debdb6cee23_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十四条（节选）　地下管线工程开工前，建设单位应当委托具备资质的测绘单位进行建设工程坐标放线，并向地下管线所在地县级以上人民政府城乡规划主管部门申请验线，经验线合格后方可开工建设。
事项发生阶段核对
-/
def check_5791222809b9_14 : Rule :=
  ⟨"地下管线工程开工", .before, "建设单位", .duty, "委托具备资质的测绘单位进行建设工程坐标放线，并向地下管线所在地县级以上人民政府城乡规划主管部门申请验线，经验线合格后方可开工建设"⟩
theorem rule_5791222809b9_14 (e : Evidence) :
    (review check_5791222809b9_14 e = .missing ∨ review check_5791222809b9_14 e = .prohibited) ↔
    conflict check_5791222809b9_14 e := conflict_iff check_5791222809b9_14 e
example : tests check_5791222809b9_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
