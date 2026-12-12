import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十五条（节选）　决定终止审议的法规案，应当向自治州人民代表大会下次会议报告。
报告报送要求
-/
def check_73c48b1aaf1b_25 : Rule := ⟨"决定终止审议的法规案，", none, "向自治州人民代表大会下次会议", none, .report, "报告", ""⟩
theorem rule_73c48b1aaf1b_25 (e : Evidence) :
    review check_73c48b1aaf1b_25 e = .missing ↔ gap check_73c48b1aaf1b_25 e :=
  gap_iff check_73c48b1aaf1b_25 e
example : tests check_73c48b1aaf1b_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_73c48b1aaf1b_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_73c48b1aaf1b_38 (e : Evidence) :
    review check_73c48b1aaf1b_38 e = .missing ↔ gap check_73c48b1aaf1b_38 e :=
  gap_iff check_73c48b1aaf1b_38 e
example : tests check_73c48b1aaf1b_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十一条（节选）　评估报告应当印发常务委员会会议。
文件送达要求
-/
def check_73c48b1aaf1b_41 : Rule := ⟨"评估报告", none, "", none, .deliver, "印发", "常务委员会会议"⟩
theorem rule_73c48b1aaf1b_41 (e : Evidence) :
    review check_73c48b1aaf1b_41 e = .missing ↔ gap check_73c48b1aaf1b_41 e :=
  gap_iff check_73c48b1aaf1b_41 e
example : tests check_73c48b1aaf1b_41 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
