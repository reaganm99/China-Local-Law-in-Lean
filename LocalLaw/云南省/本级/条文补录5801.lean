import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第十条（节选）　有关机关应当在规定期限内将研究处理情况书面报告省人大常委会。
书面办理要求核对
-/
def check_0669701bbd59_10 : Rule :=
  ⟨"有关机关应当在规定期限内将研究处理情况", false, .report, "省人大常委会", false⟩
theorem rule_0669701bbd59_10 (e : Evidence) :
    review check_0669701bbd59_10 e = .met ↔ complete check_0669701bbd59_10 e :=
  review_iff check_0669701bbd59_10 e
example : tests check_0669701bbd59_10 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十二条（节选）　有关机关应当在3个月内向常务委员会书面报告研究处理情况。
书面办理要求核对
-/
def check_3160e2171dd0_32 : Rule :=
  ⟨"有关机关应当在3个月内向常务委员会", false, .report, "研究处理情况", false⟩
theorem rule_3160e2171dd0_32 (e : Evidence) :
    review check_3160e2171dd0_32 e = .met ↔ complete check_3160e2171dd0_32 e :=
  review_iff check_3160e2171dd0_32 e
example : tests check_3160e2171dd0_32 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十六条（节选）　在常务委员会会议期间，常务委员会组成人员5人以上联名，可以向常务委员会书面提出对省人民政府及其部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_3160e2171dd0_36 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员5人以上联名，可以向常务委员会", true, .submit, "对省人民政府及其部门、省监察委员会、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_3160e2171dd0_36 (e : Evidence) :
    review check_3160e2171dd0_36 e = .met ↔ complete check_3160e2171dd0_36 e :=
  review_iff check_3160e2171dd0_36 e
example : tests check_3160e2171dd0_36 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
