import Std

/- 《江苏省职业病防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-01-12，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
-/

namespace LocalLaw.«江苏省».«本级».«江苏省职业病防治条例»

/- 原文
第九条　地方各级总工会依法对职业病防治工作进行民主监督，维护劳动者的合法权益。
基层工会依法组织劳动者参与本单位职业病防治工作的民主管理和民主监督。未组建工会的用人单位，由劳动者代表参与本单位职业病防治工作的民主管理和民主监督。
用人单位制定或者修改有关职业病防治的规章制度、作出有关职业病防治的决定，应当听取工会组织、劳动者的意见。
-/

/- 用人单位内部民主管理和意见征询。已组建工会时，基层工会组织劳动者参与。未组建时，由劳动者代表参与。制定、修改相关制度或作出相关决定时须听取意见。 -/
def representativeParticipation (unionFormed : Bool) : Bool :=
  !unionFormed

def consultationRequired (adoptsRule amendsRule makesDecision : Bool) : Bool :=
  adoptsRule || amendsRule || makesDecision

theorem representativesAndConsultationOnDecision :
    representativeParticipation false = true ∧
      consultationRequired false false true = true := by decide

example : representativeParticipation true = false := by decide
example : consultationRequired false false false = false := by decide
example : consultationRequired false true false = true := by decide

/- 原文
第十一条　对在职业病防治工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
-/

/- 表彰奖励。做出显著成绩的单位或个人按国家和省有关规定获得表彰奖励。 -/
def recognitionConditions (organization individual significantAchievement followsRules : Bool) : Bool :=
  (organization || individual) && significantAchievement && followsRules

theorem qualifyingOrganizationRecognized :
    recognitionConditions true false true true = true := by decide

example : recognitionConditions false true true true = true := by decide
example : recognitionConditions true false false true = false := by decide
example : recognitionConditions false true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省职业病防治条例»
