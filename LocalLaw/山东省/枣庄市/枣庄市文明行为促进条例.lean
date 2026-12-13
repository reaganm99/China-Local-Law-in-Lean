import Std

/- 《枣庄市文明行为促进条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市文明行为促进条例»

/- 原文
第九条　公民应当遵守交通文明行为规范：
（一）机动车、非机动车、行人应当按照交通规则通行，主动让行执行紧急任务的警车、消防车、救护车、工程救险车。停放车辆规范有序，不在禁停区域停放车辆，不占用、堵塞、封闭疏散通道、安全出口、消防通道；
（二）驾驶机动车时，应当礼让行人，通过积水路段减速慢行，正确使用远光灯，不以手持方式使用电话，不随意变道、穿插、超车，不违规鸣笛。驾驶人和乘车人不向车外抛撒物品；
（三）驾驶非机动车时，不多人并排行驶，不违反规定进入机动车道、人行道行驶，不违反规定载人、载物，不急转急停、超速、逆行；
（四）行人应当在人行道内行走，不闯红灯，横穿道路时走人行横道或者行人过街设施，不跨越、倚坐道路隔离设施；
（五）乘坐公共交通工具时，应当自觉排队，先下后上，主动为老、弱、病、残、孕等特殊乘客让座，不携带危险物品，不携带和食用散发异味的食物，不影响驾驶员安全驾驶；
（六）出租车驾驶员停靠车辆应当规范有序，保持车内整洁卫生，不得拒载，不得随意涨价；
（七）不在车行道内拦车、停留、乞讨或者实施散发广告、兜售物品等妨碍交通安全的行为；
（八）法律、法规规定的其他交通文明行为规范。
-/

/- 第六项出租车经营规范。出租车驾驶员不得拒载或随意涨价。 -/
def taxiServiceComplies (refusesPassenger arbitrarilyRaisesFare : Bool) : Bool :=
  !(refusesPassenger || arbitrarilyRaisesFare)

theorem taxiServiceCompliesInSpecifiedCase : taxiServiceComplies false false = true := by decide

example : taxiServiceComplies false false = true := by decide
example : taxiServiceComplies true false = false := by decide

/- 原文
第十条　公民应当遵守社区文明行为规范：
（一）邻里之间团结友爱，和睦共处，互相帮助，不干扰他人正常生活，文明处理矛盾纠纷；
（二）不高空抛物，不私接管线，不乱搭乱建，不占用公用空间、绿地，不堵塞消防通道，不堵塞他人车库、储藏室，不占用他人停车位；
（三）不在建筑内的公用走道、楼梯间、安全出口等公共区域停放电动车或者为其充电；
（四）装修房屋时，严格按照规定时间施工，并采取有效措施，减轻、避免噪声、粉尘对周围居民的影响；
（五）法律、法规规定的其他社区文明行为规范。
-/

/- 第四项住宅装修。装修须在规定时间施工并有效减轻或避免噪声、粉尘影响。 -/
def renovationComplies (duringAllowedHours effectiveMitigation : Bool) : Bool :=
  duringAllowedHours && effectiveMitigation

theorem renovationCompliesInSpecifiedCase : renovationComplies true true = true := by decide

example : renovationComplies true true = true := by decide
example : renovationComplies true false = false := by decide

/- 原文
第十九条　鼓励无偿献血和自愿捐献造血干细胞、遗体及器官。
-/

/- 鼓励事项的范围。分别核对无偿献血及自愿捐献造血干细胞、遗体或器官。此处只判断倡导范围，不推导强制义务或实际资格。 -/
inductive CivicDonation where
  | blood | stemCells | body | organs | other

def donationEncouraged (kind : CivicDonation) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .stemCells | .body | .organs => voluntary
  | .other => false

theorem donationChoice (u : Bool) : donationEncouraged .organs u false = false := rfl
example : donationEncouraged .blood true true = true := rfl
example : donationEncouraged .blood false true = false := rfl
example : donationEncouraged .body false true = true := rfl
example : donationEncouraged .other true true = false := rfl

end LocalLaw.«山东省».«枣庄市».«枣庄市文明行为促进条例»
