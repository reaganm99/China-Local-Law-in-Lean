import Std

/- 《遂宁市海绵城市建设管理条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市海绵城市建设管理条例»

/- 原文
第四条　海绵城市建设管理遵循生态优先、规划引领、政府引导、社会参与的原则。
-/

/- 海绵城市建设管理原则。建设管理遵循生态优先、规划引领、政府引导和社会参与原则 -/
def spongeCityPrinciplesRule (ecologicalPriority planningLeadership governmentGuidance publicParticipation : Bool) : Bool :=
  ecologicalPriority && planningLeadership && governmentGuidance && publicParticipation

theorem spongeCityPrinciples (ecologicalPriority planningLeadership governmentGuidance publicParticipation : Bool) : spongeCityPrinciplesRule ecologicalPriority planningLeadership governmentGuidance publicParticipation = true ↔ ecologicalPriority = true ∧ planningLeadership = true ∧ governmentGuidance = true ∧ publicParticipation = true := by
  cases ecologicalPriority <;> cases planningLeadership <;> cases governmentGuidance <;> cases publicParticipation <;> decide

example : spongeCityPrinciplesRule true true true true = true := by decide
example : spongeCityPrinciplesRule true true true false = false := by decide

/- 原文
第二十七条　禁止对市政道路、市政园林绿地、市政排水设施中的海绵城市设施实施下列危害行为：
（一）向海绵城市设施倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
（二）向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
（四）其他危害海绵城市设施的行为。
-/

/- 市政设施内海绵城市设施的保护。损毁、穿凿或擅自拆卸、移动、占压设施属于所列禁止行为 -/
inductive SpongeFacilityDamageKind where
  | damage
  | perforation
  | unauthorizedRemoval
  | unauthorizedMove
  | unauthorizedOccupation
  | routineInspection

def spongeFacilityDamageRule : SpongeFacilityDamageKind → Bool
  | .routineInspection => false
  | _ => true

theorem spongeFacilityDamage (kind : SpongeFacilityDamageKind) :
    spongeFacilityDamageRule kind = false ↔ kind = .routineInspection := by
  cases kind <;> simp [spongeFacilityDamageRule]

example : spongeFacilityDamageRule .unauthorizedMove = true := by decide
example : spongeFacilityDamageRule .routineInspection = false := by decide

/- 原文
第三十一条　建设项目的建设、勘察、设计、施工、监理、工程质量检测、施工图审查等单位违反本条例规定的行为，依照国家规定记入本市建筑市场信用监管系统。
-/

/- 建筑市场信用监管系统记载。建设项目相关单位违反本条例的行为依国家规定记入本市建筑市场信用监管系统 -/
def constructionCreditRecordRule (projectEntity violatedOrdinance recordedUnderNationalRules enteredInCitySystem : Bool) : Bool :=
  projectEntity && violatedOrdinance && recordedUnderNationalRules && enteredInCitySystem

theorem constructionCreditRecord (projectEntity violatedOrdinance recordedUnderNationalRules enteredInCitySystem : Bool) : constructionCreditRecordRule projectEntity violatedOrdinance recordedUnderNationalRules enteredInCitySystem = true ↔ projectEntity = true ∧ violatedOrdinance = true ∧ recordedUnderNationalRules = true ∧ enteredInCitySystem = true := by
  cases projectEntity <;> cases violatedOrdinance <;> cases recordedUnderNationalRules <;> cases enteredInCitySystem <;> decide

example : constructionCreditRecordRule true true true true = true := by decide
example : constructionCreditRecordRule true true true false = false := by decide

/- 原文
第三十四条　本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
（一）透水铺装、绿色屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
（二）湿塘、蓄水池、雨水罐等集蓄利用设施；
（三）调节塘、调节池等调节设施；
（四）植草沟、渗管、渗渠等转输设施；
（五）植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施。
-/

/- 海绵城市设施的定义。以自然或人工模拟自然生态系统控制城市雨水径流的，符合设施定义所取特征 -/
def spongeFacilityDefinitionRule (natural simulated controlsRunoff : Bool) : Bool :=
  (natural || simulated) && controlsRunoff

theorem spongeFacilityDefinition (natural simulated : Bool) : spongeFacilityDefinitionRule natural simulated false = false := by
  simp [spongeFacilityDefinitionRule]

example : spongeFacilityDefinitionRule false true true = true := by decide
example : spongeFacilityDefinitionRule true true false = false := by decide

end LocalLaw.«四川省».«遂宁市».«遂宁市海绵城市建设管理条例»
