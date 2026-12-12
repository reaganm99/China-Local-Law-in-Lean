import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第五条（节选）　各级河长名单应当向社会公布，
公示公开要求
-/
def check_5958eb69a7e1_5 : Rule := ⟨"各级河长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_5958eb69a7e1_5 (e : Evidence) :
    review check_5958eb69a7e1_5 e = .missing ↔ gap check_5958eb69a7e1_5 e :=
  gap_iff check_5958eb69a7e1_5 e
example : tests check_5958eb69a7e1_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第六条（节选）　县（市、区）人民政府依据市人民政府的规定，每年度对辖区内镇人民政府、街道办事处及其负责人和县级负有水环境保护监督管理职责的部门及其负责人进行考核评价，考核评价结果应当向社会公开。
公示公开要求
-/
def check_1a77aa2fed82_6 : Rule := ⟨"县（市、区）人民政府依据市人民政府的规定，每年度对辖区内镇人民政府、街道办事处及其负责人和县级负有水环境保护监督管理职责的部门及其负责人进行考核评价，考核评价结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_1a77aa2fed82_6 (e : Evidence) :
    review check_1a77aa2fed82_6 e = .missing ↔ gap check_1a77aa2fed82_6 e :=
  gap_iff check_1a77aa2fed82_6 e
example : tests check_1a77aa2fed82_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十二条（节选）　经常务委员会会议一次审议即交付表决的法规案，应当在全体会议上听取提案人的说明、有关专门委员会的审议意见、监察法制和司法委员会关于法规草案审议结果的报告。
报告报送要求
-/
def check_ff8c0b74d175_42 : Rule := ⟨"经常务委员会会议一次审议即交付表决的法规案，", none, "在全体会议上听取提案人的说明、有关专门委员会的审议意见、监察法制和司法委员会关于法规草案审议结果的", none, .report, "报告", ""⟩
theorem rule_ff8c0b74d175_42 (e : Evidence) :
    review check_ff8c0b74d175_42 e = .missing ↔ gap check_ff8c0b74d175_42 e :=
  gap_iff check_ff8c0b74d175_42 e
example : tests check_ff8c0b74d175_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ff8c0b74d175_50 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ff8c0b74d175_50 (e : Evidence) :
    review check_ff8c0b74d175_50 e = .missing ↔ gap check_ff8c0b74d175_50 e :=
  gap_iff check_ff8c0b74d175_50 e
example : tests check_ff8c0b74d175_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
