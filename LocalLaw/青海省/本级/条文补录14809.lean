import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十九条（节选）　运管机构对超员、超载车辆应当在违章驾驶人员的从业资格证违章记录栏内记载，
登记备案要求
-/
def check_2b44766a6920_59 : Rule := ⟨"运管机构对超员、超载车辆", none, "在违章驾驶人员的从业资格证违章记录栏内", none, .register, "记载", ""⟩
theorem rule_2b44766a6920_59 (e : Evidence) :
    review check_2b44766a6920_59 e = .missing ↔ gap check_2b44766a6920_59 e :=
  gap_iff check_2b44766a6920_59 e
example : tests check_2b44766a6920_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
