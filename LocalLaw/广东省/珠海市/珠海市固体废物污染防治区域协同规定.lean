import Std

/- 《珠海市固体废物污染防治区域协同规定》
珠海市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市固体废物污染防治区域协同规定»

/- 原文
第五条　市人民政府应当会同中山市、江门市人民政府建立工作协调机制，并就下列事项开展协商研究：
（一）交流、研判固体废物污染防治形势、成效和问题；
（二）固体废物跨区域集中处置协作事项；
（三）联合打击跨市非法转移、倾倒、处置固体废物有关事项；
（四）固体废物跨区域污染环境案件联合办理事项；
（五）固体废物突发生态环境事件应急处置协作事项；
（六）其他需要协商研究的事项。
工作协调会议实行轮值制度，每年召开一次。遇有特殊情况，应当及时召开。
日常协调工作由市生态环境主管部门负责。
-/

/- 仅核对第二款的轮值、年度例会及特殊情况的及时召开。年度例会单独计数，特殊情况及是否及时由外部核实，不推断必须另开一次。会议实行轮值，每年召开一次，遇有特殊情况应及时召开。 -/
def coordinationMeetings (rotates : Bool) (annual : Nat) (special timely : Bool) : Prop :=
  rotates = true ∧ annual = 1 ∧ (special = true → timely = true)

theorem specialMeetingDuty (r : Bool) (n : Nat) (t : Bool) :
    coordinationMeetings r n true t ↔ r = true ∧ n = 1 ∧ t = true := by
  simp [coordinationMeetings]

example : coordinationMeetings true 1 false false := by simp [coordinationMeetings]
example : coordinationMeetings true 1 true true := by simp [coordinationMeetings]
example : ¬ coordinationMeetings true 1 true false := by simp [coordinationMeetings]
example : ¬ coordinationMeetings true 0 false true := by simp [coordinationMeetings]
example : ¬ coordinationMeetings false 1 true true := by simp [coordinationMeetings]

/- 原文
第七条　本市在编制有关专项规划时，涉及与中山市、江门市市际交界地区固体废物环境治理基础设施建设的，应当加强与中山市、江门市的沟通和协商。
-/

/- 专项规划协商。本市编制专项规划且涉及市际交界地区固体废物环境治理基础设施建设时，加强与中山市、江门市沟通协商。 -/
def needsConsultation (draftsSpecialPlan concernsBorderFacility : Bool) : Bool :=
  draftsSpecialPlan && concernsBorderFacility

theorem consultation_requires_both (plan facility : Bool) :
    needsConsultation plan facility = true ↔ plan = true ∧ facility = true := by
  cases plan <;> cases facility <;> decide

example : needsConsultation true true = true := by decide
example : needsConsultation true false = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市固体废物污染防治区域协同规定»


/- 《珠海市固体废物污染防治区域协同规定》
珠海市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市固体废物污染防治区域协同规定».Extra6

/- 原文
第六条　市生态环境、发展改革、教育、科技、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水务、农业农村、商务、卫生健康、应急管理、市场监管、城市管理综合执法等主管部门以及海事管理机构，在各自职责范围内做好固体废物污染防治的有关工作，加强与中山市、江门市对口部门的工作协同。
-/

/- 全条。市有关主管部门和海事管理机构在本职范围内负责相关防治，并加强与中山和江门对口部门协同 -/
inductive CoordinatingCity where
  | zhongshan | jiangmen | other
  deriving DecidableEq

inductive ResponsibleAgency where
  | relevantMunicipalDepartment | maritimeAdministration | other
  deriving DecidableEq

def preventionDuty (agency : ResponsibleAgency) (withinRemit : Bool) : Bool :=
  (agency == .relevantMunicipalDepartment || agency == .maritimeAdministration) && withinRemit

def strengthenCoordination (agency : ResponsibleAgency) (withinRemit : Bool)
    (city : CoordinatingCity) (counterpartDepartment : Bool) : Bool :=
  preventionDuty agency withinRemit && counterpartDepartment &&
    (city == .zhongshan || city == .jiangmen)

theorem maritimeAgencyCoordinatesWithBothCities :
    strengthenCoordination .maritimeAdministration true .zhongshan true = true ∧
    strengthenCoordination .maritimeAdministration true .jiangmen true = true := ⟨rfl, rfl⟩

example : preventionDuty .relevantMunicipalDepartment true = true := rfl
example : strengthenCoordination .maritimeAdministration false .jiangmen true = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市固体废物污染防治区域协同规定».Extra6
