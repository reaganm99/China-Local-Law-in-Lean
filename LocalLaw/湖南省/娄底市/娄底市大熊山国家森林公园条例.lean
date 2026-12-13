import Std

/- 《娄底市大熊山国家森林公园条例》
娄底市人民代表大会常务委员会 · 索引公布日 2026-10-22，施行日 2026-10-22
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市大熊山国家森林公园条例»

/- 原文
第五条　新化县人民政府设立的森林公园管理机构履行以下职责：
（一）宣传、贯彻有关森林公园保护和管理的法律、法规；
（二）组织森林公园总体规划、专项规划和详细规划的编制、修改和实施；
（三）建立并实施森林公园生态环境保护、应急救援、交通管理、经营服务等方面的制度；
（四）组织开展森林公园内自然和人文资源的调查、评估、登记等保护和管理工作；
（五）负责建设、管理和维护森林公园内的公共基础设施；
（六）负责森林公园旅游发展、旅游安全、经营秩序、环境卫生等工作；
（七）开展森林防火、有害生物无公害防治等工作；
（八）监督管理森林公园内的建设项目和有关活动；
（九）负责森林公园的日常巡查；
（十）依法处理森林公园内的违法行为；
（十一）依法应当履行的其他职责。
-/

/- 森林公园管理机构的规划及公共设施职责。新化县人民政府设立的管理机构负责组织各级规划编制、修改和实施，负责公共基础设施建设、管理和维护。 -/
inductive ParkWork where
  | overallPlan | specialPlan | detailedPlan | publicInfrastructure | privateInfrastructure
def assignedPlanningOrInfrastructureWork (work : ParkWork) : Bool :=
  match work with
  | .overallPlan | .specialPlan | .detailedPlan | .publicInfrastructure => true
  | .privateInfrastructure => false
theorem managementHandlesPlanAndInfrastructure :
    assignedPlanningOrInfrastructureWork .detailedPlan = true ∧
    assignedPlanningOrInfrastructureWork .publicInfrastructure = true := ⟨rfl, rfl⟩
example : assignedPlanningOrInfrastructureWork .overallPlan = true := rfl
example : assignedPlanningOrInfrastructureWork .privateInfrastructure = false := rfl

/- 原文
第六条　对本条例授权森林公园管理机构实施行政处罚的事项，森林公园管理机构应当依法履行职责。
对于本条例未授权森林公园管理机构实施行政处罚的事项，有关部门可以在其法定权限内委托森林公园管理机构实施行政处罚。
对于本条例未授权、有关部门未委托森林公园管理机构实施行政处罚的事项，森林公园管理机构发现违法行为后，应当予以劝阻并告知有关部门处理，有关部门应当及时处理并将处理结果书面告知森林公园管理机构。
-/

/- 行政处罚权限与移交。有条例授权则依法履职，未授权可依法定权限接受委托，均无而发现违法时劝阻并告知有关部门，由其及时处理并书面反馈。 -/
inductive ParkPenaltyRoute where
  | statutory | delegated | referralAndWrittenReply | noDetectedViolation
  deriving DecidableEq
def parkPenaltyRoute (authorized validDelegation violationDetected : Bool) : ParkPenaltyRoute :=
  if authorized then .statutory
  else if validDelegation then .delegated
  else if violationDetected then .referralAndWrittenReply
  else .noDetectedViolation
theorem detectedViolationRequiresReferral : parkPenaltyRoute false false true = .referralAndWrittenReply := rfl
example : parkPenaltyRoute false true true = .delegated := rfl
example : parkPenaltyRoute false false false ≠ .referralAndWrittenReply := by decide

/- 原文
第十九条　任何单位和个人未经批准，不得擅自引进、释放或者丢弃外来物种。
任何单位和个人不得运输、携带、使用未经检疫的动植物、木材、木制品包装材料和木制电（光）缆盘。
-/

/- 外来物种相关行为的审批限制。单位或个人未经批准擅自引进、释放或者丢弃外来物种，适用第一款禁止规则。 -/
inductive ApprovalControlledAct where
  | introduce | release | discard | other
def prohibitedUnderFirstParagraph (act : ApprovalControlledAct) (alienSpecies approved : Bool) : Bool :=
  let controlled := match act with
    | .introduce | .release | .discard => true
    | .other => false
  controlled && alienSpecies && !approved
theorem unapprovedAlienReleaseProhibited :
    prohibitedUnderFirstParagraph .release true false = true := rfl
example : prohibitedUnderFirstParagraph .discard true false = true := rfl
example : prohibitedUnderFirstParagraph .introduce true true = false := rfl

end LocalLaw.«湖南省».«娄底市».«娄底市大熊山国家森林公园条例»
