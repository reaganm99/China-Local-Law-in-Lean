import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第二十七条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_ce7feb9a3e25_27 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_ce7feb9a3e25_27 (e : Evidence) :
    review check_ce7feb9a3e25_27 e = .missing ↔ gap check_ce7feb9a3e25_27 e :=
  gap_iff check_ce7feb9a3e25_27 e
example : tests check_ce7feb9a3e25_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第三十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ce7feb9a3e25_35 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ce7feb9a3e25_35 (e : Evidence) :
    review check_ce7feb9a3e25_35 e = .missing ↔ gap check_ce7feb9a3e25_35 e :=
  gap_iff check_ce7feb9a3e25_35 e
example : tests check_ce7feb9a3e25_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十七条（节选）　景区（点）应当公布主管部门核定的最大承载量，
公示公开要求
-/
def check_d62a4ddcdbe3_27 : Rule := ⟨"景区（点）", none, "", none, .publish, "公布", "主管部门核定的最大承载量"⟩
theorem rule_d62a4ddcdbe3_27 (e : Evidence) :
    review check_d62a4ddcdbe3_27 e = .missing ↔ gap check_d62a4ddcdbe3_27 e :=
  gap_iff check_d62a4ddcdbe3_27 e
example : tests check_d62a4ddcdbe3_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
