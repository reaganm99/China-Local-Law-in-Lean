import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_36473c9b213a_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_36473c9b213a_41 (e : Evidence) :
    review check_36473c9b213a_41 e = .missing ↔ gap check_36473c9b213a_41 e :=
  gap_iff check_36473c9b213a_41 e
example : tests check_36473c9b213a_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十三条（节选）　生活垃圾处理收费标准应当向社会公布。
公示公开要求
-/
def check_5258097beab7_23 : Rule := ⟨"生活垃圾处理收费标准", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_5258097beab7_23 (e : Evidence) :
    review check_5258097beab7_23 e = .missing ↔ gap check_5258097beab7_23 e :=
  gap_iff check_5258097beab7_23 e
example : tests check_5258097beab7_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
