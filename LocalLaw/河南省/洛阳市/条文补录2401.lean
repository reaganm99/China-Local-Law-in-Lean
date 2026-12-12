import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三十一条（节选）　常务委员会会议第一次审议地方性法规案后四个月内，法制委员会应当向主任会议报告，
报告报送要求
-/
def check_16dfab14d359_31 : Rule := ⟨"常务委员会会议第一次审议地方性法规案后四个月内，法制委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_16dfab14d359_31 (e : Evidence) :
    review check_16dfab14d359_31 e = .missing ↔ gap check_16dfab14d359_31 e :=
  gap_iff check_16dfab14d359_31 e
example : tests check_16dfab14d359_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十七条（节选）　市、县城乡规划主管部门应当将核发的乡村建设规划许可证及其附图、附件予以公布。
公示公开要求
-/
def check_a3a759068a4b_47 : Rule := ⟨"市、县城乡规划主管部门", none, "将核发的乡村建设规划许可证及其附图、附件", some "予以", .publish, "公布", ""⟩
theorem rule_a3a759068a4b_47 (e : Evidence) :
    review check_a3a759068a4b_47 e = .missing ↔ gap check_a3a759068a4b_47 e :=
  gap_iff check_a3a759068a4b_47 e
example : tests check_a3a759068a4b_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_93b9ec6be6c3_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_93b9ec6be6c3_6 (e : Evidence) :
    review check_93b9ec6be6c3_6 e = .missing ↔ gap check_93b9ec6be6c3_6 e :=
  gap_iff check_93b9ec6be6c3_6 e
example : tests check_93b9ec6be6c3_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十一条（节选）　经批准的湿地保护规划应当向社会公布，
公示公开要求
-/
def check_feaebb307d06_11 : Rule := ⟨"经批准的湿地保护规划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_feaebb307d06_11 (e : Evidence) :
    review check_feaebb307d06_11 e = .missing ↔ gap check_feaebb307d06_11 e :=
  gap_iff check_feaebb307d06_11 e
example : tests check_feaebb307d06_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第十二条（节选）　燃气管理部门应当公布燃气经营许可条件和程序，
公示公开要求
-/
def check_615ac503356b_12 : Rule := ⟨"燃气管理部门", none, "", none, .publish, "公布", "燃气经营许可条件和程序"⟩
theorem rule_615ac503356b_12 (e : Evidence) :
    review check_615ac503356b_12 e = .missing ↔ gap check_615ac503356b_12 e :=
  gap_iff check_615ac503356b_12 e
example : tests check_615ac503356b_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
