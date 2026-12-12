import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十二条（节选）　农村公路建设项目年度计划、补助政策、招标投标、施工管理、质量监管、资金使用、工程验收等信息应当向社会公开，
公示公开要求
-/
def check_3fee6be7c462_12 : Rule := ⟨"农村公路建设项目年度计划、补助政策、招标投标、施工管理、质量监管、资金使用、工程验收等信息", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3fee6be7c462_12 (e : Evidence) :
    review check_3fee6be7c462_12 e = .missing ↔ gap check_3fee6be7c462_12 e :=
  gap_iff check_3fee6be7c462_12 e
example : tests check_3fee6be7c462_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
