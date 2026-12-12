import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四十八条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_10332f7df3b4_48 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_10332f7df3b4_48 (e : Evidence) :
    review check_10332f7df3b4_48 e = .missing ↔ gap check_10332f7df3b4_48 e :=
  gap_iff check_10332f7df3b4_48 e
example : tests check_10332f7df3b4_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_1d64eb3027bf_30 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_1d64eb3027bf_30 (e : Evidence) :
    review check_1d64eb3027bf_30 e = .missing ↔ gap check_1d64eb3027bf_30 e :=
  gap_iff check_1d64eb3027bf_30 e
example : tests check_1d64eb3027bf_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
