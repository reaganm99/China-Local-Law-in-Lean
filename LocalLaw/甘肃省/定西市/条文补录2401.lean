import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十九条（节选）　市人民代表大会法制委员会统一审议法规案时，对法规案中的重要问题分歧较大、达不成一致意见时，应当向市人民代表大会常务委员会主任会议报告，
报告报送要求
-/
def check_fe4c05c628f2_39 : Rule := ⟨"市人民代表大会法制委员会统一审议法规案时，对法规案中的重要问题分歧较大、达不成一致意见时，", none, "向市人民代表大会常务委员会主任会议", none, .report, "报告", ""⟩
theorem rule_fe4c05c628f2_39 (e : Evidence) :
    review check_fe4c05c628f2_39 e = .missing ↔ gap check_fe4c05c628f2_39 e :=
  gap_iff check_fe4c05c628f2_39 e
example : tests check_fe4c05c628f2_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
