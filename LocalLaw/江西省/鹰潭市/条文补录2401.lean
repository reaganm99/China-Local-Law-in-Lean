import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十七条（节选）　修正法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_ac889c8e4b5b_17 : Rule := ⟨"修正法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_ac889c8e4b5b_17 (e : Evidence) :
    review check_ac889c8e4b5b_17 e = .missing ↔ gap check_ac889c8e4b5b_17 e :=
  gap_iff check_ac889c8e4b5b_17 e
example : tests check_ac889c8e4b5b_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ac889c8e4b5b_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ac889c8e4b5b_39 (e : Evidence) :
    review check_ac889c8e4b5b_39 e = .missing ↔ gap check_ac889c8e4b5b_39 e :=
  gap_iff check_ac889c8e4b5b_39 e
example : tests check_ac889c8e4b5b_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第四十九条（节选）　终止审议决定应当告知提案人。
通知告知要求
-/
def check_ac889c8e4b5b_49 : Rule := ⟨"终止审议决定", none, "", none, .notify, "告知", "提案人"⟩
theorem rule_ac889c8e4b5b_49 (e : Evidence) :
    review check_ac889c8e4b5b_49 e = .missing ↔ gap check_ac889c8e4b5b_49 e :=
  gap_iff check_ac889c8e4b5b_49 e
example : tests check_ac889c8e4b5b_49 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
