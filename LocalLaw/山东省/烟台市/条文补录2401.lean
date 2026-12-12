import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_77fa3048e858_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_77fa3048e858_36 (e : Evidence) :
    review check_77fa3048e858_36 e = .missing ↔ gap check_77fa3048e858_36 e :=
  gap_iff check_77fa3048e858_36 e
example : tests check_77fa3048e858_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第七条（节选）　市、县（市、区）人民政府应当向本级人民代表大会常务委员会报告山体保护工作情况，
报告报送要求
-/
def check_7fc810291c8b_7 : Rule := ⟨"市、县（市、区）人民政府", none, "向本级人民代表大会常务委员会", none, .report, "报告", "山体保护工作情况"⟩
theorem rule_7fc810291c8b_7 (e : Evidence) :
    review check_7fc810291c8b_7 e = .missing ↔ gap check_7fc810291c8b_7 e :=
  gap_iff check_7fc810291c8b_7 e
example : tests check_7fc810291c8b_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
