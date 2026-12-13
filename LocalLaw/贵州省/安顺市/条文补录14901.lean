import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第二十三条（节选）　县级以上人民政府旅游主管部门应当会同市场监督管理、交通运输等有关部门，依托智慧文旅综合服务云平台，建立旅游市场经济运行监测体系和市场风险预警机制，及时发布预警信息，实现监管数据共享、风险可预警、工作协同联动，维护市场秩序，提升服务质量。
明示主体的整句履行义务
-/
def check_8aa33b648334_23 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "县级以上人民政府旅游主管部门", "", "会同市场监督管理、交通运输等有关部门，依托智慧文旅综合服务云平台，建立旅游市场经济运行监测体系和市场风险预警机制，及时发布预警信息，实现监管数据共享、风险可预警、工作协同联动，维护市场秩序，提升服务质量", .duty⟩
theorem rule_8aa33b648334_23 (e : Evidence) :
    review check_8aa33b648334_23 e = outcome check_8aa33b648334_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aa33b648334_23.context = .yes ∧ e.party check_8aa33b648334_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aa33b648334_23.action = .yes ∧ qualification check_8aa33b648334_23 e = .yes :=
  review_iff check_8aa33b648334_23 e
example : tests check_8aa33b648334_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
