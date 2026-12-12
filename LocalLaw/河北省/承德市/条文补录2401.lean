import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_76f97ed2bf2d_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_76f97ed2bf2d_32 (e : Evidence) :
    review check_76f97ed2bf2d_32 e = .missing ↔ gap check_76f97ed2bf2d_32 e :=
  gap_iff check_76f97ed2bf2d_32 e
example : tests check_76f97ed2bf2d_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第四条（节选）　水源涵养功能区保护规划应当报同级人大常委会和上一级人民政府备案。
登记备案要求
-/
def check_29d50d881d55_4 : Rule := ⟨"水源涵养功能区保护规划", none, "报同级人大常委会和上一级人民政府", none, .register, "备案", ""⟩
theorem rule_29d50d881d55_4 (e : Evidence) :
    review check_29d50d881d55_4 e = .missing ↔ gap check_29d50d881d55_4 e :=
  gap_iff check_29d50d881d55_4 e
example : tests check_29d50d881d55_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
