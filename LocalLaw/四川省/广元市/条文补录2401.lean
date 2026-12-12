import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十三条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_b6c931c2d55c_13 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_b6c931c2d55c_13 (e : Evidence) :
    review check_b6c931c2d55c_13 e = .missing ↔ gap check_b6c931c2d55c_13 e :=
  gap_iff check_b6c931c2d55c_13 e
example : tests check_b6c931c2d55c_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十四条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本及相关资料。
报告报送要求
-/
def check_b6c931c2d55c_34 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_b6c931c2d55c_34 (e : Evidence) :
    review check_b6c931c2d55c_34 e = .missing ↔ gap check_b6c931c2d55c_34 e :=
  gap_iff check_b6c931c2d55c_34 e
example : tests check_b6c931c2d55c_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十六条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_b6c931c2d55c_56 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b6c931c2d55c_56 (e : Evidence) :
    review check_b6c931c2d55c_56 e = .missing ↔ gap check_b6c931c2d55c_56 e :=
  gap_iff check_b6c931c2d55c_56 e
example : tests check_b6c931c2d55c_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十三条（节选）　市、县区人民政府应当公布辖区内饮用水水源保护区、备用饮用水水源保护区的名称及范围，
公示公开要求
-/
def check_8c227f46cd81_13 : Rule := ⟨"市、县区人民政府", none, "", none, .publish, "公布", "辖区内饮用水水源保护区、备用饮用水水源保护区的名称及范围"⟩
theorem rule_8c227f46cd81_13 (e : Evidence) :
    review check_8c227f46cd81_13 e = .missing ↔ gap check_8c227f46cd81_13 e :=
  gap_iff check_8c227f46cd81_13 e
example : tests check_8c227f46cd81_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
