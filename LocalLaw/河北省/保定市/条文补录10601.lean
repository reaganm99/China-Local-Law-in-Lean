import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十四条（节选）　重点管理区的具体范围，由市、县级人民政府划定，按照城市规划和发展适时进行调整，并向社会公布。
明列事项的承办核对
-/
def check_6bfb76cfe082_24 : Rule :=
  ⟨"重点管理区的具体范围", .matter, "市、县级人民政府划定，按照城市规划和发展适时进行调整，并向社会公布"⟩
theorem rule_6bfb76cfe082_24 (e : Evidence) :
    review check_6bfb76cfe082_24 e = .recorded ↔ e.scope check_6bfb76cfe082_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6bfb76cfe082_24 e = .yes ∧ e.office check_6bfb76cfe082_24.handling = .yes ∧
      e.action check_6bfb76cfe082_24.handling = .yes :=
  recorded_iff check_6bfb76cfe082_24 e
example : tests check_6bfb76cfe082_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十三条（节选）　因修建水库、整治河道所增加的可利用土地，属于国家所有，由市、县级人民政府优先用于移民安置、河道管理与整治。
明列事项的承办核对
-/
def check_75e68386fdae_13 : Rule :=
  ⟨"因修建水库、整治河道所增加的可利用土地，属于国家所有", .matter, "市、县级人民政府优先用于移民安置、河道管理与整治"⟩
theorem rule_75e68386fdae_13 (e : Evidence) :
    review check_75e68386fdae_13 e = .recorded ↔ e.scope check_75e68386fdae_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_75e68386fdae_13 e = .yes ∧ e.office check_75e68386fdae_13.handling = .yes ∧
      e.action check_75e68386fdae_13.handling = .yes :=
  recorded_iff check_75e68386fdae_13 e
example : tests check_75e68386fdae_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十四条（节选）　对落实生态文明建设和生态环境保护责任制不到位、污染防治任务完成严重滞后、区域生态环境问题突出的人民政府、有关部门、企业事业单位等，由上级人民政府生态环境主管部门会同有关部门约谈其主要负责人，约谈情况向社会公开。
明列事项的承办核对
-/
def check_78435a9a53f3_14 : Rule :=
  ⟨"对落实生态文明建设和生态环境保护责任制不到位、污染防治任务完成严重滞后、区域生态环境问题突出的人民政府、有关部门、企业事业单位等", .matter, "上级人民政府生态环境主管部门会同有关部门约谈其主要负责人，约谈情况向社会公开"⟩
theorem rule_78435a9a53f3_14 (e : Evidence) :
    review check_78435a9a53f3_14 e = .recorded ↔ e.scope check_78435a9a53f3_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_78435a9a53f3_14 e = .yes ∧ e.office check_78435a9a53f3_14.handling = .yes ∧
      e.action check_78435a9a53f3_14.handling = .yes :=
  recorded_iff check_78435a9a53f3_14 e
example : tests check_78435a9a53f3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
