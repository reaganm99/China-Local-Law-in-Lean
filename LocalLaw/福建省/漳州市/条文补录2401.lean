import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第九条（节选）　申请列入年度立法计划的立法建议项目，提出项目的单位应当提交立项申请报告。
报告报送要求
-/
def check_a97c2fdcdf8b_9 : Rule := ⟨"申请列入年度立法计划的立法建议项目，提出项目的单位", none, "", none, .report, "提交", "立项申请报告"⟩
theorem rule_a97c2fdcdf8b_9 (e : Evidence) :
    review check_a97c2fdcdf8b_9 e = .missing ↔ gap check_a97c2fdcdf8b_9 e :=
  gap_iff check_a97c2fdcdf8b_9 e
example : tests check_a97c2fdcdf8b_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a97c2fdcdf8b_37 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a97c2fdcdf8b_37 (e : Evidence) :
    review check_a97c2fdcdf8b_37 e = .missing ↔ gap check_a97c2fdcdf8b_37 e :=
  gap_iff check_a97c2fdcdf8b_37 e
example : tests check_a97c2fdcdf8b_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十一条（节选）　法制委员会与有关专门委员会、常务委员会有关工作机构之间，对法规草案的重要问题意见不一致时，应当向主任会议报告。
报告报送要求
-/
def check_a97c2fdcdf8b_41 : Rule := ⟨"法制委员会与有关专门委员会、常务委员会有关工作机构之间，对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_a97c2fdcdf8b_41 (e : Evidence) :
    review check_a97c2fdcdf8b_41 e = .missing ↔ gap check_a97c2fdcdf8b_41 e :=
  gap_iff check_a97c2fdcdf8b_41 e
example : tests check_a97c2fdcdf8b_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第三条（节选）　依法划定的饮用水水源保护区和保护范围的地理界线、具体范围、保护措施以及确定的饮用水水源管理单位应当向社会公布。
公示公开要求
-/
def check_2b80cc9487a2_3 : Rule := ⟨"依法划定的饮用水水源保护区和保护范围的地理界线、具体范围、保护措施以及确定的饮用水水源管理单位", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_2b80cc9487a2_3 (e : Evidence) :
    review check_2b80cc9487a2_3 e = .missing ↔ gap check_2b80cc9487a2_3 e :=
  gap_iff check_2b80cc9487a2_3 e
example : tests check_2b80cc9487a2_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
