import Std

/- 《松原市海绵城市建设管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
-/

namespace LocalLaw.«吉林省».«松原市».«松原市海绵城市建设管理条例»

/- 原文
第二十四条　禁止对市政道路、市政园林绿地、市政排水设施中的海绵城市设施实施下列危害行为：
（一）向海绵城市设施倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
（二）向海绵城市设施排放、倾倒危险废物；
（三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
（四）其他危害海绵城市设施的行为。
-/

/- 三类市政设施中的海绵城市设施。在市政道路、市政园林绿地和市政排水设施中，禁止损毁、穿凿海绵城市设施，禁止擅自拆卸、移动或占压。 -/
inductive SpongeLocation where
  | municipalRoad | municipalGreenSpace | municipalDrainage | other

inductive SpongeFacilityAction where
  | damage | pierce | dismantle | move | occupy

def spongeFacilityActionProhibited
    (location : SpongeLocation) (action : SpongeFacilityAction) (unauthorized : Bool) : Bool :=
  match location with
  | .other => false
  | .municipalRoad | .municipalGreenSpace | .municipalDrainage =>
    match action with
    | .damage | .pierce => true
    | .dismantle | .move | .occupy => unauthorized

theorem listed_sponge_actions_distinguish_authorization (unauthorized : Bool) :
    spongeFacilityActionProhibited .municipalRoad .damage unauthorized = true ∧
    spongeFacilityActionProhibited .municipalGreenSpace .pierce unauthorized = true ∧
    spongeFacilityActionProhibited .municipalDrainage .move unauthorized = unauthorized :=
  ⟨rfl, rfl, rfl⟩

example : spongeFacilityActionProhibited .municipalDrainage .occupy true = true := rfl
example : spongeFacilityActionProhibited .municipalRoad .dismantle false = false := rfl

end LocalLaw.«吉林省».«松原市».«松原市海绵城市建设管理条例»


/- 《松原市海绵城市建设管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
-/

namespace LocalLaw.«吉林省».«松原市».«松原市海绵城市建设管理条例».Extra10

/- 原文
第十条　海绵城市建设要全域谋划、系统施策、因地制宜、有序实施。结合气候、地质条件、场地条件、规划目标，兼顾科学严谨和灵活多样的原则，选取海绵城市设施，增强雨水就地消纳和滞蓄能力，重点解决城市内涝、雨水收集利用、合流制溢流污染等问题。
-/

/- 设施选取。建设应全域谋划、系统施策、因地制宜、有序实施；选取设施结合气候、地质、场地和规划目标，兼顾科学严谨及灵活多样，以增强雨水就地消纳和滞蓄能力，重点解决内涝、雨水利用、合流制溢流污染等问题 -/
structure FacilitySelection where
  climate : Bool
  geology : Bool
  siteConditions : Bool
  planningGoals : Bool
  scientificRigor : Bool
  flexibilityAndVariety : Bool

def selectionConditionsMet (selection : FacilitySelection) : Bool :=
  selection.climate && selection.geology && selection.siteConditions &&
    selection.planningGoals && selection.scientificRigor && selection.flexibilityAndVariety

theorem siteConditionsRequired (selection : FacilitySelection)
    (absent : selection.siteConditions = false) :
    selectionConditionsMet selection = false := by
  simp [selectionConditionsMet, absent]

example : selectionConditionsMet ⟨true, true, true, true, true, true⟩ = true := by decide
example : selectionConditionsMet ⟨true, true, true, true, true, false⟩ = false := by decide

/- 原文
第三十三条　违反本条例规定，建设项目的建设、勘察、设计、施工、监理、工程质量检测、施工图审查、运营维护等单位的违法行为，依照国家规定记入本市建筑市场信用监管系统。
-/

/- 建筑市场信用记录。建设、勘察、设计、施工、监理、质量检测、施工图审查、运营维护等建设项目单位的违法行为依国家规定记入本市建筑市场信用监管系统 -/
inductive ProjectUnit where
  | developer | survey | design | construction | supervision
  | qualityInspection | drawingReview | operationsMaintenance
  | otherCoveredUnit | outsideScope
  deriving DecidableEq

def requiresLocalCreditEntry (unit : ProjectUnit)
    (violatesOrdinance entryUnderNationalRules : Bool) : Bool :=
  decide (unit ≠ .outsideScope) && violatesOrdinance && entryUnderNationalRules

theorem noOrdinanceViolationNoEntry (unit : ProjectUnit) (national : Bool) :
    requiresLocalCreditEntry unit false national = false := by
  simp [requiresLocalCreditEntry]

example : requiresLocalCreditEntry .drawingReview true true = true := by decide
example : requiresLocalCreditEntry .design true false = false := by decide
example : requiresLocalCreditEntry .outsideScope true true = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市海绵城市建设管理条例».Extra10
