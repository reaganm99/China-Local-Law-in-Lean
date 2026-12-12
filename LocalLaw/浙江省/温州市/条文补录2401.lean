import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第七条（节选）　授予荣誉市民称号的决定应当向社会公告。
公示公开要求
-/
def check_3539a86ca16b_7 : Rule := ⟨"授予荣誉市民称号的决定", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_3539a86ca16b_7 (e : Evidence) :
    review check_3539a86ca16b_7 e = .missing ↔ gap check_3539a86ca16b_7 e :=
  gap_iff check_3539a86ca16b_7 e
example : tests check_3539a86ca16b_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
