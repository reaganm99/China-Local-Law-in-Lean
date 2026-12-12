import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第九条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_d287388a737c_9 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d287388a737c_9 (e : Evidence) :
    review check_d287388a737c_9 e = .missing ↔ gap check_d287388a737c_9 e :=
  gap_iff check_d287388a737c_9 e
example : tests check_d287388a737c_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十九条（节选）　县（市）、区人民政府应当将高标准农田建设规划、项目建设主要内容及其执行情况等依法向社会公开，
公示公开要求
-/
def check_04415d1bb956_29 : Rule := ⟨"县（市）、区人民政府", none, "将高标准农田建设规划、项目建设主要内容及其执行情况等依法", some "向社会", .publish, "公开", ""⟩
theorem rule_04415d1bb956_29 (e : Evidence) :
    review check_04415d1bb956_29 e = .missing ↔ gap check_04415d1bb956_29 e :=
  gap_iff check_04415d1bb956_29 e
example : tests check_04415d1bb956_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
