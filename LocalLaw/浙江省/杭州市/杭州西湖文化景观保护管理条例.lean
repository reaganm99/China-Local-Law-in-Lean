import Std

/- 《杭州西湖文化景观保护管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2011-12-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州西湖文化景观保护管理条例»

/- 原文
第十一条　禁止违反《杭州西湖文化景观保护管理规划》，在西湖文化景观遗产区内进行任何破坏景观、污染环境或者危害公共安全的建设活动。
已有的建设项目、设施不符合《杭州西湖文化景观保护管理规划》的，应当依法限期拆除、外迁或者整改。
-/

/- 第一款遗产区建设禁令。遗产区内违反保护管理规划且破坏景观、污染环境或者危害公共安全的建设活动受禁 -/
def constructionProhibited (insideHeritageArea violatesPlan damagesLandscape
    pollutesEnvironment threatensPublicSafety : Bool) : Bool :=
  insideHeritageArea && violatesPlan &&
    (damagesLandscape || pollutesEnvironment || threatensPublicSafety)

theorem landscapeDamageSufficesWithPlanViolation (pollutesEnvironment threatensPublicSafety : Bool) :
    constructionProhibited true true true pollutesEnvironment threatensPublicSafety = true := by
  rfl

example : constructionProhibited true true false true false = true := by decide
example : constructionProhibited false true true true true = false := by decide
example : constructionProhibited true false true false false = false := by decide

/- 原文
第二十条　进入西湖文化景观遗产区内的单位和个人，应当自觉遵守有关规定，爱护西湖文化景观资源，维护公共秩序和环境卫生。
-/

/- 进入遗产区的单位和个人的行为义务。进入遗产区的单位和个人应自觉遵守有关规定、爱护景观资源并维护公共秩序和环境卫生 -/
def respectsHeritageVisitDuties (entered followsRules protectsResources
    maintainsOrder maintainsSanitation : Bool) : Bool :=
  !entered || (followsRules && protectsResources && maintainsOrder && maintainsSanitation)

theorem sanitationRequiredForEntrants (followsRules protectsResources maintainsOrder : Bool) :
    respectsHeritageVisitDuties true followsRules protectsResources maintainsOrder false = false := by
  simp [respectsHeritageVisitDuties]

example : respectsHeritageVisitDuties true true true true false = false := by decide
example : respectsHeritageVisitDuties true true true true true = true := by decide

end LocalLaw.«浙江省».«杭州市».«杭州西湖文化景观保护管理条例»
