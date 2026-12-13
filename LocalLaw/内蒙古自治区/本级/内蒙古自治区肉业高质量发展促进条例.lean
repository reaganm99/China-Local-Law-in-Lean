import Std

/- 《内蒙古自治区肉业高质量发展促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区肉业高质量发展促进条例»

/- 原文
第四十条　自治区实行储备肉制度。
自治区级储备肉实行常年储备、定期轮换和动态管理。
自治区人民政府商务、发展改革、财政等部门应当做好自治区级储备肉的监督管理等工作，积极应对重大自然灾害、公共卫生事件、动物疫情或者其他突发事件引发的市场异常波动以及必要的市场调控，保障肉类产品供给安全。
-/

/- 第二款的自治区级储备肉管理。自治区级储备肉须同时实行常年储备、定期轮换和动态管理 -/
def reserveManagementComplies (yearRound regularRotation dynamicManagement : Bool) : Bool :=
  yearRound && regularRotation && dynamicManagement

theorem reserveManagementRequiresRotation (yearRound regularRotation dynamicManagement : Bool)
    (complies : reserveManagementComplies yearRound regularRotation dynamicManagement = true) :
    regularRotation = true := by
  cases yearRound <;> cases regularRotation <;> cases dynamicManagement <;>
    simp_all [reserveManagementComplies]

example : reserveManagementComplies true true true = true := by decide
example : reserveManagementComplies true false true = false := by decide

/- 原文
第四十三条　违反本条例规定的行为，《中华人民共和国畜牧法》《中华人民共和国动物防疫法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 国家法律、法规具体处罚规定的适用。违反本条例且国家有关法律、法规已有具体处罚规定时适用该规定 -/
def nationalPenaltyApplies (violatesOrdinance hasSpecificNationalPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificNationalPenalty

theorem nationalPenaltyApplies_iff (violatesOrdinance hasSpecificNationalPenalty : Bool) :
    nationalPenaltyApplies violatesOrdinance hasSpecificNationalPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificNationalPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificNationalPenalty <;> decide

example : nationalPenaltyApplies true true = true := by decide
example : nationalPenaltyApplies true false = false := by decide
example : nationalPenaltyApplies false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区肉业高质量发展促进条例»
