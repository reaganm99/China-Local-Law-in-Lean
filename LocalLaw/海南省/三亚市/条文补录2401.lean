import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十九条（节选）　有关机关应当在收到审议意见之日起三个月内向常务委员会提交研究处理情况的报告。
报告报送要求
-/
def check_5c7e6830570b_29 : Rule := ⟨"有关机关", none, "在收到审议意见之日起三个月内向常务委员会提交研究处理情况的", none, .report, "报告", ""⟩
theorem rule_5c7e6830570b_29 (e : Evidence) :
    review check_5c7e6830570b_29 e = .missing ↔ gap check_5c7e6830570b_29 e :=
  gap_iff check_5c7e6830570b_29 e
example : tests check_5c7e6830570b_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
