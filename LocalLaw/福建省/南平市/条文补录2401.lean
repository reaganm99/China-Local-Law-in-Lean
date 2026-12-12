import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十二条（节选）　申请列入年度立法计划的立法建议项目，提出项目的单位应当向常务委员会提交立项申请报告。
报告报送要求
-/
def check_650a97aa7304_12 : Rule := ⟨"申请列入年度立法计划的立法建议项目，提出项目的单位", none, "向常务委员会", none, .report, "提交", "立项申请报告"⟩
theorem rule_650a97aa7304_12 (e : Evidence) :
    review check_650a97aa7304_12 e = .missing ↔ gap check_650a97aa7304_12 e :=
  gap_iff check_650a97aa7304_12 e
example : tests check_650a97aa7304_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第二十四条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_650a97aa7304_24 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_650a97aa7304_24 (e : Evidence) :
    review check_650a97aa7304_24 e = .missing ↔ gap check_650a97aa7304_24 e :=
  gap_iff check_650a97aa7304_24 e
example : tests check_650a97aa7304_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第六十三条（节选）　常务委员会的撤销决定应当向社会公布。
公示公开要求
-/
def check_650a97aa7304_63 : Rule := ⟨"常务委员会的撤销决定", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_650a97aa7304_63 (e : Evidence) :
    review check_650a97aa7304_63 e = .missing ↔ gap check_650a97aa7304_63 e :=
  gap_iff check_650a97aa7304_63 e
example : tests check_650a97aa7304_63 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
