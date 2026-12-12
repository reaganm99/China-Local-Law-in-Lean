import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e170ceb835b4_37 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e170ceb835b4_37 (e : Evidence) :
    review check_e170ceb835b4_37 e = .missing ↔ gap check_e170ceb835b4_37 e :=
  gap_iff check_e170ceb835b4_37 e
example : tests check_e170ceb835b4_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第四十四条（节选）　终止审议决定应当告知提案人。
通知告知要求
-/
def check_e170ceb835b4_44 : Rule := ⟨"终止审议决定", none, "", none, .notify, "告知", "提案人"⟩
theorem rule_e170ceb835b4_44 (e : Evidence) :
    review check_e170ceb835b4_44 e = .missing ↔ gap check_e170ceb835b4_44 e :=
  gap_iff check_e170ceb835b4_44 e
example : tests check_e170ceb835b4_44 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
