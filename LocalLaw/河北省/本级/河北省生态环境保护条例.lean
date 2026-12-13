import Std

/- 《河北省生态环境保护条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
-/

namespace LocalLaw.«河北省».«本级».«河北省生态环境保护条例»

/- 原文
第六十五条　本省与北京市、天津市及周边地区建立环境应急联动机制，及时通报重污染天气、环境污染事故等预警和应急响应的有关信息，并可以根据需要，商请有关省市采取相应的应对措施。
-/

/- 跨地区环境应急协作。区域联动机制中应及时通报有关信息，商请有关省市应对以需要为条件。 -/
def noticeSatisfied (hasRelevantInformation timelyNotice : Bool) : Bool :=
  !hasRelevantInformation || timelyNotice

def mayRequestResponse (needResponse : Bool) : Bool := needResponse

theorem noNeedDoesNotExcuseNotice :
    noticeSatisfied true false = false ∧ mayRequestResponse false = false := by decide

example : noticeSatisfied true true = true := by decide
example : noticeSatisfied true false = false := by decide
example : mayRequestResponse true = true := by decide

/- 原文
第七十九条　违反本条例规定，造成环境污染或者生态破坏的，应当依法承担生态环境损害赔偿责任，并负担清除污染、修复生态环境、修复期间服务功能的损失、生态环境功能永久性损害造成的损失以及生态环境损害赔偿调查、鉴定评估等费用。
因环境污染、生态破坏受到损害的单位和个人，有权依法要求污染者承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事侵权责任。
-/

/- 生态环境损害赔偿与私人救济。违反条例造成环境污染或生态破坏的，依法承担生态环境损害赔偿。因污染或破坏受到损害的单位和个人依法有权向污染者主张民事侵权责任。 -/
def compensationTriggered (violation pollution ecologicalDamage : Bool) : Bool :=
  violation && (pollution || ecologicalDamage)

def civilClaimAvailable (unitOrIndividual harmedByPollution harmedByEcologicalDamage : Bool) : Bool :=
  unitOrIndividual && (harmedByPollution || harmedByEcologicalDamage)

theorem ecologicalDamageAloneSuffices : compensationTriggered true false true = true := by decide

example : compensationTriggered true true false = true := by decide
example : compensationTriggered false true true = false := by decide
example : civilClaimAvailable true false true = true := by decide
example : civilClaimAvailable true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省生态环境保护条例»
