import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十三条（节选）　州人民政府和代表大会专门委员会向常务委员会提出的立法项目建议，一般应当在常务委员会会议通过年度工作要点三十日前提交。
报告报送要求
-/
def check_820c4fada633_13 : Rule := ⟨"州人民政府和代表大会专门委员会向常务委员会提出的立法项目建议，一般", none, "在常务委员会会议通过年度工作要点三十日前", none, .report, "提交", ""⟩
theorem rule_820c4fada633_13 (e : Evidence) :
    review check_820c4fada633_13 e = .missing ↔ gap check_820c4fada633_13 e :=
  gap_iff check_820c4fada633_13 e
example : tests check_820c4fada633_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_820c4fada633_22 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_820c4fada633_22 (e : Evidence) :
    review check_820c4fada633_22 e = .missing ↔ gap check_820c4fada633_22 e :=
  gap_iff check_820c4fada633_22 e
example : tests check_820c4fada633_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
