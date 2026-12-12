import Std

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-06-03，施行日 2022-06-03
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法»

/- 原文
第八条　对利用财政性资金设立应用类科技项目和其他相关科技项目，县级以上人民政府科学技术、发展和改革、工业和信息化、农业农村等主管部门应当发挥市场对技术研发方向、路线选择和创新资源配置的导向作用，在制定相关科技规划、计划和编制项目指南时，应当将科技成果转化内容纳入其中，并听取相关行业、企业、协（学）会以及研究开发机构和高等院校等的意见。
在组织实施应用类科技项目时，应当明确项目承担单位和项目负责人的科技成果转化责任。
-/

/- 财政性科技项目管理。财政性资金设立的应用类及其他相关项目触发规划和指南的转化内容、征求意见义务；实施应用类项目时明确两类责任。 -/
inductive ProjectKind where
  | applied | related | other
  deriving DecidableEq

structure ProjectDuties where
  includeConversionContent : Bool
  seekStakeholderViews : Bool
  specifyImplementingUnitResponsibility : Bool
  specifyProjectLeadResponsibility : Bool
  deriving DecidableEq

def projectDuties (kind : ProjectKind) (fiscalFunding planning implementing : Bool) :
    ProjectDuties :=
  let included := fiscalFunding && decide (kind = .applied ∨ kind = .related)
  let planningDuty := included && planning
  let implementationDuty := implementing && decide (kind = .applied)
  ⟨planningDuty, planningDuty, implementationDuty, implementationDuty⟩

theorem related_project_planning (planning implementing : Bool) :
    projectDuties .related true planning implementing =
      ⟨planning, planning, false, false⟩ := by
  cases planning <;> cases implementing <;> decide

example : projectDuties .applied true true true = ⟨true, true, true, true⟩ := by decide
example : projectDuties .related false true true = ⟨false, false, false, false⟩ := by decide

/- 原文
第二十六条　以财政资金全额或者部分出资购买、建设的大型科学仪器设备及科研重大基础设施、科技文献等科技资源，管理单位应当依法向社会提供共享服务。
-/

/- 财政出资科技资源共享。财政全额或部分出资购买或建设符合条文范围的科技资源时，管理单位依法向社会提供共享服务。 -/
inductive FiscalFunding where
  | none | partiallyFunded | full
  deriving DecidableEq

inductive Acquisition where
  | purchased | constructed | other
  deriving DecidableEq

def sharingDuty (eligibleTechnologyResource : Bool)
    (funding : FiscalFunding) (acquisition : Acquisition) : Bool :=
  eligibleTechnologyResource && decide (funding ≠ .none) &&
    decide (acquisition = .purchased ∨ acquisition = .constructed)

theorem partial_funding_same_sharing_duty (eligible : Bool)
    (acquisition : Acquisition) :
    sharingDuty eligible .partiallyFunded acquisition =
      sharingDuty eligible .full acquisition := by
  cases eligible <;> cases acquisition <;> decide

example : sharingDuty true .partiallyFunded .constructed = true := by decide
example : sharingDuty true .none .purchased = false := by decide
example : sharingDuty false .full .purchased = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法»
