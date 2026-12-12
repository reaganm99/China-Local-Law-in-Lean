import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第七条（节选）　市、市中区人民政府应当向同级人民代表大会常务委员会报告绿心保护工作的情况。
报告报送要求
-/
def check_d878293bde03_7 : Rule := ⟨"市、市中区人民政府", none, "向同级人民代表大会常务委员会", none, .report, "报告", "绿心保护工作的情况"⟩
theorem rule_d878293bde03_7 (e : Evidence) :
    review check_d878293bde03_7 e = .missing ↔ gap check_d878293bde03_7 e :=
  gap_iff check_d878293bde03_7 e
example : tests check_d878293bde03_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第九条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_30daabc5cd8f_9 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_30daabc5cd8f_9 (e : Evidence) :
    review check_30daabc5cd8f_9 e = .missing ↔ gap check_30daabc5cd8f_9 e :=
  gap_iff check_30daabc5cd8f_9 e
example : tests check_30daabc5cd8f_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_30daabc5cd8f_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_30daabc5cd8f_42 (e : Evidence) :
    review check_30daabc5cd8f_42 e = .missing ↔ gap check_30daabc5cd8f_42 e :=
  gap_iff check_30daabc5cd8f_42 e
example : tests check_30daabc5cd8f_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第六十一条（节选）　地方性法规标题的题注应当载明该法规的制定机关、通过日期、批准机关、批准日期和施行日期。
登记备案要求
-/
def check_30daabc5cd8f_61 : Rule := ⟨"地方性法规标题的题注", none, "", none, .register, "载明", "该法规的制定机关、通过日期、批准机关、批准日期和施行日期"⟩
theorem rule_30daabc5cd8f_61 (e : Evidence) :
    review check_30daabc5cd8f_61 e = .missing ↔ gap check_30daabc5cd8f_61 e :=
  gap_iff check_30daabc5cd8f_61 e
example : tests check_30daabc5cd8f_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第六条（节选）　海绵城市建设专项规划编制和实施情况应当向同级人大常委会报告。
报告报送要求
-/
def check_0388459e1c40_6 : Rule := ⟨"海绵城市建设专项规划编制和实施情况", none, "向同级人大常委会", none, .report, "报告", ""⟩
theorem rule_0388459e1c40_6 (e : Evidence) :
    review check_0388459e1c40_6 e = .missing ↔ gap check_0388459e1c40_6 e :=
  gap_iff check_0388459e1c40_6 e
example : tests check_0388459e1c40_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
