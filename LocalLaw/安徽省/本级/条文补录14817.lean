import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第八条（节选）　全省水资源规划和跨市且流域面积在一千平方公里以上的重要江河、湖泊以及淠史杭、驷马山等大型灌区的流域、区域综合规划，由省人民政府水行政主管部门会同同级有关部门和有关市人民政府编制，报省人民政府批准，并报国务院水行政主管部门备案。
明列事项的承办核对
-/
def check_d947b7882b46_8 : Rule :=
  ⟨"全省水资源规划和跨市且流域面积在一千平方公里以上的重要江河、湖泊以及淠史杭、驷马山等大型灌区的流域、区域综合规划", .matter, "省人民政府水行政主管部门会同同级有关部门和有关市人民政府编制，报省人民政府批准，并报国务院水行政主管部门备案"⟩
theorem rule_d947b7882b46_8 (e : Evidence) :
    review check_d947b7882b46_8 e = .recorded ↔ e.scope check_d947b7882b46_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d947b7882b46_8 e = .yes ∧ e.office check_d947b7882b46_8.handling = .yes ∧
      e.action check_d947b7882b46_8.handling = .yes :=
  recorded_iff check_d947b7882b46_8 e
example : tests check_d947b7882b46_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
