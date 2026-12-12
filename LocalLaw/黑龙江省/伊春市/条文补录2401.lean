import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十条（节选）　地方性法规的公告应当载明该地方性法规的制定、批准机关和通过、批准、施行日期。
登记备案要求
-/
def check_b49fe23c210b_60 : Rule := ⟨"地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定、批准机关和通过、批准、施行日期"⟩
theorem rule_b49fe23c210b_60 (e : Evidence) :
    review check_b49fe23c210b_60 e = .missing ↔ gap check_b49fe23c210b_60 e :=
  gap_iff check_b49fe23c210b_60 e
example : tests check_b49fe23c210b_60 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十九条（节选）　地下管线权属单位每年应当向测绘管理单位报送更改、报废、漏测部分的管线现状图和资料。
报告报送要求
-/
def check_e661935c6fa3_29 : Rule := ⟨"地下管线权属单位每年", none, "向测绘管理单位", none, .report, "报送", "更改、报废、漏测部分的管线现状图和资料"⟩
theorem rule_e661935c6fa3_29 (e : Evidence) :
    review check_e661935c6fa3_29 e = .missing ↔ gap check_e661935c6fa3_29 e :=
  gap_iff check_e661935c6fa3_29 e
example : tests check_e661935c6fa3_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第五十一条（节选）　城乡规划主管部门、城管执法部门应当将监督检查情况和处理结果依法公开，
公示公开要求
-/
def check_e661935c6fa3_51 : Rule := ⟨"城乡规划主管部门、城管执法部门", none, "将监督检查情况和处理结果", some "依法", .publish, "公开", ""⟩
theorem rule_e661935c6fa3_51 (e : Evidence) :
    review check_e661935c6fa3_51 e = .missing ↔ gap check_e661935c6fa3_51 e :=
  gap_iff check_e661935c6fa3_51 e
example : tests check_e661935c6fa3_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
