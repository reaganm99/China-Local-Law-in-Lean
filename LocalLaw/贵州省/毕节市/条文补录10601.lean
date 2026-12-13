import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十五条（节选）　建筑物商业用房与住宅用房面积比的确定和调整，由县级以上人民政府管理城乡规划工作的部门根据城乡发展的阶段性需求提出意见，报本级人民政府审批。
明列事项的承办核对
-/
def check_2022ca70e534_25 : Rule :=
  ⟨"建筑物商业用房与住宅用房面积比的确定和调整", .matter, "县级以上人民政府管理城乡规划工作的部门根据城乡发展的阶段性需求提出意见，报本级人民政府审批"⟩
theorem rule_2022ca70e534_25 (e : Evidence) :
    review check_2022ca70e534_25 e = .recorded ↔ e.scope check_2022ca70e534_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2022ca70e534_25 e = .yes ∧ e.office check_2022ca70e534_25.handling = .yes ∧
      e.action check_2022ca70e534_25.handling = .yes :=
  recorded_iff check_2022ca70e534_25 e
example : tests check_2022ca70e534_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
