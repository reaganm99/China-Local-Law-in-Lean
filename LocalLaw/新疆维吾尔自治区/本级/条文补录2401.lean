import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十七条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_a43a4efdddf9_27 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_a43a4efdddf9_27 (e : Evidence) :
    review check_a43a4efdddf9_27 e = .missing ↔ gap check_a43a4efdddf9_27 e :=
  gap_iff check_a43a4efdddf9_27 e
example : tests check_a43a4efdddf9_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十四条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_a43a4efdddf9_64 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_a43a4efdddf9_64 (e : Evidence) :
    review check_a43a4efdddf9_64 e = .missing ↔ gap check_a43a4efdddf9_64 e :=
  gap_iff check_a43a4efdddf9_64 e
example : tests check_a43a4efdddf9_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十四条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_f8fbae7d799a_14 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_f8fbae7d799a_14 (e : Evidence) :
    review check_f8fbae7d799a_14 e = .missing ↔ gap check_f8fbae7d799a_14 e :=
  gap_iff check_f8fbae7d799a_14 e
example : tests check_f8fbae7d799a_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第四十四条（节选）　罢免自治区选出的全国人民代表大会代表，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_f8fbae7d799a_44 : Rule := ⟨"罢免自治区选出的全国人民代表大会代表，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_f8fbae7d799a_44 (e : Evidence) :
    review check_f8fbae7d799a_44 e = .missing ↔ gap check_f8fbae7d799a_44 e :=
  gap_iff check_f8fbae7d799a_44 e
example : tests check_f8fbae7d799a_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
