import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_5618bb46c001_20 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_5618bb46c001_20 (e : Evidence) :
    review check_5618bb46c001_20 e = .missing ↔ gap check_5618bb46c001_20 e :=
  gap_iff check_5618bb46c001_20 e
example : tests check_5618bb46c001_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_5618bb46c001_37 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_5618bb46c001_37 (e : Evidence) :
    review check_5618bb46c001_37 e = .missing ↔ gap check_5618bb46c001_37 e :=
  gap_iff check_5618bb46c001_37 e
example : tests check_5618bb46c001_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十二条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_6c7a4130b23d_22 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_6c7a4130b23d_22 (e : Evidence) :
    review check_6c7a4130b23d_22 e = .missing ↔ gap check_6c7a4130b23d_22 e :=
  gap_iff check_6c7a4130b23d_22 e
example : tests check_6c7a4130b23d_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十一条（节选）　对本州出席自治区人民代表大会代表的罢免案，经自治州人民代表大会通过后，罢免的决议应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_6c7a4130b23d_61 : Rule := ⟨"对本州出席自治区人民代表大会代表的罢免案，经自治州人民代表大会通过后，罢免的决议", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_6c7a4130b23d_61 (e : Evidence) :
    review check_6c7a4130b23d_61 e = .missing ↔ gap check_6c7a4130b23d_61 e :=
  gap_iff check_6c7a4130b23d_61 e
example : tests check_6c7a4130b23d_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
