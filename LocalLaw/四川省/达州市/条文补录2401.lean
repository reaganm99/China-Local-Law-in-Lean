import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三十八条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本和说明及有关资料。
报告报送要求
-/
def check_3ff67212623f_38 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本和说明及有关资料"⟩
theorem rule_3ff67212623f_38 (e : Evidence) :
    review check_3ff67212623f_38 e = .missing ↔ gap check_3ff67212623f_38 e :=
  gap_iff check_3ff67212623f_38 e
example : tests check_3ff67212623f_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_3ff67212623f_49 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_3ff67212623f_49 (e : Evidence) :
    review check_3ff67212623f_49 e = .missing ↔ gap check_3ff67212623f_49 e :=
  gap_iff check_3ff67212623f_49 e
example : tests check_3ff67212623f_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
