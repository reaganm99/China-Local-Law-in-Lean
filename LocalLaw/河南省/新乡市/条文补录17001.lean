import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第二十三条（节选）　自然资源和规划、住房城乡建设、公安、民政、国防动员等政务服务部门应当加强协作，通过信息共享、优化流程、并联审批、限时办结等方式，规范新建商品房项目开发建设全流程服务和监管，实现新建商品房项目交房即交不动产权证书。
同一主体整组行为的履行义务
-/
def check_2ddb49be5c22_23 : Rule :=
  ⟨"本条适用范围与共同条件", "自然资源和规划、住房城乡建设、公安、民政、国防动员等政务服务部门", "", "加强协作，通过信息共享、优化流程、并联审批、限时办结等方式，规范新建商品房项目开发建设全流程服务和监管，实现新建商品房项目交房即交不动产权证书", .duty⟩
theorem rule_2ddb49be5c22_23 (e : Evidence) :
    review check_2ddb49be5c22_23 e = outcome check_2ddb49be5c22_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb49be5c22_23.context = .yes ∧ e.party check_2ddb49be5c22_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb49be5c22_23.action = .yes ∧ qualification check_2ddb49be5c22_23 e = .yes :=
  review_iff check_2ddb49be5c22_23 e
example : tests check_2ddb49be5c22_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
