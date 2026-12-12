import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第七条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_6706978b09b5_7 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_6706978b09b5_7 (e : Evidence) :
    review check_6706978b09b5_7 e = .missing ↔ gap check_6706978b09b5_7 e :=
  gap_iff check_6706978b09b5_7 e
example : tests check_6706978b09b5_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十条（节选）　红色资源名录应当载明资源名称、类型、保护利用级别、文化内涵、历史价值、产权归属、保护责任人等内容。
登记备案要求
-/
def check_481235dcac19_10 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "资源名称、类型、保护利用级别、文化内涵、历史价值、产权归属、保护责任人等内容"⟩
theorem rule_481235dcac19_10 (e : Evidence) :
    review check_481235dcac19_10 e = .missing ↔ gap check_481235dcac19_10 e :=
  gap_iff check_481235dcac19_10 e
example : tests check_481235dcac19_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
