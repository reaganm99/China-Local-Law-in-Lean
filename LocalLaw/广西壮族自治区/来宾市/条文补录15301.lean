import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第二十四条（节选）　场内经营者应当在农贸市场开办者指定的存放区、宰杀区、售卖区进行存放、宰杀、加工和销售活禽。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_114f15131365_24 : Rule :=
  ⟨"场内经营者", "场内经营者", "", "在农贸市场开办者指定的存放区、宰杀区、售卖区进行存放、宰杀、加工和销售活禽", .duty⟩
theorem rule_114f15131365_24 (e : Evidence) :
    review check_114f15131365_24 e = outcome check_114f15131365_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_114f15131365_24.context = .yes ∧ e.party check_114f15131365_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_114f15131365_24.action = .yes ∧ qualification check_114f15131365_24 e = .yes :=
  review_iff check_114f15131365_24 e
example : tests check_114f15131365_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十七条（节选）　高层建筑的业主、使用人对高层建筑进行改建、扩建、装修时，依照国家工程建设消防技术标准需要进行消防设计的建设工程，应当严格依照建设工程消防设计审查验收制度办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_414f7201db68_17 : Rule :=
  ⟨"高层建筑的业主、使用人对高层建筑进行改建、扩建、装修时，依照国家工程建设消防技术标准需要进行消防设计的建设工程，", "本分句依上下文确定的适用主体", "", "严格依照建设工程消防设计审查验收制度办理", .duty⟩
theorem rule_414f7201db68_17 (e : Evidence) :
    review check_414f7201db68_17 e = outcome check_414f7201db68_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_414f7201db68_17.context = .yes ∧ e.party check_414f7201db68_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414f7201db68_17.action = .yes ∧ qualification check_414f7201db68_17 e = .yes :=
  review_iff check_414f7201db68_17 e
example : tests check_414f7201db68_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
