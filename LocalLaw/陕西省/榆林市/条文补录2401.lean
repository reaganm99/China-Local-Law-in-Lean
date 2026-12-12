import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第三十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ddab9aed31ca_31 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ddab9aed31ca_31 (e : Evidence) :
    review check_ddab9aed31ca_31 e = .missing ↔ gap check_ddab9aed31ca_31 e :=
  gap_iff check_ddab9aed31ca_31 e
example : tests check_ddab9aed31ca_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第八条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_4454751c6179_8 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_4454751c6179_8 (e : Evidence) :
    review check_4454751c6179_8 e = .missing ↔ gap check_4454751c6179_8 e :=
  gap_iff check_4454751c6179_8 e
example : tests check_4454751c6179_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第十四条（节选）　县（市、区）人民政府的限期达标计划应当报市人民政府备案。
登记备案要求
-/
def check_4454751c6179_14 : Rule := ⟨"县（市、区）人民政府的限期达标计划", none, "报市人民政府", none, .register, "备案", ""⟩
theorem rule_4454751c6179_14 (e : Evidence) :
    review check_4454751c6179_14 e = .missing ↔ gap check_4454751c6179_14 e :=
  gap_iff check_4454751c6179_14 e
example : tests check_4454751c6179_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第十五条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_4454751c6179_15 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_4454751c6179_15 (e : Evidence) :
    review check_4454751c6179_15 e = .missing ↔ gap check_4454751c6179_15 e :=
  gap_iff check_4454751c6179_15 e
example : tests check_4454751c6179_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
