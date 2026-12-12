import Std

/- 《湖州市桑基鱼塘系统保护规定》
湖州市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市桑基鱼塘系统保护规定»

/- 原文
第十八条　市、相关区县人民政府应当组织开展桑基鱼塘系统资源的整理、研究工作，采取下列方式挖掘其深层价值：
（一）以桑蚕业、淡水渔业以及多功能农业为重点，挖掘经济价值；
（二）以村规民约、道德规范、互助合作为重点，挖掘社会价值；
（三）以民间文学、传统技艺、民俗活动为重点，挖掘文化价值；
（四）以人与自然和谐、生物多样性保护为重点，挖掘生态价值；
（五）以基塘合理布局、物种互利共生、物质循环利用为重点，挖掘科技价值。
-/

/- 第十八条主句及第二、三项。市、相关区县人民政府组织开展资源整理、研究时，社会价值挖掘以村规民约、道德规范、互助合作为重点，文化价值挖掘以民间文学、传统技艺、民俗活动为重点。 -/
structure ResearchPriorities where
  villageRules : Bool
  moralNorms : Bool
  mutualCooperation : Bool
  folkLiterature : Bool
  traditionalSkills : Bool
  folkActivities : Bool

def socialPriorities (priorities : ResearchPriorities) : Bool :=
  priorities.villageRules && priorities.moralNorms && priorities.mutualCooperation

def culturalPriorities (priorities : ResearchPriorities) : Bool :=
  priorities.folkLiterature && priorities.traditionalSkills && priorities.folkActivities

def listedResearchPriorities (priorities : ResearchPriorities) : Bool :=
  socialPriorities priorities && culturalPriorities priorities

theorem researchPriorities_split (priorities : ResearchPriorities) :
    listedResearchPriorities priorities = true ↔
      socialPriorities priorities = true ∧ culturalPriorities priorities = true := by
  simp [listedResearchPriorities]

example : listedResearchPriorities ⟨true, true, true, true, true, true⟩ = true := by
  decide

example : listedResearchPriorities ⟨true, true, false, true, true, true⟩ = false := by
  decide

example : listedResearchPriorities ⟨true, true, true, true, false, true⟩ = false := by
  decide

/- 原文
第二十一条　市、相关区县人民政府应当加强宣传，增强全社会的保护和传承意识，依托民俗节庆等活动，组织开展国际国内交流。
鼓励各类组织和个人依法开展下列鱼桑文化传承活动：
（一）塘鱼养殖、桑树栽培、养蚕缫丝等生产方式的传习活动；
（二）资料收集、文艺创作、展览展示、教育培训等宣传、普及活动；
（三）特色工艺品、特色美食、文创产品等研发活动；
（四）其他有利于鱼桑文化传承的活动。
-/

/- 第二十一条第一款。市、相关区县人民政府应当加强宣传以增强保护和传承意识，并依托民俗节庆等活动组织开展国际国内交流。 -/
inductive PublicityAuthority where
  | city
  | relevantDistrictOrCounty
  | other

def firstParagraphApplies (authority : PublicityAuthority) : Bool :=
  match authority with
  | .city | .relevantDistrictOrCounty => true
  | .other => false

def hasMissingPublicityTask (authority : PublicityAuthority)
    (publicityForAwareness activityBasedExchange : Bool) : Bool :=
  firstParagraphApplies authority && !(publicityForAwareness && activityBasedExchange)

theorem missingOutreachOrExchange (authority : PublicityAuthority)
    (publicityForAwareness activityBasedExchange : Bool)
    (applies : firstParagraphApplies authority = true) :
    hasMissingPublicityTask authority publicityForAwareness activityBasedExchange = true ↔
      publicityForAwareness = false ∨ activityBasedExchange = false := by
  cases publicityForAwareness <;> cases activityBasedExchange <;>
    simp [hasMissingPublicityTask, applies]

example : hasMissingPublicityTask .city true false = true := by decide

example : hasMissingPublicityTask .relevantDistrictOrCounty true true = false := by decide

example : hasMissingPublicityTask .other false false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市桑基鱼塘系统保护规定»
