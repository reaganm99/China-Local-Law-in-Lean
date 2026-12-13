import Std

/- 《白银市民情直通平台诉求办理条例》
白银市人民代表大会常务委员会 · 索引公布日 2024-12-04，施行日 2024-12-15
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市民情直通平台诉求办理条例»

/- 原文
第三条　本条例所称民情直通平台（以下简称平台），是指由本市“码上反映·马上办理”平台、12345政务服务便民热线和人民网领导留言板等组成的公共服务平台。
-/

/- 平台组成。识别条例明列的本市扫码平台、12345热线和人民网领导留言板三个组成渠道。 -/
def isNamedPlatformChannel (cityCodePlatform hotline12345 messageBoard : Bool) : Bool :=
  cityCodePlatform || hotline12345 || messageBoard

theorem isNamedPlatformChannelSpec (cityCode board : Bool) : isNamedPlatformChannel cityCode true board = true := by cases cityCode <;> rfl

example : isNamedPlatformChannel false true false = true := by decide
example : isNamedPlatformChannel false false false = false := by decide

/- 原文
第四条　平台诉求办理活动坚持以人民为中心，坚持党委领导、政府协调、部门落实、社会参与的原则。
-/

/- 诉求办理原则。对党委领导、政府协调、部门落实、社会参与四个方面作联合检查。 -/
def petitionGovernancePrinciplesMet (partyLeadership governmentCoordination departmentExecution publicParticipation : Bool) : Bool :=
  partyLeadership && governmentCoordination && departmentExecution && publicParticipation

theorem petitionGovernancePrinciplesMetSpec : petitionGovernancePrinciplesMet true true true false = false := rfl

example : petitionGovernancePrinciplesMet true true true true = true := by decide
example : petitionGovernancePrinciplesMet true true true false = false := by decide

/- 原文
第五条　市、县（区）人民政府承担平台诉求办理工作的主体责任，协调解决平台诉求办理工作中的重大问题，对社会普遍关注和存在的共性问题主动治理；为平台建设、管理和诉求办理活动提供必要的支持和保障，逐步推动平台互联互通、线上线下融合，所需经费列入本级财政预算。
县（区）人民政府，市、县（区）人民政府有关工作部门、派出机构，乡镇人民政府、街道办事处，人民团体以及其他承担公共服务职责的企业事业单位等是平台诉求承办单位，按照各自职责做好平台诉求办理工作。
基层自治组织和其他社会组织配合做好平台诉求办理工作。
-/

/- 同级财政预算。市、县区人民政府为平台建设、管理和办理提供保障所需经费纳入本级财政预算。 -/
def ownLevelBudgetRequired (cityOrCountyDistrictGovernment fundingNeededForPlatformSupport : Bool) : Bool :=
  cityOrCountyDistrictGovernment && fundingNeededForPlatformSupport

theorem ownLevelBudgetRequiredSpec (covered : Bool) : ownLevelBudgetRequired covered true = covered := by cases covered <;> rfl

example : ownLevelBudgetRequired true true = true := by decide
example : ownLevelBudgetRequired true false = false := by decide

/- 原文
第八条　平台诉求办理实行接诉即办、归口办理、限时办结运行模式，按照“受理、解答、派单、办理、回复、督办、办结、回访、考核”的闭环式工作流程开展。
-/

/- 闭环办理顺序。用枚举记录条文列举的九个环节。 -/
inductive PetitionStage where
  | receipt | answer | dispatch | handling | reply | supervision | closure | followUp | assessment
  deriving DecidableEq

def closedLoopStages : List PetitionStage :=
  [.receipt, .answer, .dispatch, .handling, .reply, .supervision, .closure, .followUp, .assessment]

theorem assessmentFollowsFollowUp :
    closedLoopStages[7]? = some .followUp ∧ closedLoopStages[8]? = some .assessment := by decide

example : closedLoopStages[0]? = some .receipt := by decide
example : closedLoopStages[7]? ≠ some .assessment := by decide

/- 原文
第十七条　平台应当对承办单位诉求办理情况进行回访，发现承办单位对诉求应办未办或者诉求人对办理结果不满意且诉求合理的，应当交承办单位再次办理或者予以说明。
-/

/- 回访后的再办理或说明。触发条件是应办未办，或者诉求人不满意且诉求合理。 -/
def requiresRehandlingOrExplanation (unhandledRequiredRequest dissatisfied reasonableRequest : Bool) : Bool :=
  unhandledRequiredRequest || (dissatisfied && reasonableRequest)

theorem requiresRehandlingOrExplanationSpec (dissatisfied reasonable : Bool) : requiresRehandlingOrExplanation true dissatisfied reasonable = true := rfl

example : requiresRehandlingOrExplanation false true true = true := by decide
example : requiresRehandlingOrExplanation false true false = false := by decide

/- 原文
第二十九条　诉求人有下列行为之一的，由平台或者承办单位的工作人员进行劝阻、教育和批评，并告知法律后果；违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）无正当理由反复使用、长时间占用平台资源的；
（二）歪曲、捏造事实，诽谤、诬告、陷害他人的；
（三）利用平台谋取非法或者不正当利益的；
（四）对办理诉求的工作人员采取骚扰、侮辱、威胁等行为的；
（五）其他不当或者违法诉求行为。
-/

/- 无正当理由占用平台资源。选取反复使用或长时间占用平台资源，且无正当理由时工作人员劝阻、教育、批评和告知法律后果的触发条件。 -/
def platformStaffInterventionRequired (justified repeatedUse prolongedOccupation : Bool) : Bool :=
  !justified && (repeatedUse || prolongedOccupation)

theorem platformStaffInterventionRequiredSpec (repeated prolonged : Bool) : platformStaffInterventionRequired true repeated prolonged = false := rfl

example : platformStaffInterventionRequired false false true = true := by decide
example : platformStaffInterventionRequired true true true = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市民情直通平台诉求办理条例»
