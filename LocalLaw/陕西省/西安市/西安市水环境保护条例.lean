import Std

/- 《西安市水环境保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-07-05，施行日 2024-07-05
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
-/

namespace LocalLaw.«陕西省».«西安市».«西安市水环境保护条例»

/- 原文
第三十九条　学校、科研院所、企业等单位的实验室、检验室、化验室和医疗机构产生的含有毒有害污染物的废水、含病原体的污水应当按照有关危险废物的规定单独收集，进行安全处置，禁止直接排入城镇排水管网。
-/

/- 特定废水的直接排入管网禁令。列明单位实验场所和医疗机构产生条示废水，应按危废有关规定收处，禁止直接入城镇管网 -/
def regulatedLaboratoryWastewaterDischargeBan (listedLaboratoryOrMedicalUnit coveredWastewater directDischargeToUrbanDrainageNetwork : Bool) : Bool :=
  listedLaboratoryOrMedicalUnit && coveredWastewater && directDischargeToUrbanDrainageNetwork

theorem regulatedLaboratoryWastewaterDischargeBanBoundary :
    regulatedLaboratoryWastewaterDischargeBan true true true = true ∧ regulatedLaboratoryWastewaterDischargeBan true true false = false := by decide

example : regulatedLaboratoryWastewaterDischargeBan true true true = true := by decide
example : regulatedLaboratoryWastewaterDischargeBan true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市水环境保护条例»
