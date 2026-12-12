import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十条（节选）　申请列入年度立法计划的立法建议项目，提出项目的单位应当提交立项申请报告。
报告报送要求
-/
def check_b974e8d83f89_10 : Rule := ⟨"申请列入年度立法计划的立法建议项目，提出项目的单位", none, "", none, .report, "提交", "立项申请报告"⟩
theorem rule_b974e8d83f89_10 (e : Evidence) :
    review check_b974e8d83f89_10 e = .missing ↔ gap check_b974e8d83f89_10 e :=
  gap_iff check_b974e8d83f89_10 e
example : tests check_b974e8d83f89_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_b974e8d83f89_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b974e8d83f89_38 (e : Evidence) :
    review check_b974e8d83f89_38 e = .missing ↔ gap check_b974e8d83f89_38 e :=
  gap_iff check_b974e8d83f89_38 e
example : tests check_b974e8d83f89_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十五条（节选）　常务委员会的撤销决定应当向社会公布。
公示公开要求
-/
def check_b974e8d83f89_65 : Rule := ⟨"常务委员会的撤销决定", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_b974e8d83f89_65 (e : Evidence) :
    review check_b974e8d83f89_65 e = .missing ↔ gap check_b974e8d83f89_65 e :=
  gap_iff check_b974e8d83f89_65 e
example : tests check_b974e8d83f89_65 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第十二条（节选）　申报时应当提交红色文化遗存的名称、类型、详细地点、文化内涵、产权归属、保护范围、建设控制地带、保护管理部门等说明材料。
报告报送要求
-/
def check_099bab24fe28_12 : Rule := ⟨"申报时", none, "", none, .report, "提交", "红色文化遗存的名称、类型、详细地点、文化内涵、产权归属、保护范围、建设控制地带、保护管理部门等说明材料"⟩
theorem rule_099bab24fe28_12 (e : Evidence) :
    review check_099bab24fe28_12 e = .missing ↔ gap check_099bab24fe28_12 e :=
  gap_iff check_099bab24fe28_12 e
example : tests check_099bab24fe28_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
