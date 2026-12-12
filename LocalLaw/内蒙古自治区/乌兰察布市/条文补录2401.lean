import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0250b44c6cf1_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0250b44c6cf1_38 (e : Evidence) :
    review check_0250b44c6cf1_38 e = .missing ↔ gap check_0250b44c6cf1_38 e :=
  gap_iff check_0250b44c6cf1_38 e
example : tests check_0250b44c6cf1_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十条（节选）　市、旗县人民政府城乡规划行政主管部门应当依法公布建设工程规划许可证的核发情况，
公示公开要求
-/
def check_4e29d5ce8ad7_40 : Rule := ⟨"市、旗县人民政府城乡规划行政主管部门", some "依法", "", none, .publish, "公布", "建设工程规划许可证的核发情况"⟩
theorem rule_4e29d5ce8ad7_40 (e : Evidence) :
    review check_4e29d5ce8ad7_40 e = .missing ↔ gap check_4e29d5ce8ad7_40 e :=
  gap_iff check_4e29d5ce8ad7_40 e
example : tests check_4e29d5ce8ad7_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
