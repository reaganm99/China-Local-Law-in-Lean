import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十五条（节选）　跟踪检查情况应当向市人大常委会主任会议报告。
报告报送要求
-/
def check_a497df2b440f_25 : Rule := ⟨"跟踪检查情况", none, "向市人大常委会主任会议", none, .report, "报告", ""⟩
theorem rule_a497df2b440f_25 (e : Evidence) :
    review check_a497df2b440f_25 e = .missing ↔ gap check_a497df2b440f_25 e :=
  gap_iff check_a497df2b440f_25 e
example : tests check_a497df2b440f_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第十九条（节选）　因吹填固基、整治疏浚河道和涉水工程进行河道采砂的，应当按照要求编制采砂可行性论证报告，
报告报送要求
-/
def check_014df20eb905_19 : Rule := ⟨"因吹填固基、整治疏浚河道和涉水工程进行河道采砂的，", none, "按照要求编制采砂可行性论证", none, .report, "报告", ""⟩
theorem rule_014df20eb905_19 (e : Evidence) :
    review check_014df20eb905_19 e = .missing ↔ gap check_014df20eb905_19 e :=
  gap_iff check_014df20eb905_19 e
example : tests check_014df20eb905_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
