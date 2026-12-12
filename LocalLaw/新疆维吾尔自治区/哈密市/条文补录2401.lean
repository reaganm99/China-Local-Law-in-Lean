import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第九条（节选）　市、区（县）人民政府有关部门应当公布不文明行为投诉、举报电话，
公示公开要求
-/
def check_6dfdd79723ff_9 : Rule := ⟨"市、区（县）人民政府有关部门", none, "", none, .publish, "公布", "不文明行为投诉、举报电话"⟩
theorem rule_6dfdd79723ff_9 (e : Evidence) :
    review check_6dfdd79723ff_9 e = .missing ↔ gap check_6dfdd79723ff_9 e :=
  gap_iff check_6dfdd79723ff_9 e
example : tests check_6dfdd79723ff_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
