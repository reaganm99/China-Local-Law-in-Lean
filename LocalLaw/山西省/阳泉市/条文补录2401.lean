import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十五条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_88a1a68cbcbc_15 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_88a1a68cbcbc_15 (e : Evidence) :
    review check_88a1a68cbcbc_15 e = .missing ↔ gap check_88a1a68cbcbc_15 e :=
  gap_iff check_88a1a68cbcbc_15 e
example : tests check_88a1a68cbcbc_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十五条（节选）　举行听证会的，听证情况应当向常务委员会报告。
报告报送要求
-/
def check_88a1a68cbcbc_45 : Rule := ⟨"举行听证会的，听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_88a1a68cbcbc_45 (e : Evidence) :
    review check_88a1a68cbcbc_45 e = .missing ↔ gap check_88a1a68cbcbc_45 e :=
  gap_iff check_88a1a68cbcbc_45 e
example : tests check_88a1a68cbcbc_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第十三条（节选）　城市公共绿地、道路绿地、风景林地、防护绿地、生产绿地、居住区绿地和单位附属绿地等城市绿化工程设计方案，应当报城市绿化行政主管部门备案。
登记备案要求
-/
def check_6b9dbf899700_13 : Rule := ⟨"城市公共绿地、道路绿地、风景林地、防护绿地、生产绿地、居住区绿地和单位附属绿地等城市绿化工程设计方案，", none, "报城市绿化行政主管部门", none, .register, "备案", ""⟩
theorem rule_6b9dbf899700_13 (e : Evidence) :
    review check_6b9dbf899700_13 e = .missing ↔ gap check_6b9dbf899700_13 e :=
  gap_iff check_6b9dbf899700_13 e
example : tests check_6b9dbf899700_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
