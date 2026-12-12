import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十七条（节选）　市人民代表大会专门委员会之间对法规案中的重要问题意见不一致时，法制委员会应当向主任会议报告，
报告报送要求
-/
def check_ccda66aa0b63_37 : Rule := ⟨"市人民代表大会专门委员会之间对法规案中的重要问题意见不一致时，法制委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_ccda66aa0b63_37 (e : Evidence) :
    review check_ccda66aa0b63_37 e = .missing ↔ gap check_ccda66aa0b63_37 e :=
  gap_iff check_ccda66aa0b63_37 e
example : tests check_ccda66aa0b63_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ccda66aa0b63_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ccda66aa0b63_38 (e : Evidence) :
    review check_ccda66aa0b63_38 e = .missing ↔ gap check_ccda66aa0b63_38 e :=
  gap_iff check_ccda66aa0b63_38 e
example : tests check_ccda66aa0b63_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第十一条（节选）　物业服务人应当将物业管理区域向全体业主、物业使用人公示。
公示公开要求
-/
def check_e39cb1f0f207_11 : Rule := ⟨"物业服务人", none, "将物业管理区域向全体业主、物业使用人", none, .publish, "公示", ""⟩
theorem rule_e39cb1f0f207_11 (e : Evidence) :
    review check_e39cb1f0f207_11 e = .missing ↔ gap check_e39cb1f0f207_11 e :=
  gap_iff check_e39cb1f0f207_11 e
example : tests check_e39cb1f0f207_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
