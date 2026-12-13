import Std

/- 《泰安市文明行为促进条例》
泰安市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市文明行为促进条例»

/- 原文
第十二条　文明出行，自觉遵守下列规定：
（一）行人不闯红灯、乱穿马路、翻越和倚坐道路隔离设施；不在非人行道上行走；
（二）行人遇机动车礼让、避让时，应当安全快速通过；
（三）乘坐公共交通工具有序上下、文明礼让，不强迫他人让座，不占座、霸座；不得扰乱公共交通秩序、干扰驾驶人安全行车；
（四）不得在机动车道内乞讨、兜售物品、散发物品等。
-/

/- 第二项、第四项。把机动车礼让或避让时的通行要求与机动车道内的行为禁止分别判断。 -/
def unsafeCrossing (pedestrian yielded avoided safe quick : Bool) : Bool :=
  pedestrian && (yielded || avoided) && !(safe && quick)

def prohibitedLaneActivity (motorLane begging vending distributing : Bool) : Bool :=
  motorLane && (begging || vending || distributing)

theorem yieldAndLaneRules :
    unsafeCrossing true false true true false = true ∧
    prohibitedLaneActivity true false false true = true := by decide

example : unsafeCrossing true true false true true = false := by decide
example : prohibitedLaneActivity false false false true = false := by decide

/- 原文
第十五条　自觉遵守下列文明居住行为规范：
（一）邻里之间和睦相处、团结互助，爱护和合理使用公共空间、设施设备，积极参与楼院、社区的公益活动；
（二）装修房屋不得干扰他人正常生活，不得影响建（构）筑物安全。
-/

/- 第二项。装修干扰他人正常生活与影响建（构）筑物安全是两项独立禁止条件。 -/
def prohibitedRenovation (renovating disruptsLife affectsSafety : Bool) : Bool :=
  renovating && (disruptsLife || affectsSafety)

theorem structuralImpactDuringRenovation (disruptsLife : Bool) :
    prohibitedRenovation true disruptsLife true = true := by
  cases disruptsLife <;> decide

example : prohibitedRenovation true true false = true := by decide
example : prohibitedRenovation true false false = false := by decide

/- 原文
第四十条　国家机关、企业事业单位、人民团体、社会组织等单位、组织聘请的文明行为劝导员、监督员，应当在其工作场所、营业场所或者服务区域内设置文明行为规范宣传设施，加强文明行为宣传和引导，对不文明行为进行劝阻、制止；对不听劝阻、制止的，应当及时告知公安机关、城市管理等有权管理的部门进行处理。
-/

/- 不听劝阻、制止的告知义务。在劝导员或监督员工作、营业或服务区域内，对不听劝阻或制止的不文明行为，应当及时告知有权管理的部门。 -/
def mustNotifyDepartment
    (hired inAssignedArea uncivil ignoresPersuasion ignoresIntervention : Bool) : Bool :=
  hired && inAssignedArea && uncivil && (ignoresPersuasion || ignoresIntervention)

theorem continuedMisconductRequiresNotice :
    mustNotifyDepartment true true true false true = true := by decide

example : mustNotifyDepartment true true true true false = true := by decide
example : mustNotifyDepartment true true true false false = false := by decide

/- 原文
第四十六条　违反本条例规定，采取下列行为的，由有权管理的部门进行劝导、告诫，并责令当场改正或者限期改正、采取补救措施；当场不改正、逾期不改正或者不采取补救措施的，按照相关法律、法规规定予以处罚：
（一）随地吐痰、便溺，乱扔塑料袋、口香糖、果皮纸屑、烟蒂等废弃物的；
（二）在建（构）筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间停放、堆放、吊挂有碍市容市貌的物品的；
（三）其他法律、法规规定应当处罚的行为。
-/

/- 从劝导、告诫和责令改正到依法处罚。对本条列举行为，根据当场改正、限期改正和补救要求的执行结果判断是否进入依法处罚阶段。 -/
def penaltyStage (covered failedImmediate failedDeadline failedRemedy : Bool) : Bool :=
  covered && (failedImmediate || failedDeadline || failedRemedy)

