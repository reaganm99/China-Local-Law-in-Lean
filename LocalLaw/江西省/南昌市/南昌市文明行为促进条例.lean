import Std

/- 《南昌市文明行为促进条例》
南昌市人民代表大会常务委员会 · 索引公布日 2018-10-26，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市文明行为促进条例»

/- 原文
第七条　单位和个人应当积极参与文明行为促进工作,国家工作人员和社会公众人物应当带头示范。
-/

/- 参与促进工作与带头示范。单位和个人均须积极参与，国家工作人员和社会公众人物另须带头示范。 -/
inductive ParticipantKind where
  | organization
  | individual
  | stateWorker
  | publicFigure

def promotionComplies (kind : ParticipantKind) (participates leads : Bool) : Bool :=
  match kind with
  | .stateWorker | .publicFigure => participates && leads
  | .organization | .individual => participates

theorem stateWorkerMustParticipateAndLead (participates leads : Bool) :
    promotionComplies .stateWorker participates leads = true ↔
      participates = true ∧ leads = true := by
  simp [promotionComplies]

example : promotionComplies .organization true false = true := rfl
example : promotionComplies .publicFigure true false = false := rfl

/- 原文
第十四条　公民应当爱护公共环境,禁止实施下列行为:
1.  在禁止吸烟的场所吸烟；
2.  违反规定燃放烟花爆竹；
（三）在街道、住宅区等公共场所搭设灵棚、停放遗体、摆设花圈挽幛、摆路祭、出水、焚烧、丢撒冥币、纸钱；
（四）违反规定露天焚烧秸秆、落叶、树枝、枯草、垃圾等产生烟尘污染的物质或者在禁止区域露天烧烤；
（五）随地吐痰、便溺；
（六）乱扔垃圾、杂物；
（七）乱涂、乱画、乱刻，随意张贴、悬挂布告、启事、广告和宣传品；
（八）在城市市区街道、广场、公园等公共场所组织娱乐、集会等活动，使用音响器材，产生干扰周围生活环境的过大音量；
（九）占用公共绿地种植果蔬、停泊车辆、晾晒物品；
（十）其他损害公共环境的行为。
-/

/- 公共环境中若干明示禁止行为。处理禁烟场所吸烟、随地吐痰便溺、乱扔、随意涂写张贴、过大音量干扰、公共绿地占用及其他损害行为。各输入已包含相应违法情境。 -/
def environmentalConductProhibited
    (smokingInNoSmokingArea spittingOrRelieving littering defacingOrPosting
      excessiveNoise occupyingGreenSpace otherDamage : Bool) : Bool :=
  littering || smokingInNoSmokingArea || spittingOrRelieving || defacingOrPosting ||
    excessiveNoise || occupyingGreenSpace || otherDamage

theorem litteringIsProhibited :
    environmentalConductProhibited false false true false false false false = true := rfl

example : environmentalConductProhibited false false false false true false false = true := rfl
example : environmentalConductProhibited false false false false false false false = false := rfl

/- 原文
第十六条　公民应当文明出行,禁止实施下列行为:
（一）驾驶机动车、非机动车不按照交通信号指示行驶，
不主动让行执行紧急任务的警车、消防车、救护车、工程救险车，乱停乱放，占用人行道、消防通道、应急车道；
2.  驾驶机动车随意变道、穿插、超车或者超速行驶；
3.  驾驶机动车以手持方式使用电话，不规范使用灯光和喇叭；
（四）驾驶机动车，行经人行横道时不减速行驶，遇行人正在通过时不停车让行；
（五）驾驶或者乘坐机动车时，向车外抛掷物品；
（六）驾驶非机动车不按道行驶、逆向行驶、超速行驶，违反规定载人载物；
（七）不按交通信号指示通行，随意横穿道路，跨越、倚坐道路隔离设施；
（八）在车行道上拦车、停留、乞讨或者向过往车辆散发小广告、兜售花卉、饰品等物品；
（九）其他违反文明出行的行为。
-/

/- 文明出行禁止行为。按九项分别表示行为符合禁止条件，覆盖车辆通行、让行停车、驾驶操作、车外抛物、非机动车、横穿或隔离设施、车行道活动与其他违反文明出行的行为。 -/
def travelConductProhibited
    (trafficOrYieldViolation unsafeManeuver handheldPhoneOrImproperSignals
      crossingViolation throwingFromMotorVehicle nonmotorVehicleViolation
      pedestrianViolation roadwayActivity otherViolation : Bool) : Bool :=
  throwingFromMotorVehicle || trafficOrYieldViolation || unsafeManeuver ||
    handheldPhoneOrImproperSignals || crossingViolation || nonmotorVehicleViolation ||
    pedestrianViolation || roadwayActivity || otherViolation

theorem throwingObjectsFromMotorVehicleIsProhibited :
    travelConductProhibited false false false false true false false false false = true := rfl

example : travelConductProhibited false false false true false false false false false = true := rfl
example : travelConductProhibited false false false false false false false false false = false := rfl

end LocalLaw.«江西省».«南昌市».«南昌市文明行为促进条例»
