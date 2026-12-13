import Std

/- 《嘉峪关市市容和环境卫生管理条例》
嘉峪关市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作实行统一领导、分级负责、条块结合、部门协同、公众参与和社会监督相结合的原则。
-/

/- 公众参与和社会监督。管理原则结合公众参与和社会监督。 -/
def publicPrinciplesMet (publicParticipation socialOversight : Bool) : Bool := publicParticipation && socialOversight
theorem publicPrinciplesMetBoundary (v : Bool) : publicPrinciplesMet v true = v := by cases v <;> rfl
example : publicPrinciplesMet true true = true := by decide
example : publicPrinciplesMet false true = false := by decide

/- 原文
第十九条　道路路面和人行步道应当保持平整，路牙及无障碍设施应当保持完好，立交桥、过街天桥、地下过街通道应当保持整洁，城市道路和桥梁上设置的隔离、防护、隔音、照明、排水等设施应当整洁有效。
-/

/- 路面和无障碍设施。路面和人行步道应平整，路牙和无障碍设施应完好。 -/
def surfaceAndAccessCompliant (surfacesEven curbsAndAccessIntact : Bool) : Bool := surfacesEven && curbsAndAccessIntact
theorem surfaceAndAccessCompliantBoundary (v : Bool) : surfaceAndAccessCompliant v true = v := by cases v <;> rfl
example : surfaceAndAccessCompliant true true = true := by decide
example : surfaceAndAccessCompliant false true = false := by decide

/- 原文
第二十二条　道路两侧和景观区域临街建（构）筑物的隔离设施，应当按照城市容貌标准的要求，选用通透、透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，并保持整洁、美观。
-/

/- 隔离设施。按城市容貌标准选用隔离设施并保持整洁美观。 -/
def dividerCompliant (selectionMeetsStandard cleanAndAttractive : Bool) : Bool := selectionMeetsStandard && cleanAndAttractive
theorem dividerCompliantBoundary (v : Bool) : dividerCompliant v true = v := by cases v <;> rfl
example : dividerCompliant true true = true := by decide
example : dividerCompliant false true = false := by decide

/- 原文
第三十九条　环境卫生设施应当由其使用者、管理者或者所有者负责维护、保养，使用者、管理者或者所有者应当保持设施的完好洁净，定期保养、维修、更新，保证正常使用。
-/

/- 环境卫生设施维护。设施应保持完好洁净并定期保养、维修、更新。 -/
def sanitationCareCompliant (intactAndClean periodicCareDone : Bool) : Bool := intactAndClean && periodicCareDone
theorem sanitationCareCompliantBoundary (v : Bool) : sanitationCareCompliant v true = v := by cases v <;> rfl
example : sanitationCareCompliant true true = true := by decide
example : sanitationCareCompliant false true = false := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市市容和环境卫生管理条例»
