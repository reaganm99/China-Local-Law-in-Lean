import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十六条（节选）　专门委员会之间对法规案中的重要问题意见不一致时，法制委员会应当向主任会议报告，
报告报送要求
-/
def check_c3732a083d8c_36 : Rule := ⟨"专门委员会之间对法规案中的重要问题意见不一致时，法制委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_c3732a083d8c_36 (e : Evidence) :
    review check_c3732a083d8c_36 e = .missing ↔ gap check_c3732a083d8c_36 e :=
  gap_iff check_c3732a083d8c_36 e
example : tests check_c3732a083d8c_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c3732a083d8c_37 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c3732a083d8c_37 (e : Evidence) :
    review check_c3732a083d8c_37 e = .missing ↔ gap check_c3732a083d8c_37 e :=
  gap_iff check_c3732a083d8c_37 e
example : tests check_c3732a083d8c_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
