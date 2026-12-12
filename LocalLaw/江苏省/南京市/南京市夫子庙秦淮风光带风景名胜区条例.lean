import Std

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-12-11，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
-/

namespace LocalLaw.«江苏省».«南京市».«南京市夫子庙秦淮风光带风景名胜区条例»

/- 原文
第二十三条　风景名胜区内用于游览观光经营服务的车辆、船舶，应当根据风景名胜区总体规划实行总量控制，车辆、船舶应当具有风景名胜区特色，使用清洁能源，并保持运行安全和整洁美观。
-/

/- 风景名胜区游览观光经营车辆和船舶。按总体规划实行总量控制，并满足景区特色、清洁能源、运行安全和整洁美观要求 -/
def article23Compliant (withinPlanQuota localCharacter cleanEnergy safeOperation tidyAppearance : Bool) : Bool :=
  withinPlanQuota && localCharacter && cleanEnergy && safeOperation && tidyAppearance

theorem article23_uncleanEnergyFails (quota character safe tidy : Bool) :
    article23Compliant quota character false safe tidy = false := by
  cases quota <;> cases character <;> rfl

example : article23Compliant true true true true true = true := by decide
example : article23Compliant false true true true true = false := by decide

/- 原文
第二十五条　利用风景名胜区自然资源、历史文化资源、公共资源开展水上游览、景区接驳、主题演出、智慧零售等交通和服务项目的，由风景名胜区管理机构依照相关法律、法规和规划，采用招标等公平竞争方式确定经营者。风景名胜区管理机构应当与经营者签订合同，依法确定各自权利义务。
-/

/- 使用景区资源开展的交通和服务项目。景区管理机构依法依规划通过公平竞争确定经营者，并签合同依法确定双方权利义务 -/
def article25Compliant (followsLawAndPlan fairSelection signedContract lawfulRightsAndDuties : Bool) : Bool :=
  followsLawAndPlan && fairSelection && signedContract && lawfulRightsAndDuties

theorem article25_contractRequired (law planTerms : Bool) :
    article25Compliant law true false planTerms = false := by
  cases law <;> rfl

example : article25Compliant true true true true = true := by decide
example : article25Compliant true false true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市夫子庙秦淮风光带风景名胜区条例»
