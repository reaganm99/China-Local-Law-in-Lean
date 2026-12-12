import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十六条（节选）　市、县（区）承担精神文明建设工作的部门应当对获得文明单位、道德模范、优秀志愿者、身边好人等荣誉称号的单位和个人予以公布，
公示公开要求
-/
def check_0b7f46101442_16 : Rule := ⟨"市、县（区）承担精神文明建设工作的部门", none, "对获得文明单位、道德模范、优秀志愿者、身边好人等荣誉称号的单位和个人", some "予以", .publish, "公布", ""⟩
theorem rule_0b7f46101442_16 (e : Evidence) :
    review check_0b7f46101442_16 e = .missing ↔ gap check_0b7f46101442_16 e :=
  gap_iff check_0b7f46101442_16 e
example : tests check_0b7f46101442_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
