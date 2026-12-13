import Std

/- 《保定市历史文化名城保护条例》
保定市人民代表大会常务委员会 · 索引公布日 2023-09-25，施行日 2023-12-08
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
-/

namespace LocalLaw.«河北省».«保定市».«保定市历史文化名城保护条例»

/- 原文
第四十九条　鼓励单位和个人在保护对象保护范围内，以下列方式利用历史文化资源：
（一）设立特色博物馆、陈列馆、纪念馆等；
（二）开展民间艺术表演活动、拍摄影视作品等；
（三）设置非物质文化遗产代表性传承人工作室、传习所等，研究和传承非物质文化遗产；
（四）开放符合条件的历史建筑作为公共场所；
（五）制作、展示、推广传统手工艺品；
（六）建立教育体验基地；
（七）其他公益性保护利用活动。
-/

/- 保护范围内的历史建筑开放。鼓励单位和个人将符合条件的历史建筑开放作为公共场所 -/
def encouragesPublicOpening (withinProtectedScope eligibleHistoricBuilding : Bool) : Bool :=
  withinProtectedScope && eligibleHistoricBuilding

theorem publicOpeningRequiresScopeAndEligibility (scope eligible : Bool) :
    encouragesPublicOpening scope eligible = true ↔ scope = true ∧ eligible = true := by
  cases scope <;> cases eligible <;> decide

example : encouragesPublicOpening true true = true := rfl
example : encouragesPublicOpening true false = false := rfl

/- 原文
第五十七条　违反本条例规定，在历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区和历史建筑保护范围内擅自进行新建、改建、扩建活动的，由负责行使城乡规划处罚权的部门、乡（镇）人民政府责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，并处建设工程造价百分之十以下的罚款。
-/

/- 能消除规划影响的罚款。擅自建设尚可采取改正措施消除规划影响时，罚款为工程造价百分之五至百分之十 -/
def correctableFine (constructionCost fine : Nat) : Prop :=
  5 * constructionCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * constructionCost

theorem correctableFineIncludesBothEndpoints (costUnit : Nat) :
    correctableFine (100 * costUnit) (5 * costUnit) ∧
      correctableFine (100 * costUnit) (10 * costUnit) := by
  unfold correctableFine
  omega

example : correctableFine 1000 80 := by unfold correctableFine; decide
example : ¬ correctableFine 1000 101 := by unfold correctableFine; decide

end LocalLaw.«河北省».«保定市».«保定市历史文化名城保护条例»
