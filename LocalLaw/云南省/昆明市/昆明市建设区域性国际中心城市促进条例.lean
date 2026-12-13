import Std

/- 《昆明市建设区域性国际中心城市促进条例》
昆明市人民代表大会常务委员会 · 索引公布日 2018-06-04，施行日 2018-06-04
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市建设区域性国际中心城市促进条例»

/- 原文
第三条　本市区域性国际中心城市建设目标是：打造区域性国际综合枢纽，建设区域性国际经济贸易中心、科技创新中心、金融服务中心、人文交流中心，提升世界春城花都、历史文化名城、中国健康之城三大城市品牌，到本世纪中叶把昆明建设成立足西南、面向全国、辐射南亚东南亚的区域性国际中心城市。
-/

/- 区域性国际中心城市建设目标。条文分别列出综合枢纽、四类中心和三项城市品牌，以本世纪中叶为总体建设目标时点。 -/
inductive Goal where
  | integratedHub | trade | innovation | finance | culturalExchange
  | springCity | historicCity | healthyCity
  deriving DecidableEq

inductive GoalCategory where
  | hub | center | brand
  deriving DecidableEq

def goalCategory : Goal → GoalCategory
  | .integratedHub => .hub
  | .trade | .innovation | .finance | .culturalExchange => .center
  | .springCity | .historicCity | .healthyCity => .brand

def overallTargetPeriod : String := "本世纪中叶"

theorem financeAndHistoricBrandAreGoals :
    goalCategory .finance = .center ∧ goalCategory .historicCity = .brand :=
  ⟨rfl, rfl⟩

example : goalCategory .integratedHub = .hub := rfl
example : goalCategory .springCity ≠ .center := by decide

end LocalLaw.«云南省».«昆明市».«昆明市建设区域性国际中心城市促进条例»
