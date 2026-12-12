import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十七条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对市人民政府及其所属各工作部门、市监察委员会、市高级人民法院和市中级人民法院、市人民检察院和市人民检察院分院的质询案。
书面可选程序核对
-/
def check_38835c5162f5_37 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对市人民政府及其所属各工作部门、市监察委员会、市高级人民法院和市中级人民法院、市人民检察院和市人民检察院分院的质询案", false⟩
theorem rule_38835c5162f5_37 (e : Evidence) :
    review check_38835c5162f5_37 e = .met ↔ complete check_38835c5162f5_37 e :=
  review_iff check_38835c5162f5_37 e
example : tests check_38835c5162f5_37 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第三十条（节选）　劳动者解除劳动合同，应当提前三十日以书面形式通知用人单位。
书面办理要求核对
-/
def check_0c5515efa38c_30 : Rule :=
  ⟨"劳动者解除劳动合同，应当提前三十日", false, .notify, "用人单位", false⟩
theorem rule_0c5515efa38c_30 (e : Evidence) :
    review check_0c5515efa38c_30 e = .met ↔ complete check_0c5515efa38c_30 e :=
  review_iff check_0c5515efa38c_30 e
example : tests check_0c5515efa38c_30 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第三十五条（节选）　审计机关负责人的任免，应当事先书面征求上一级审计机关的意见。
书面办理要求核对
-/
def check_6bc15019d46f_35 : Rule :=
  ⟨"审计机关负责人的任免，应当事先", false, .solicit, "上一级审计机关的意见", false⟩
theorem rule_6bc15019d46f_35 (e : Evidence) :
    review check_6bc15019d46f_35 e = .met ↔ complete check_6bc15019d46f_35 e :=
  review_iff check_6bc15019d46f_35 e
example : tests check_6bc15019d46f_35 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
