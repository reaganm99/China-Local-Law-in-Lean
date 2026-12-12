import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第五条（节选）　市、县（市）、区人民政府农业农村主管部门及其他有关部门应当公开投诉、举报渠道，
公示公开要求
-/
def check_436f31576348_5 : Rule := ⟨"市、县（市）、区人民政府农业农村主管部门及其他有关部门", none, "", none, .publish, "公开", "投诉、举报渠道"⟩
theorem rule_436f31576348_5 (e : Evidence) :
    review check_436f31576348_5 e = .missing ↔ gap check_436f31576348_5 e :=
  gap_iff check_436f31576348_5 e
example : tests check_436f31576348_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第十五条（节选）　考核结果应当向社会公开；
公示公开要求
-/
def check_da10778a139f_15 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_da10778a139f_15 (e : Evidence) :
    review check_da10778a139f_15 e = .missing ↔ gap check_da10778a139f_15 e :=
  gap_iff check_da10778a139f_15 e
example : tests check_da10778a139f_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
