import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十三条（节选）　听证会的内容、对象、时间、地点等应当在举行听证会十五日前向社会公告。
公示公开要求
-/
def check_14fac2b78656_33 : Rule := ⟨"听证会的内容、对象、时间、地点等", none, "在举行听证会十五日前", some "向社会", .publish, "公告", ""⟩
theorem rule_14fac2b78656_33 (e : Evidence) :
    review check_14fac2b78656_33 e = .missing ↔ gap check_14fac2b78656_33 e :=
  gap_iff check_14fac2b78656_33 e
example : tests check_14fac2b78656_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
