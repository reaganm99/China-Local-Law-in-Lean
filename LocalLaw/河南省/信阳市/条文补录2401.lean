import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_ea33ca1693db_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_ea33ca1693db_6 (e : Evidence) :
    review check_ea33ca1693db_6 e = .missing ↔ gap check_ea33ca1693db_6 e :=
  gap_iff check_ea33ca1693db_6 e
example : tests check_ea33ca1693db_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
