import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十一条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_f8464127ec6a_21 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_f8464127ec6a_21 (e : Evidence) :
    review check_f8464127ec6a_21 e = .missing ↔ gap check_f8464127ec6a_21 e :=
  gap_iff check_f8464127ec6a_21 e
example : tests check_f8464127ec6a_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_f8464127ec6a_34 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f8464127ec6a_34 (e : Evidence) :
    review check_f8464127ec6a_34 e = .missing ↔ gap check_f8464127ec6a_34 e :=
  gap_iff check_f8464127ec6a_34 e
example : tests check_f8464127ec6a_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十三条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_f8464127ec6a_53 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_f8464127ec6a_53 (e : Evidence) :
    review check_f8464127ec6a_53 e = .missing ↔ gap check_f8464127ec6a_53 e :=
  gap_iff check_f8464127ec6a_53 e
example : tests check_f8464127ec6a_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十五条（节选）　修改的法规应当公布新的法规文本。
公示公开要求
-/
def check_f8464127ec6a_55 : Rule := ⟨"修改的法规", none, "", none, .publish, "公布", "新的法规文本"⟩
theorem rule_f8464127ec6a_55 (e : Evidence) :
    review check_f8464127ec6a_55 e = .missing ↔ gap check_f8464127ec6a_55 e :=
  gap_iff check_f8464127ec6a_55 e
example : tests check_f8464127ec6a_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第十五条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_073362df1073_15 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_073362df1073_15 (e : Evidence) :
    review check_073362df1073_15 e = .missing ↔ gap check_073362df1073_15 e :=
  gap_iff check_073362df1073_15 e
example : tests check_073362df1073_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十三条（节选）　罢免自治州选出的自治区人民代表大会代表，应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_073362df1073_43 : Rule := ⟨"罢免自治州选出的自治区人民代表大会代表，", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_073362df1073_43 (e : Evidence) :
    review check_073362df1073_43 e = .missing ↔ gap check_073362df1073_43 e :=
  gap_iff check_073362df1073_43 e
example : tests check_073362df1073_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
