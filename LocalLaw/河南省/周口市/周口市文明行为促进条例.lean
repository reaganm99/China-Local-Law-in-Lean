import Std

/- 《周口市文明行为促进条例》
周口市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
-/

namespace LocalLaw.«河南省».«周口市».«周口市文明行为促进条例»

/- 原文
第九条　公民应当维护公共秩序，遵守下列规定：
（一）公众场合衣着整洁得体，言行举止符合公共礼仪，文明使用公共设施；
（二）在公共交通工具上使用电子设备时不外放声音；
（三）等待服务或者参加活动时遵守秩序，服从管理；
（四）遇突发事件，服从现场指挥，配合应急处置，不聚集、围观；
（五）法律、法规的其他规定。
-/

/- 第二项。在公共交通工具上使用电子设备时，外放声音违反该项规定。 -/
def playbackViolation (onPublicTransit usingDevice audiblePlayback : Bool) : Bool :=
  onPublicTransit && usingDevice && audiblePlayback

theorem publicTransitPlaybackViolates : playbackViolation true true true = true := rfl

example : playbackViolation true true true = true := rfl
example : playbackViolation true true false = false := rfl
example : playbackViolation false true true = false := rfl

/- 原文
第十条　公民应当文明出行，遵守下列规定：
（一）驾驶机动车辆应当礼让行人，规范使用灯光喇叭，积水路段低速行驶，拥堵路段依次通行，不强行超车、突然变道、急转急停，主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其它有紧急情况的车辆；
（二）驾驶非机动车应当按照交通信号灯指示行驶，不逆向行驶，不长时间并道行驶和追逐嬉戏，不违反规定进入机动车道、人行道；
（三）驾驶机动车辆、非机动车辆，应当按照规定系安全带或者佩戴头盔；不以手持方式使用通讯工具；不超载、超速；不向车外抛洒物品；
（四）公共客运车辆、出租车驾驶员应当遵守职业规范，保持车辆性能良好，整洁卫生，按照规定线路和速度行驶，在规定站点有序停靠和上下乘客，不甩客、不欺客、不拒客，按照规定计价收费；
（五）按照交通信号灯指示通行，在人行道内行走；横过道路时应当快速安全通过人行横道或者过街设施，不低头看手机或者接打电话；不乱穿马路，不跨越道路隔离设施，不在行车道内停留、嬉戏；
（六）不损坏共享交通工具及其相关设施设备，使用后按照指定地点有序停放；
（七）不在行车道内、交通信号灯路口兜售、发放物品或者乞讨；
（八）法律、法规的其他规定。
-/

/- 第六项。共享交通工具与相关设施设备不得损坏，工具使用后应在指定地点有序停放。 -/
def sharedVehicleCompliant (damaged finished designatedPlace orderly : Bool) : Bool :=
  !damaged && (!finished || (designatedPlace && orderly))

theorem sharedVehicleParkingRequired (orderly : Bool) :
    sharedVehicleCompliant false true false orderly = false := by
  cases orderly <;> rfl

example : sharedVehicleCompliant false true true true = true := rfl
example : sharedVehicleCompliant false true true false = false := rfl
example : sharedVehicleCompliant true false false false = false := rfl

/- 原文
第三十八条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
-/

/- 从轻、减轻或不予行政处罚。将是否违反本条例实施不文明行为作为前提，并分别判断主动消除或减轻危害后果和轻微及时纠正且无危害后果。 -/
def noPenalty (violation minor promptCorrection harmful : Bool) : Bool :=
  violation && minor && promptCorrection && !harmful

def mitigationRequired (violation voluntarilyEliminated voluntarilyReduced : Bool) : Bool :=
  violation && (voluntarilyEliminated || voluntarilyReduced)

theorem minorCorrectedHarmlessViolationUnpunished :
    noPenalty true true true false = true := rfl

example : noPenalty true true true false = true := rfl
example : noPenalty true true false false = false := rfl
example : noPenalty true true true true = false := rfl
example : mitigationRequired true false true = true := rfl
example : mitigationRequired true false false = false := rfl

end LocalLaw.«河南省».«周口市».«周口市文明行为促进条例»
