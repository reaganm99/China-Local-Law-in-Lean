import Std

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
海西蒙古族藏族自治州人民代表大会 · 索引公布日 2023-08-21，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州生态旅游高质量发展促进条例»

/- 原文
第三十五条　生态旅游区域内发生自然灾害、安全事故、公共卫生事件或者其他可能危及旅游者生命财产安全的情形时，经营者及其从业人员应当依法履行突发事件报告义务，州、县（市）人民政府、大柴旦行委文化和旅游主管部门应当依据有关部门发布的通告，及时、准确地向旅游经营者和旅游者发布旅游安全警示信息，必要时可以要求旅游经营者调整、暂停或者终止旅游活动。
-/

/- 生态旅游区域内发生自然灾害时旅游主管部门发布警示的程序。有相关部门通告时，旅游主管部门应据此及时、准确地向经营者和旅游者发布警示。 -/
def meetsNaturalDisasterWarningProcedure
    (hasDepartmentNotice basedOnNotice timely accurate sentToOperators sentToTourists : Bool) : Bool :=
  !hasDepartmentNotice ||
    (basedOnNotice && timely && accurate && sentToOperators && sentToTourists)

theorem noticeWithoutOperatorWarningFallsShort :
    meetsNaturalDisasterWarningProcedure true true true true false true = false := by
  decide

example : meetsNaturalDisasterWarningProcedure true true true true true true = true := by
  decide

example : meetsNaturalDisasterWarningProcedure true false true true true true = false := by
  decide

/- 原文
第三十七条　禁止游客违反规定擅自进入未开发、未开放区域；游客擅自进入未开发、未开放区域陷入困境或者危险状态需要救援的，相关组织和机构应当按照先救援后追偿、有偿救援与公共救援相结合、教育与警示相结合的原则完成救援后，由旅游活动组织者及被救助人承担相应的救援费用。
-/

/- 擅自进入未开发、未开放区域后需要救援的费用追偿。游客擅自进入未开发、未开放区域陷入困境或危险并需要救援的，完成救援后由旅游活动组织者及被救助人承担相应费用。 -/
def triggersPostRescueCostAllocation
    (undevelopedAndUnopened unauthorizedEntry strandedOrInDanger needsRescue rescueComplete : Bool) : Bool :=
  undevelopedAndUnopened && unauthorizedEntry && strandedOrInDanger &&
    needsRescue && rescueComplete

theorem coveredRescueCostsFollowRescueCompletion :
    triggersPostRescueCostAllocation true true true true false = false := by
  decide

example : triggersPostRescueCostAllocation true true true true true = true := by
  decide

example : triggersPostRescueCostAllocation true false true true true = false := by
  decide

/- 原文
第四十六条　旅游开发经营者及其主要负责人、旅游从业人员存在以下行为之一的，由相关主管部门依法处理：
（一）在生态旅游区域内从事矿产资源开发破坏旅游资源活动的；
（二）在旅游景区内堆放、贮存、处置废弃物和危险物品的；
（三）未依法开展安全生产工作，发生旅游安全事故的；
（四）未依法公开服务项目、内容和收费标准的；
（五）扰乱旅游市场秩序，存在不正当竞争等违法经营行为的；
（六）泄露在旅游经营活动中获悉的旅游者个人信息，损害旅游者合法权益的；
（七）其他扰乱旅游市场秩序或损害旅游者合法权益的行为。
-/

/- 旅游开发经营者及其主要负责人、旅游从业人员的服务信息公开。存在未依法公开服务项目、内容或收费标准的情形，由相关主管部门依法处理。 -/
def disclosureFailureTriggersHandling
    (serviceItemsLawfullyDisclosed serviceContentLawfullyDisclosed pricesLawfullyDisclosed : Bool) : Bool :=
  !(serviceItemsLawfullyDisclosed && serviceContentLawfullyDisclosed && pricesLawfullyDisclosed)

theorem missingPriceDisclosureTriggersHandling :
    disclosureFailureTriggersHandling true true false = true := by
  decide

example : disclosureFailureTriggersHandling true true true = false := by
  decide

example : disclosureFailureTriggersHandling false true true = true := by
  decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州生态旅游高质量发展促进条例»
