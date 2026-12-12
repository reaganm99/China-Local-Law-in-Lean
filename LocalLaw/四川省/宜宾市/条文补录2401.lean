import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十七条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_6debdb6cee23_17 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_6debdb6cee23_17 (e : Evidence) :
    review check_6debdb6cee23_17 e = .missing ↔ gap check_6debdb6cee23_17 e :=
  gap_iff check_6debdb6cee23_17 e
example : tests check_6debdb6cee23_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第三十七条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本及相关资料。
报告报送要求
-/
def check_6debdb6cee23_37 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_6debdb6cee23_37 (e : Evidence) :
    review check_6debdb6cee23_37 e = .missing ↔ gap check_6debdb6cee23_37 e :=
  gap_iff check_6debdb6cee23_37 e
example : tests check_6debdb6cee23_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_6debdb6cee23_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6debdb6cee23_48 (e : Evidence) :
    review check_6debdb6cee23_48 e = .missing ↔ gap check_6debdb6cee23_48 e :=
  gap_iff check_6debdb6cee23_48 e
example : tests check_6debdb6cee23_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七十一条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_6debdb6cee23_71 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6debdb6cee23_71 (e : Evidence) :
    review check_6debdb6cee23_71 e = .missing ↔ gap check_6debdb6cee23_71 e :=
  gap_iff check_6debdb6cee23_71 e
example : tests check_6debdb6cee23_71 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第八条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_b4f1c5c264b9_8 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_b4f1c5c264b9_8 (e : Evidence) :
    review check_b4f1c5c264b9_8 e = .missing ↔ gap check_b4f1c5c264b9_8 e :=
  gap_iff check_b4f1c5c264b9_8 e
example : tests check_b4f1c5c264b9_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
