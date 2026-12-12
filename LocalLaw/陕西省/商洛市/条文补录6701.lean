import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四条（节选）　本市地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_00137d7bc0d4_4 : Rule :=
  ⟨"本市地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_00137d7bc0d4_4 (e : Evidence) :
    review check_00137d7bc0d4_4 e = .matched ↔ backed check_00137d7bc0d4_4 e :=
  matched_iff check_00137d7bc0d4_4 e
example : tests check_00137d7bc0d4_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第八条（节选）　本市各级人民政府及其有关部门和社会团体、学校、新闻媒体、群众性自治组织等单位，应当开展大气污染防治法律法规、科普知识宣传教育，
同一记录办理事项核对
-/
def check_b5e6b62656eb_8 : Rule :=
  ⟨"本市各级人民政府及其有关部门和社会团体、学校、新闻媒体、群众性自治组织等单位，应当", false, .actCarryOut, "大气污染防治法律法规、科普知识宣传教育"⟩
theorem rule_b5e6b62656eb_8 (e : Evidence) :
    review check_b5e6b62656eb_8 e = .matched ↔ backed check_b5e6b62656eb_8 e :=
  matched_iff check_b5e6b62656eb_8 e
example : tests check_b5e6b62656eb_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
