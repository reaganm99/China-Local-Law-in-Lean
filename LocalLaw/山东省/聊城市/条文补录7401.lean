import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十三条（节选）　对见义勇为人员按照有关规定予以表彰、奖励和保障。
明列依据与办理记录核对
-/
def check_fe26c23acc48_23 : Rule :=
  ⟨"对见义勇为人员", .record, .rule, "按照有关规定", "予以表彰、奖励和保障"⟩
theorem rule_fe26c23acc48_23 (e : Evidence) :
    review check_fe26c23acc48_23 e = .matched ↔ confirmed check_fe26c23acc48_23 e :=
  matched_iff check_fe26c23acc48_23 e
example : tests check_fe26c23acc48_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第九条（节选）　市人民政府根据省人民政府下达的重点水污染物排放总量控制指标和减排指标的要求，制定年度总量控制实施方案，
明列依据与办理记录核对
-/
def check_c05b328b2e02_9 : Rule :=
  ⟨"市人民政府", .record, .requirement, "根据省人民政府下达的重点水污染物排放总量控制指标和减排指标的要求", "制定年度总量控制实施方案"⟩
theorem rule_c05b328b2e02_9 (e : Evidence) :
    review check_c05b328b2e02_9 e = .matched ↔ confirmed check_c05b328b2e02_9 e :=
  matched_iff check_c05b328b2e02_9 e
example : tests check_c05b328b2e02_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
