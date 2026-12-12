import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十四条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_0ce8f41ab7e1_14 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0ce8f41ab7e1_14 (e : Evidence) :
    review check_0ce8f41ab7e1_14 e = .missing ↔ gap check_0ce8f41ab7e1_14 e :=
  gap_iff check_0ce8f41ab7e1_14 e
example : tests check_0ce8f41ab7e1_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三十六条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本及相关资料。
报告报送要求
-/
def check_0ce8f41ab7e1_36 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_0ce8f41ab7e1_36 (e : Evidence) :
    review check_0ce8f41ab7e1_36 e = .missing ↔ gap check_0ce8f41ab7e1_36 e :=
  gap_iff check_0ce8f41ab7e1_36 e
example : tests check_0ce8f41ab7e1_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0ce8f41ab7e1_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0ce8f41ab7e1_46 (e : Evidence) :
    review check_0ce8f41ab7e1_46 e = .missing ↔ gap check_0ce8f41ab7e1_46 e :=
  gap_iff check_0ce8f41ab7e1_46 e
example : tests check_0ce8f41ab7e1_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十七条（节选）　市、县（市、区）人民政府住房城乡建设主管部门应当将海绵城市建设内容纳入竣工验收备案。
登记备案要求
-/
def check_d9e259300634_17 : Rule := ⟨"市、县（市、区）人民政府住房城乡建设主管部门", none, "将海绵城市建设内容纳入竣工验收", none, .register, "备案", ""⟩
theorem rule_d9e259300634_17 (e : Evidence) :
    review check_d9e259300634_17 e = .missing ↔ gap check_d9e259300634_17 e :=
  gap_iff check_d9e259300634_17 e
example : tests check_d9e259300634_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
