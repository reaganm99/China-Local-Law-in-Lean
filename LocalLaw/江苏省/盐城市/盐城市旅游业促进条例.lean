import Std

/- 《盐城市旅游业促进条例》
盐城市人民代表大会常务委员会 · 索引公布日 2019-01-19，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市旅游业促进条例»

/- 原文
第二十五条　市、县（市、区）人民政府应当在财政预算中安排专项资金，重点用于旅游规划编制、旅游基础设施建设、旅游公共服务体系建设、旅游形象推广、旅游品牌创建奖补、旅游人才引进和培养、旅游特色纪念品开发。
-/

/- 旅游专项资金的重点用途。市、县（市、区）人民政府应在财政预算中安排旅游专项资金，本条列举七类重点用途。 -/
inductive Article25Use where
  | planning | infrastructure | publicServices | promotion | brandAwards | talent | souvenirs | other

def article25ListedPriority : Article25Use → Bool
  | .planning | .infrastructure | .publicServices | .promotion | .brandAwards | .talent | .souvenirs => true
  | .other => false

theorem article25PlanningAndSouvenirsArePriorities :
    article25ListedPriority .planning = true ∧ article25ListedPriority .souvenirs = true := by
  exact ⟨rfl, rfl⟩

example : article25ListedPriority .talent = true := by decide
example : article25ListedPriority .other = false := by decide

/- 原文
第二十九条　市、县（市、区）人民政府及其有关部门应当鼓励和支持农村集体经济组织依法使用建设用地自办或者以土地使用权入股、联营等方式参与旅游经营活动。鼓励和扶持城乡居民利用住宅等依法从事民宿、农家乐等旅游经营。
-/

/- 农村集体经济组织参与旅游经营。市、县（市、区）人民政府及其有关部门应鼓励和支持农村集体经济组织依法使用建设用地，以自办、土地使用权入股、联营等方式参与旅游经营。模型覆盖所列三种方式。 -/
def article29CollectiveSupport (collective lawfulConstructionLand selfRun shares jointOperation : Bool) : Bool :=
  collective && lawfulConstructionLand && (selfRun || shares || jointOperation)

theorem article29AnyListedOperationMethod (selfRun shares jointOperation : Bool) :
    article29CollectiveSupport true true selfRun shares jointOperation =
      (selfRun || shares || jointOperation) := by
  rfl

example : article29CollectiveSupport true true false true false = true := by decide
example : article29CollectiveSupport true false true false false = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市旅游业促进条例»