theorem missedDeadlineTriggersPenaltyStage :
    penaltyStage true false true false = true := by decide

example : penaltyStage true false false true = true := by decide
example : penaltyStage true false false false = false := by decide

end LocalLaw.«山东省».«泰安市».«泰安市文明行为促进条例»


/- 《泰安市文明行为促进条例》
泰安市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市文明行为促进条例».Extra14

/- 原文
第十四条　不得在林区和能够引起森林火灾的区域、场所内燃放烟花爆竹、吸烟、野炊、祭祀用火，以及从事其他易引发森林火灾的活动。
-/

/- 林区及能够引起森林火灾的区域、场所内的行为禁令。在上述任一地点，禁止所列行为及其他易引发森林火灾的活动。 -/
inductive FireRiskActivity where
  | fireworks | smoking | outdoorCooking | ritualFire | other (easilyCausesForestFire : Bool)

def coveredFireRiskActivity : FireRiskActivity → Bool
  | .other easilyCausesForestFire => easilyCausesForestFire
  | _ => true

def prohibitedForestActivity (inForestArea inFirePronePlace : Bool)
    (activity : FireRiskActivity) : Bool :=
  (inForestArea || inFirePronePlace) && coveredFireRiskActivity activity

theorem forest_prohibition_iff_covered_activity
    (inFirePronePlace : Bool) (activity : FireRiskActivity) :
    prohibitedForestActivity true inFirePronePlace activity = true ↔
      coveredFireRiskActivity activity = true := by
  simp [prohibitedForestActivity]

example : prohibitedForestActivity false true .ritualFire = true := by decide
example : prohibitedForestActivity false false .smoking = false := by decide
example : prohibitedForestActivity true false (.other false) = false := by decide

/- 原文
第十九条　倡导文明上网，不得在网上从事编造、传播、散布低俗淫秽信息、暴力信息、虚假信息，侮辱或者诽谤他人，播发、转发灾害现场血腥画面或者伤害公民情感的照片、视频，以及其他违背公序良俗、损害他人合法权益的活动。
-/

/- 文明上网倡导及网上行为禁令。倡导文明上网。网上实施列举的行为，或者实施同时违背公序良俗并损害他人合法权益的其他行为，属于禁令范围。 -/
inductive OnlineContentKind where
  | vulgarOrObscene | violent | falseInformation | other
  deriving DecidableEq

inductive OnlineActivity where
  | fabricate (kind : OnlineContentKind)
  | transmit (kind : OnlineContentKind)
  | disseminate (kind : OnlineContentKind)
  | insult | defame
  | broadcastMedia (bloodyDisasterScene hurtsCitizensFeelingsPhotoOrVideo : Bool)
  | forwardMedia (bloodyDisasterScene hurtsCitizensFeelingsPhotoOrVideo : Bool)
  | other (violatesPublicOrderAndGoodMorals harmsLegitimateRights : Bool)

def coveredOnlineActivity : OnlineActivity → Bool
  | .fabricate kind | .transmit kind | .disseminate kind => kind != .other
  | .insult | .defame => true
  | .broadcastMedia bloody hurtful | .forwardMedia bloody hurtful => bloody || hurtful
  | .other violates harms => violates && harms

def prohibitedOnlineActivity (online : Bool) (activity : OnlineActivity) : Bool :=
  online && coveredOnlineActivity activity

theorem other_online_activity_prohibited_iff_both_conditions (violates harms : Bool) :
    prohibitedOnlineActivity true (.other violates harms) = true ↔
      violates = true ∧ harms = true := by
  simp [prohibitedOnlineActivity, coveredOnlineActivity]

example : prohibitedOnlineActivity true (.disseminate .falseInformation) = true := by decide
example : prohibitedOnlineActivity false .defame = false := by decide
example : prohibitedOnlineActivity true (.other true false) = false := by decide
example : prohibitedOnlineActivity true (.forwardMedia false true) = true := by decide

end LocalLaw.«山东省».«泰安市».«泰安市文明行为促进条例».Extra14
