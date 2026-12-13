import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第二十条（节选）　人民代表大会常务委员会作出的关于重大事项的决议、决定，应当及时向社会公布。
公示公开要求
-/
def check_d16c39584e59_20 : Rule := ⟨"人民代表大会常务委员会作出的关于重大事项的决议、决定，", some "及时", "向社会", none, .publish, "公布", ""⟩
theorem rule_d16c39584e59_20 (e : Evidence) :
    review check_d16c39584e59_20 e = .missing ↔ gap check_d16c39584e59_20 e :=
  gap_iff check_d16c39584e59_20 e
example : tests check_d16c39584e59_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
