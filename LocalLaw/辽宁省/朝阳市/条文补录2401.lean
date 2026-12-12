import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十一条（节选）　市人民代表大会常务委员会编制的年度立法计划应当报送省人民代表大会法制委员会。
报告报送要求
-/
def check_a4c7a87c16d3_11 : Rule := ⟨"市人民代表大会常务委员会编制的年度立法计划", none, "", none, .report, "报送", "省人民代表大会法制委员会"⟩
theorem rule_a4c7a87c16d3_11 (e : Evidence) :
    review check_a4c7a87c16d3_11 e = .missing ↔ gap check_a4c7a87c16d3_11 e :=
  gap_iff check_a4c7a87c16d3_11 e
example : tests check_a4c7a87c16d3_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a4c7a87c16d3_47 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a4c7a87c16d3_47 (e : Evidence) :
    review check_a4c7a87c16d3_47 e = .missing ↔ gap check_a4c7a87c16d3_47 e :=
  gap_iff check_a4c7a87c16d3_47 e
example : tests check_a4c7a87c16d3_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十八条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_a4c7a87c16d3_48 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a4c7a87c16d3_48 (e : Evidence) :
    review check_a4c7a87c16d3_48 e = .missing ↔ gap check_a4c7a87c16d3_48 e :=
  gap_iff check_a4c7a87c16d3_48 e
example : tests check_a4c7a87c16d3_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第六十二条（节选）　本市地方性法规、地方性法规解释、市政府规章应当依法报送备案。
报告报送要求
-/
def check_a4c7a87c16d3_62 : Rule := ⟨"本市地方性法规、地方性法规解释、市政府规章", some "依法", "", none, .report, "报送", "备案"⟩
theorem rule_a4c7a87c16d3_62 (e : Evidence) :
    review check_a4c7a87c16d3_62 e = .missing ↔ gap check_a4c7a87c16d3_62 e :=
  gap_iff check_a4c7a87c16d3_62 e
example : tests check_a4c7a87c16d3_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第六十七条（节选）　有关的专门委员会、常务委员会法制工作机构应当将审查情况向提出审查建议、审查要求的国家机关、社会团体、企业事业组织以及公民反馈，
通知告知要求
-/
def check_a4c7a87c16d3_67 : Rule := ⟨"有关的专门委员会、常务委员会法制工作机构", none, "将审查情况向提出审查建议、审查要求的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_a4c7a87c16d3_67 (e : Evidence) :
    review check_a4c7a87c16d3_67 e = .missing ↔ gap check_a4c7a87c16d3_67 e :=
  gap_iff check_a4c7a87c16d3_67 e
example : tests check_a4c7a87c16d3_67 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三十四条（节选）　信用主体有轻微、一般、严重失信行为的，有关部门和单位应当告知信用主体，
通知告知要求
-/
def check_a432044acb04_34 : Rule := ⟨"信用主体有轻微、一般、严重失信行为的，有关部门和单位", none, "", none, .notify, "告知", "信用主体"⟩
theorem rule_a432044acb04_34 (e : Evidence) :
    review check_a432044acb04_34 e = .missing ↔ gap check_a432044acb04_34 e :=
  gap_iff check_a432044acb04_34 e
example : tests check_a432044acb04_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
