import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第九条（节选）　热线事项办理情况应当向社会公开，
公示公开要求
-/
def check_7cec47f9997d_9 : Rule := ⟨"热线事项办理情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_7cec47f9997d_9 (e : Evidence) :
    review check_7cec47f9997d_9 e = .missing ↔ gap check_7cec47f9997d_9 e :=
  gap_iff check_7cec47f9997d_9 e
example : tests check_7cec47f9997d_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_7c2358d84109_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_7c2358d84109_32 (e : Evidence) :
    review check_7c2358d84109_32 e = .missing ↔ gap check_7c2358d84109_32 e :=
  gap_iff check_7c2358d84109_32 e
example : tests check_7c2358d84109_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
