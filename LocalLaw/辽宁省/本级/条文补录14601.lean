import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第五条（节选）　省、市、县人民政府应当以管资本为主加强企业国有资产监督管理，重点管好国有资本布局、规范资本运作、提高资本回报和维护资本安全，建立和完善企业国有资产基础管理、企业国有资产保值增值考核和责任追究等制度，改革国有资本授权经营体制，创新企业国有资产监督管理方式，履行企业国有资产保值增值责任。
适用语境与履行义务
-/
def check_67cfe99e8bb9_5 : Rule :=
  ⟨"省、市、县人民政府", "省、市、县人民政府", "", "以管资本为主加强企业国有资产监督管理，重点管好国有资本布局、规范资本运作、提高资本回报和维护资本安全，建立和完善企业国有资产基础管理、企业国有资产保值增值考核和责任追究等制度，改革国有资本授权经营体制，创新企业国有资产监督管理方式，履行企业国有资产保值增值责任", .duty⟩
theorem rule_67cfe99e8bb9_5 (e : Evidence) :
    review check_67cfe99e8bb9_5 e = outcome check_67cfe99e8bb9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_67cfe99e8bb9_5.context = .yes ∧ e.party check_67cfe99e8bb9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67cfe99e8bb9_5.action = .yes ∧ qualification check_67cfe99e8bb9_5 e = .yes :=
  review_iff check_67cfe99e8bb9_5 e
example : tests check_67cfe99e8bb9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
