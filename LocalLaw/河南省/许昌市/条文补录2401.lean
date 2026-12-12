import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_27ec65d568d8_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_27ec65d568d8_6 (e : Evidence) :
    review check_27ec65d568d8_6 e = .missing ↔ gap check_27ec65d568d8_6 e :=
  gap_iff check_27ec65d568d8_6 e
example : tests check_27ec65d568d8_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第七条（节选）　城市绿化行政主管部门应当公布投诉、举报电话。
公示公开要求
-/
def check_a4212af67cb9_7 : Rule := ⟨"城市绿化行政主管部门", none, "", none, .publish, "公布", "投诉、举报电话"⟩
theorem rule_a4212af67cb9_7 (e : Evidence) :
    review check_a4212af67cb9_7 e = .missing ↔ gap check_a4212af67cb9_7 e :=
  gap_iff check_a4212af67cb9_7 e
example : tests check_a4212af67cb9_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
