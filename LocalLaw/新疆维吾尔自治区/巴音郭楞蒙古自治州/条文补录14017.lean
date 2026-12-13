import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十条（节选）　对燃气发展规划范围内的燃气设施建设工程，城乡规划主管部门在依法核发选址意见书或者建设用地规划许可证、乡村建设规划许可证时，应当就燃气设施建设是否符合燃气发展规划征求燃气管理部门的意见。
事项发生阶段核对
-/
def check_c0fb7ef6d5ce_10 : Rule :=
  ⟨"对燃气发展规划范围内的燃气设施建设工程，城乡规划主管部门在依法核发选址意见书或者建设用地规划许可证、乡村建设规划许可证", .during, "", .duty, "就燃气设施建设是否符合燃气发展规划征求燃气管理部门的意见"⟩
theorem rule_c0fb7ef6d5ce_10 (e : Evidence) :
    (review check_c0fb7ef6d5ce_10 e = .missing ∨ review check_c0fb7ef6d5ce_10 e = .prohibited) ↔
    conflict check_c0fb7ef6d5ce_10 e := conflict_iff check_c0fb7ef6d5ce_10 e
example : tests check_c0fb7ef6d5ce_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十六条（节选）　燃气经营者在接到燃气用户燃气设施故障的报告后，应当按照约定的时间派人检修；
事项发生阶段核对
-/
def check_c0fb7ef6d5ce_26 : Rule :=
  ⟨"燃气经营者在接到燃气用户燃气设施故障的报告", .after, "", .duty, "按照约定的时间派人检修"⟩
theorem rule_c0fb7ef6d5ce_26 (e : Evidence) :
    (review check_c0fb7ef6d5ce_26 e = .missing ∨ review check_c0fb7ef6d5ce_26 e = .prohibited) ↔
    conflict check_c0fb7ef6d5ce_26 e := conflict_iff check_c0fb7ef6d5ce_26 e
example : tests check_c0fb7ef6d5ce_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
