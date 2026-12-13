import Std

/- 《上海市优化营商环境条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
-/

namespace LocalLaw.«上海市».«本级».«上海市优化营商环境条例»

/- 原文
第六十七条　有关政府部门应当按照规定将经营主体的行政处罚信息向社会公示，期限为三年，法律、法规和国家另有规定的，从其规定。
-/

/- 经营主体行政处罚信息的公示期限。以另有适用规定及其期限为输入，普通情形公示三年。 -/
def publicationYears (specificPeriod : Option Nat) : Nat :=
  specificPeriod.getD 3

theorem specificPublicationPeriodPrevails (years : Nat) :
    publicationYears (some years) = years := rfl

example : publicationYears none = 3 := rfl
example : publicationYears (some 2) ≠ 3 := by decide

/- 原文
第七十一条　本市依托“互联网+监管”系统、上海市统一综合执法系统、综合监管运行管理系统，推动各部门监管业务系统互联互通，加强监管信息归集共享和应用，推行远程监管、移动监管、预警防控等非现场监管，为开展“双随机、一公开”监管、分类监管、信用监管、联合执法等提供支撑。在监管过程中涉及的企业等经营主体商业秘密，各部门应当依法予以保密。
-/

/- 监管中涉及经营主体商业秘密时的保密义务。并行记录监管支撑用途及商业秘密的保密触发条件。 -/
def supervisionDuties (informationSharing duringSupervision businessSecret : Bool) :
    Bool × Bool :=
  (informationSharing, duringSupervision && businessSecret)

theorem sharingDoesNotRemoveConfidentialityDuty (sharing : Bool) :
    (supervisionDuties sharing true true).2 = true := rfl

example : supervisionDuties true true true = (true, true) := rfl
example : supervisionDuties true true false = (true, false) := rfl

end LocalLaw.«上海市».«本级».«上海市优化营商环境条例»


/- 《上海市优化营商环境条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
-/

namespace LocalLaw.«上海市».«本级».«上海市优化营商环境条例».Extra40

/- 原文
第四十条　本市探索建筑师负责制，在可行性研究、规划方案、设计方案、招标投标、施工图设计文件、工程管理、竣工验收等环节优化管理流程，发挥建筑师专业优势和全过程技术主导作用。
-/

/- 全文。探索建筑师负责制，优化从可研到竣工等管理环节。 -/
def architectResponsibilityPilot40 (municipalPilot architectLeads feasibility planning design bidding construction acceptance : Bool) : Bool := municipalPilot && architectLeads && (feasibility || planning || design || bidding || construction || acceptance)
theorem architectResponsibilityPilot40Positive : architectResponsibilityPilot40 true true false false false false false true = true := rfl
example : architectResponsibilityPilot40 true true false false false false false true = true := rfl
example : architectResponsibilityPilot40 true false false false false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市优化营商环境条例».Extra40
