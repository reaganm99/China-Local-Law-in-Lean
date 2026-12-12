import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十八条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_ff67299ea24b_18 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_ff67299ea24b_18 (e : Evidence) :
    review check_ff67299ea24b_18 e = .missing ↔ gap check_ff67299ea24b_18 e :=
  gap_iff check_ff67299ea24b_18 e
example : tests check_ff67299ea24b_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十四条（节选）　公布法规公告，应当载明该法规的制定机关、通过和施行日期；
登记备案要求
-/
def check_ff67299ea24b_64 : Rule := ⟨"公布法规公告，", none, "", none, .register, "载明", "该法规的制定机关、通过和施行日期"⟩
theorem rule_ff67299ea24b_64 (e : Evidence) :
    review check_ff67299ea24b_64 e = .missing ↔ gap check_ff67299ea24b_64 e :=
  gap_iff check_ff67299ea24b_64 e
example : tests check_ff67299ea24b_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第六条（节选）　考核结果应当向社会公布。
公示公开要求
-/
def check_7d1c0d672e3e_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_7d1c0d672e3e_6 (e : Evidence) :
    review check_7d1c0d672e3e_6 e = .missing ↔ gap check_7d1c0d672e3e_6 e :=
  gap_iff check_7d1c0d672e3e_6 e
example : tests check_7d1c0d672e3e_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
