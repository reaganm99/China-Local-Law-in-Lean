import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第九条（节选）　招商引资成果应当向社会公开，
公示公开要求
-/
def check_17ce3eecf48b_9 : Rule := ⟨"招商引资成果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_17ce3eecf48b_9 (e : Evidence) :
    review check_17ce3eecf48b_9 e = .missing ↔ gap check_17ce3eecf48b_9 e :=
  gap_iff check_17ce3eecf48b_9 e
example : tests check_17ce3eecf48b_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_3c1549533e0f_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3c1549533e0f_6 (e : Evidence) :
    review check_3c1549533e0f_6 e = .missing ↔ gap check_3c1549533e0f_6 e :=
  gap_iff check_3c1549533e0f_6 e
example : tests check_3c1549533e0f_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
