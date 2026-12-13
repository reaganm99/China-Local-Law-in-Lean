import Std

/- 《徐州市云龙湖风景名胜区条例》
徐州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c8564d0939
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市云龙湖风景名胜区条例»

/- 原文
第六条　风景区规划的编制和审批按照国务院《风景名胜区条例》的规定执行。风景区规划经批准后应当向社会公布。
经批准的风景区规划不得擅自修改。确需修改的，由风景区管理机构会同市城乡规划主管部门提出修改建议，征求相关区人民政府、相关单位、公众和专家意见，经市人民政府同意后，依法报请批准或者备案。
-/

/- 第二款已批准规划确需修改时的报请前步骤。必要修改由风景区管理机构会同市城乡规划主管部门提出修改建议，征求相关区人民政府、相关单位、公众及专家意见，并取得市人民政府同意，再依法报请批准或备案。 -/
def planRevisionReadyForSubmission
    (necessary jointProposal districtConsulted unitsConsulted publicConsulted
      expertsConsulted municipalConsent : Bool) : Bool :=
  necessary && jointProposal && districtConsulted && unitsConsulted &&
    publicConsulted && expertsConsulted && municipalConsent

theorem planRevisionRequiresPublicConsultation :
    planRevisionReadyForSubmission true true true true false true true = false := by decide

example : planRevisionReadyForSubmission true true true true true true true = true := by decide
example : planRevisionReadyForSubmission true true true true true true false = false := by decide

/- 原文
第二十七条　在风景区内从事下列活动应当经风景区管理机构审核后，依法办理相关审批手续：
（一）设置户外广告；
（二）举办大型游乐促销；
（三）进行影视拍摄；
（四）新增石刻；
（五）开展水上训练比赛；
（六）其他影响生态和景观的活动。
-/

/- 风景区内列举及兜底活动的审批前置程序。设置户外广告、举办大型游乐促销、进行影视拍摄、新增石刻、开展水上训练比赛，以及其他影响生态和景观的活动，均须先经风景区管理机构审核，再依法办理相关审批手续。 -/
inductive Activity
  | outdoorAdvertising
  | largeRecreationPromotion
  | filming
  | newStoneInscription
  | waterTrainingCompetition
  | other (affectsEcologyAndLandscape : Bool)

def requiresScenicActivityReview (inScenicArea : Bool) (activity : Activity) : Bool :=
  inScenicArea && match activity with
    | .other affectsEcologyAndLandscape => affectsEcologyAndLandscape
    | _ => true

def scenicActivityProcedureCompliant
    (inScenicArea : Bool) (activity : Activity) (reviewBeforeApproval lawfullyApproved : Bool) : Bool :=
  !requiresScenicActivityReview inScenicArea activity || (reviewBeforeApproval && lawfullyApproved)

theorem scenicFilmingRequiresReviewAndApproval :
    requiresScenicActivityReview true .filming = true := by decide

example : scenicActivityProcedureCompliant true .filming true true = true := by decide
example : scenicActivityProcedureCompliant true .filming false true = false := by decide
example : requiresScenicActivityReview true (.other true) = true := by decide
example : requiresScenicActivityReview true (.other false) = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市云龙湖风景名胜区条例»


/- 《徐州市云龙湖风景名胜区条例》
徐州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c8564d0939
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市云龙湖风景名胜区条例».Extra29

/- 原文
第二十九条　公安机关道路交通管理部门可以根据风景区道路和客流量的具体情况，对机动车、非机动车采取限制通行、禁止通行等措施，并提前向社会公告。
-/

/- 全文。交管机关考虑道路与客流，可限制或禁止车辆通行并提前公告。 -/
def scenicTrafficRestriction29 (trafficPolice scenicRoadConditions crowdConsidered motorVehicle nonMotorVehicle announcedInAdvance : Bool) : Bool := trafficPolice && scenicRoadConditions && crowdConsidered && (motorVehicle || nonMotorVehicle) && announcedInAdvance
theorem scenicTrafficRestriction29Positive : scenicTrafficRestriction29 true true true false true true = true := rfl
example : scenicTrafficRestriction29 true true true false true true = true := rfl
example : scenicTrafficRestriction29 true true true false true false = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市云龙湖风景名胜区条例».Extra29
