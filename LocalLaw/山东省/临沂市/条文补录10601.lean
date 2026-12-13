import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十九条（节选）　新建城镇居住区社区养老服务设施规划、建设、移交、管理的具体办法，由市人民政府民政部门会同自然资源和规划、住房城乡建设、行政审批服务等部门制定。
明列事项的承办核对
-/
def check_dfa819ccc36d_19 : Rule :=
  ⟨"新建城镇居住区社区养老服务设施规划、建设、移交、管理的具体办法", .matter, "市人民政府民政部门会同自然资源和规划、住房城乡建设、行政审批服务等部门制定"⟩
theorem rule_dfa819ccc36d_19 (e : Evidence) :
    review check_dfa819ccc36d_19 e = .recorded ↔ e.scope check_dfa819ccc36d_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dfa819ccc36d_19 e = .yes ∧ e.office check_dfa819ccc36d_19.handling = .yes ∧
      e.action check_dfa819ccc36d_19.handling = .yes :=
  recorded_iff check_dfa819ccc36d_19 e
example : tests check_dfa819ccc36d_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
