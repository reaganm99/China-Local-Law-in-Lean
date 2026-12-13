import Std

/- 《吕梁市横泉水库饮用水水源保护条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2019-12-02，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市横泉水库饮用水水源保护条例»

/- 原文
第八条　任何单位和个人都有保护水源的义务，有权对损害水源水环境的行为进行阻止、举报。生态环境、水行政等管理部门根据各自职责受理举报并及时处理，对举报者的信息予以保密。
市、县人民政府对在水源水环境保护工作中做出显著成绩的单位和个人，应当给予表彰奖励。
-/

/- 水源水环境保护举报。在本部门职责范围内受理损害水源水环境的举报时，部门须及时处理并保密。 -/
def reportDuties (waterDamageReport inRemit : Bool) : Bool × Bool :=
  let triggered := waterDamageReport && inRemit
  (triggered, triggered)

theorem inRemitReportRequiresTimelyHandlingAndConfidentiality :
    reportDuties true true = (true, true) := rfl

example : reportDuties true false = (false, false) := rfl
example : reportDuties false true = (false, false) := rfl

/- 原文
第二十五条　市、县人民政府应当组织制定水源污染事故应急处置方案,发生或者可能发生造成饮用水水源污染的突发性事故时,应当依法启动相应的应急方案,做好应急供水准备。
保护区、准保护区内可能发生水污染事故的企业事业单位、供水单位应当制定水污染事故应急方案，落实预警、预防机制和保障措施，提高水污染事故防范和处置能力。
法律责任
-/

/- 水源污染事故应急方案适用条件。市、县人民政府在突发性事故已经或可能造成饮用水水源污染时，依法启动相应方案并做好应急供水准备。 -/
def governmentResponseDuties (suddenAccident actualPollution possiblePollution : Bool) :
    Bool × Bool :=
  let triggered := suddenAccident && (actualPollution || possiblePollution)
  (triggered, triggered)

theorem eitherPollutionConditionTriggersResponseDuties (actual possible : Bool)
    (h : actual || possible = true) :
    governmentResponseDuties true actual possible = (true, true) := by
  cases actual <;> cases possible <;> simp_all [governmentResponseDuties]

example : governmentResponseDuties true false true = (true, true) := rfl
example : governmentResponseDuties true false false = (false, false) := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市横泉水库饮用水水源保护条例»
