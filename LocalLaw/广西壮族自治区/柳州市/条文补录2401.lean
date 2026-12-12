import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第十条（节选）　市、区住房和城乡建设、城乡规划、文物等主管部门应当公布举报方式，
公示公开要求
-/
def check_9134ee6f3886_10 : Rule := ⟨"市、区住房和城乡建设、城乡规划、文物等主管部门", none, "", none, .publish, "公布", "举报方式"⟩
theorem rule_9134ee6f3886_10 (e : Evidence) :
    review check_9134ee6f3886_10 e = .missing ↔ gap check_9134ee6f3886_10 e :=
  gap_iff check_9134ee6f3886_10 e
example : tests check_9134ee6f3886_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_625dff11d637_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_625dff11d637_40 (e : Evidence) :
    review check_625dff11d637_40 e = .missing ↔ gap check_625dff11d637_40 e :=
  gap_iff check_625dff11d637_40 e
example : tests check_625dff11d637_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
