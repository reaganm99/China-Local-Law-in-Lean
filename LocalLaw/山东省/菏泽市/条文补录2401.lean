import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第十一条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_27cc98f88101_11 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_27cc98f88101_11 (e : Evidence) :
    review check_27cc98f88101_11 e = .missing ↔ gap check_27cc98f88101_11 e :=
  gap_iff check_27cc98f88101_11 e
example : tests check_27cc98f88101_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
