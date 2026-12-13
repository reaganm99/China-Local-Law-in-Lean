import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十九条（节选）　申请林木品种审定、认定、备案的，申请人应当向市园林绿化部门指定机构提交林木品种的标准样品，
报告报送要求
-/
def check_ea7d5f1b9db0_29 : Rule := ⟨"申请林木品种审定、认定、备案的，申请人", none, "向市园林绿化部门指定机构", none, .report, "提交", "林木品种的标准样品"⟩
theorem rule_ea7d5f1b9db0_29 (e : Evidence) :
    review check_ea7d5f1b9db0_29 e = .missing ↔ gap check_ea7d5f1b9db0_29 e :=
  gap_iff check_ea7d5f1b9db0_29 e
example : tests check_ea7d5f1b9db0_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
