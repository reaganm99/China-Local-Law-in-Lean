import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十一条（节选）　常务委员会组成人员、有关的专门委员会，对法规草案的重要问题意见不一致时，法制委员会应当向主任会议报告，
报告报送要求
-/
def check_995ca5643240_41 : Rule := ⟨"常务委员会组成人员、有关的专门委员会，对法规草案的重要问题意见不一致时，法制委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_995ca5643240_41 (e : Evidence) :
    review check_995ca5643240_41 e = .missing ↔ gap check_995ca5643240_41 e :=
  gap_iff check_995ca5643240_41 e
example : tests check_995ca5643240_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十三条（节选）　公告应当载明该法规的制定机关、批准机关和通过、批准、施行的日期。
登记备案要求
-/
def check_995ca5643240_63 : Rule := ⟨"公告", none, "", none, .register, "载明", "该法规的制定机关、批准机关和通过、批准、施行的日期"⟩
theorem rule_995ca5643240_63 (e : Evidence) :
    review check_995ca5643240_63 e = .missing ↔ gap check_995ca5643240_63 e :=
  gap_iff check_995ca5643240_63 e
example : tests check_995ca5643240_63 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十四条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_ff1f610a09ca_14 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_ff1f610a09ca_14 (e : Evidence) :
    review check_ff1f610a09ca_14 e = .missing ↔ gap check_ff1f610a09ca_14 e :=
  gap_iff check_ff1f610a09ca_14 e
example : tests check_ff1f610a09ca_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四十四条（节选）　罢免自治州选出的自治区人民代表大会代表，应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_ff1f610a09ca_44 : Rule := ⟨"罢免自治州选出的自治区人民代表大会代表，", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_ff1f610a09ca_44 (e : Evidence) :
    review check_ff1f610a09ca_44 e = .missing ↔ gap check_ff1f610a09ca_44 e :=
  gap_iff check_ff1f610a09ca_44 e
example : tests check_ff1f610a09ca_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
