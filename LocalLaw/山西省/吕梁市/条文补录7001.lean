import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第四十一条（节选）　市、县（市、区）人民政府确定由其他部门负责监督管理的，可以从其规定执行。
条件与规范方向核对
-/
def check_c3575f281dbf_41 : Rule :=
  ⟨"市、县（市、区）人民政府确定由其他部门负责监督管理", .condition, "", .option, "从其规定执行"⟩
theorem rule_c3575f281dbf_41 (e : Evidence) :
    (review check_c3575f281dbf_41 e = .missing ∨ review check_c3575f281dbf_41 e = .prohibited) ↔
    conflict check_c3575f281dbf_41 e := conflict_iff check_c3575f281dbf_41 e
example : tests check_c3575f281dbf_41 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十二条（节选）　未经验收或者验收不合格的，生产建设项目不得投产使用。
条件与规范方向核对
-/
def check_c433522ff25f_22 : Rule :=
  ⟨"未经验收或者验收不合格", .condition, "生产建设项目", .ban, "投产使用"⟩
theorem rule_c433522ff25f_22 (e : Evidence) :
    (review check_c433522ff25f_22 e = .missing ∨ review check_c433522ff25f_22 e = .prohibited) ↔
    conflict check_c433522ff25f_22 e := conflict_iff check_c433522ff25f_22 e
example : tests check_c433522ff25f_22 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第三十条（节选）　用热面积、用热性质以及其他用热登记事项需要变更的，热用户应当到供热单位办理变更手续。
条件与规范方向核对
-/
def check_a3c4bd92e616_30 : Rule :=
  ⟨"用热面积、用热性质以及其他用热登记事项需要变更", .condition, "热用户", .duty, "到供热单位办理变更手续"⟩
theorem rule_a3c4bd92e616_30 (e : Evidence) :
    (review check_a3c4bd92e616_30 e = .missing ∨ review check_a3c4bd92e616_30 e = .prohibited) ↔
    conflict check_a3c4bd92e616_30 e := conflict_iff check_a3c4bd92e616_30 e
example : tests check_a3c4bd92e616_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
