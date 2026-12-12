import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十八条（节选）　被提名候选人不接受提名，应当向主席团写出书面报告。
书面办理要求核对
-/
def check_af71b7de1f3a_38 : Rule :=
  ⟨"被提名候选人不接受提名，应当向主席团写出", false, .report, "", false⟩
theorem rule_af71b7de1f3a_38 (e : Evidence) :
    review check_af71b7de1f3a_38 e = .met ↔ complete check_af71b7de1f3a_38 e :=
  review_iff check_af71b7de1f3a_38 e
example : tests check_af71b7de1f3a_38 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十五条（节选）　人民政府财政部门应当在人民代表大会会议举行前书面反馈办理情况。
书面办理要求核对
-/
def check_7f6c61f49d03_15 : Rule :=
  ⟨"人民政府财政部门应当在人民代表大会会议举行前", false, .convey, "办理情况", false⟩
theorem rule_7f6c61f49d03_15 (e : Evidence) :
    review check_7f6c61f49d03_15 e = .met ↔ complete check_7f6c61f49d03_15 e :=
  review_iff check_7f6c61f49d03_15 e
example : tests check_7f6c61f49d03_15 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
