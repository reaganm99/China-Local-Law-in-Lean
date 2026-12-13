import Std

/- 《濮阳市卫河保护条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市卫河保护条例»

/- 原文
第一条　为了加强卫河流域生态环境保护，合理利用水资源，防御、减轻洪涝灾害，保护传承大运河文化，推动高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的生态环境保护和水资源利用。条例以保护卫河流域生态环境和合理利用水资源为目的之一部分。 -/
def ecologicalWaterPurposes (protectsWatershed usesWaterReasonably : Bool) : Bool :=
  protectsWatershed && usesWaterReasonably

theorem ecologicalWaterPurposesRequiresBoth (protectsWatershed usesWaterReasonably : Bool) :
    ecologicalWaterPurposes protectsWatershed usesWaterReasonably = true ↔ protectsWatershed = true ∧ usesWaterReasonably = true := by
  cases protectsWatershed <;> cases usesWaterReasonably <;> decide

example : ecologicalWaterPurposes true true = true := by decide
example : ecologicalWaterPurposes true false = false := by decide

/- 原文
第十九条　市、卫河流域县人民政府、卫河河务部门应当制定本行政区域的突发生态环境事件应急预案并按照规定备案。
可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急预案，并定期进行演练。
生产、经营、储存、运输危险化学品的企业事业单位，应当采取必要措施，防止在处理安全生产事故过程中产生的可能严重污染水体的消防废物直接排入卫河干流及其支流。
-/

/- 首款所列机关的预案程序。市、卫河流域县人民政府、卫河河务部门应制定本行政区域突发生态环境事件应急预案并依规备案。 -/
def agencyPlanProcedure (localPlanFormulated filedAsRequired : Bool) : Bool :=
  localPlanFormulated && filedAsRequired

theorem agencyPlanProcedureRequiresBoth (localPlanFormulated filedAsRequired : Bool) :
    agencyPlanProcedure localPlanFormulated filedAsRequired = true ↔ localPlanFormulated = true ∧ filedAsRequired = true := by
  cases localPlanFormulated <;> cases filedAsRequired <;> decide

example : agencyPlanProcedure true true = true := by decide
example : agencyPlanProcedure true false = false := by decide

/- 原文
第三十三条　市人民政府应当与焦作市、新乡市、鹤壁市、安阳市人民政府在省人民政府领导下，会同海河水利委员会及其所属管理机构共同建立卫河流域汛情险情通报机制，加强汛期监测预报预警、跨区域预报预警信息共享，实现上下游之间、海河水利委员会及其所属管理机构与地方人民政府之间及时互相通报汛情险情信息。
-/

/- 跨区域协作中的通报机制和预警共享。市政府依本条指定协作安排共同建立汛情险情通报机制，并加强跨区域预报预警信息共享。 -/
def floodNotificationCoordination (mechanismJointlyEstablished crossRegionWarningSharingStrengthened : Bool) : Bool :=
  mechanismJointlyEstablished && crossRegionWarningSharingStrengthened

theorem floodNotificationCoordinationRequiresBoth (mechanismJointlyEstablished crossRegionWarningSharingStrengthened : Bool) :
    floodNotificationCoordination mechanismJointlyEstablished crossRegionWarningSharingStrengthened = true ↔ mechanismJointlyEstablished = true ∧ crossRegionWarningSharingStrengthened = true := by
  cases mechanismJointlyEstablished <;> cases crossRegionWarningSharingStrengthened <;> decide

example : floodNotificationCoordination true true = true := by decide
example : floodNotificationCoordination true false = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市卫河保护条例»
