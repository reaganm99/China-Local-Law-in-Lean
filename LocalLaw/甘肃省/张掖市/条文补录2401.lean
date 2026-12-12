import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第七条（节选）　调查评价成果应当依法向社会公布。
公示公开要求
-/
def check_1df3539796b1_7 : Rule := ⟨"调查评价成果", some "依法", "向社会", none, .publish, "公布", ""⟩
theorem rule_1df3539796b1_7 (e : Evidence) :
    review check_1df3539796b1_7 e = .missing ↔ gap check_1df3539796b1_7 e :=
  gap_iff check_1df3539796b1_7 e
example : tests check_1df3539796b1_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十七条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_6f8457095d3f_47 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_6f8457095d3f_47 (e : Evidence) :
    review check_6f8457095d3f_47 e = .missing ↔ gap check_6f8457095d3f_47 e :=
  gap_iff check_6f8457095d3f_47 e
example : tests check_6f8457095d3f_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0c81645cd16c_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0c81645cd16c_39 (e : Evidence) :
    review check_0c81645cd16c_39 e = .missing ↔ gap check_0c81645cd16c_39 e :=
  gap_iff check_0c81645cd16c_39 e
example : tests check_0c81645cd16c_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
