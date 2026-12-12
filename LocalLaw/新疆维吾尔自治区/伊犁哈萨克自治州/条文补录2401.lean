import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_de809fdb6188_20 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_de809fdb6188_20 (e : Evidence) :
    review check_de809fdb6188_20 e = .missing ↔ gap check_de809fdb6188_20 e :=
  gap_iff check_de809fdb6188_20 e
example : tests check_de809fdb6188_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十九条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_de809fdb6188_39 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_de809fdb6188_39 (e : Evidence) :
    review check_de809fdb6188_39 e = .missing ↔ gap check_de809fdb6188_39 e :=
  gap_iff check_de809fdb6188_39 e
example : tests check_de809fdb6188_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第四十四条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_de809fdb6188_44 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_de809fdb6188_44 (e : Evidence) :
    review check_de809fdb6188_44 e = .missing ↔ gap check_de809fdb6188_44 e :=
  gap_iff check_de809fdb6188_44 e
example : tests check_de809fdb6188_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十五条（节选）　罢免自治州人民代表大会选出的自治区人民代表大会代表，应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_e565cc57b887_45 : Rule := ⟨"罢免自治州人民代表大会选出的自治区人民代表大会代表，", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_e565cc57b887_45 (e : Evidence) :
    review check_e565cc57b887_45 e = .missing ↔ gap check_e565cc57b887_45 e :=
  gap_iff check_e565cc57b887_45 e
example : tests check_e565cc57b887_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
