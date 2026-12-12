import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十四条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_86c365e18969_14 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_86c365e18969_14 (e : Evidence) :
    review check_86c365e18969_14 e = .missing ↔ gap check_86c365e18969_14 e :=
  gap_iff check_86c365e18969_14 e
example : tests check_86c365e18969_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十三条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_86c365e18969_23 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_86c365e18969_23 (e : Evidence) :
    review check_86c365e18969_23 e = .missing ↔ gap check_86c365e18969_23 e :=
  gap_iff check_86c365e18969_23 e
example : tests check_86c365e18969_23 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十一条（节选）　代表在会议期间提出的询问，有关机关应当在会议期间作出答复。
通知告知要求
-/
def check_86c365e18969_51 : Rule := ⟨"代表在会议期间提出的询问，有关机关", none, "在会议期间作出", none, .notify, "答复", ""⟩
theorem rule_86c365e18969_51 (e : Evidence) :
    review check_86c365e18969_51 e = .missing ↔ gap check_86c365e18969_51 e :=
  gap_iff check_86c365e18969_51 e
example : tests check_86c365e18969_51 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十三条（节选）　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报告，
报告报送要求
-/
def check_86c365e18969_63 : Rule := ⟨"代表要求在大会全体会议上发言的，", none, "在会前向大会秘书处", none, .report, "报告", ""⟩
theorem rule_86c365e18969_63 (e : Evidence) :
    review check_86c365e18969_63 e = .missing ↔ gap check_86c365e18969_63 e :=
  gap_iff check_86c365e18969_63 e
example : tests check_86c365e18969_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
