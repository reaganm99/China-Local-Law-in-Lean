import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十四条（节选）　在森林高火险区和草原防火管制区内，县（市）人民政府应当发布禁火令，
公示公开要求
-/
def check_e735523eaed2_24 : Rule := ⟨"在森林高火险区和草原防火管制区内，县（市）人民政府", none, "", none, .publish, "发布", "禁火令"⟩
theorem rule_e735523eaed2_24 (e : Evidence) :
    review check_e735523eaed2_24 e = .missing ↔ gap check_e735523eaed2_24 e :=
  gap_iff check_e735523eaed2_24 e
example : tests check_e735523eaed2_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
