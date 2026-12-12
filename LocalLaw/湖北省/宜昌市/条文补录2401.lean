import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_661ebb005e7d_4 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_661ebb005e7d_4 (e : Evidence) :
    review check_661ebb005e7d_4 e = .missing ↔ gap check_661ebb005e7d_4 e :=
  gap_iff check_661ebb005e7d_4 e
example : tests check_661ebb005e7d_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第十一条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_661ebb005e7d_11 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_661ebb005e7d_11 (e : Evidence) :
    review check_661ebb005e7d_11 e = .missing ↔ gap check_661ebb005e7d_11 e :=
  gap_iff check_661ebb005e7d_11 e
example : tests check_661ebb005e7d_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_661ebb005e7d_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_661ebb005e7d_32 (e : Evidence) :
    review check_661ebb005e7d_32 e = .missing ↔ gap check_661ebb005e7d_32 e :=
  gap_iff check_661ebb005e7d_32 e
example : tests check_661ebb005e7d_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第五十三条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_661ebb005e7d_53 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_661ebb005e7d_53 (e : Evidence) :
    review check_661ebb005e7d_53 e = .missing ↔ gap check_661ebb005e7d_53 e :=
  gap_iff check_661ebb005e7d_53 e
example : tests check_661ebb005e7d_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第二十二条（节选）　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门，应当对未依法履行扬尘污染防治义务的企业事业单位和其他生产经营者及其主要负责人违法行为予以记录，
登记备案要求
-/
def check_31de57e66cc9_22 : Rule := ⟨"生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门，", none, "对未依法履行扬尘污染防治义务的企业事业单位和其他生产经营者及其主要负责人违法行为", some "予以", .register, "记录", ""⟩
theorem rule_31de57e66cc9_22 (e : Evidence) :
    review check_31de57e66cc9_22 e = .missing ↔ gap check_31de57e66cc9_22 e :=
  gap_iff check_31de57e66cc9_22 e
example : tests check_31de57e66cc9_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
