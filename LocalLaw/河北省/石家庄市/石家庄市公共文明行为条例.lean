import Std

/- 《石家庄市公共文明行为条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市公共文明行为条例»

/- 原文
第十条　本市禁止下列不文明行为：
（一）在公共禁烟场所吸烟；
（二）随地吐痰、便溺，乱扔塑料袋、烟蒂、纸屑、饮料罐、口香糖、果皮等废弃物；
（三）在公共场所非法张贴、涂写、刻画及挂置宣传物品，随意发放小广告；
（四）在公共场所任意堆放杂物，私搭乱建，私占、损坏绿地和公共设施；
（五）违规占道经营、沿街摆放；
（六）携带犬只（导盲犬、警用犬等特殊用途的除外）进入公园、广场、商场和乘坐公共交通工具等公共场所，携犬出户不束犬链，不及时清除在公共场所产生的排泄物；
（七）在公共场所大声喧哗；公园、广场等公共场所音响器材音量超标，干扰周围环境；沿街商铺、车辆行驶中高声播放乐曲、广告，损害公共环境；
（八）擅自在公共道路及道路两侧设置停车泊位、车位锁、隔离桩、栏杆及其他影响通行的障碍物；
（九）驾驶机动车拨打接听手持电话、向车外抛掷物品，违反规定使用远光灯、鸣喇叭、变更车道、超速行驶、追逐竞驶;违反规定停放车辆和占用非机动车道、人行道；
（十）驾驶电动自行车逆向行驶、超速行驶，违反规定停放车辆；
（十一）占用消防通道停放车辆；
（十二）行人违反道路通行规定在机动车道上行走或者闯红灯、跨越交通护栏；
（十三）在互联网等媒体上编造、发布和传播虚假、低俗淫秽信息以及损害他人合法权益等违背法律法规、公序良俗的信息；
（十四）酗酒滋事、聚众赌博；
（十五）法律、法规禁止的其他不文明行为。
-/

/- 第六项携犬进入公共场所。禁止携带犬只进入该项所列公共场所，导盲犬等特殊用途犬除外。 -/
def dogEntryProhibited (coveredPublicPlace specialPurposeDog : Bool) : Bool :=
  coveredPublicPlace && !specialPurposeDog

theorem specialPurposeDogExemptFromEntryBan (coveredPublicPlace : Bool) :
    dogEntryProhibited coveredPublicPlace true = false := by
  simp [dogEntryProhibited]

example : dogEntryProhibited true false = true := by decide
example : dogEntryProhibited true true = false := by decide
example : dogEntryProhibited false false = false := by decide

/- 原文
第十九条　县级以上人民政府应当向本级人大常委会报告公共文明行为推进工作情况,县级以上人民代表大会常务委员会应当依法监督本级人民政府公共文明行为推进工作,要充分发挥乡镇、街道、村居等基层组织在公共文明行为推进工作中的作用。
-/

/- 政府向同级人大常委会报告。县级以上人民政府应向本级人大常委会报告公共文明行为推进工作情况。 -/
def progressReportingCompliant (governmentAtOrAboveCounty reportedToSameLevel : Bool) : Bool :=
  !governmentAtOrAboveCounty || reportedToSameLevel

theorem reportToOtherLevelDoesNotSatisfyDuty (reportedToOtherLevel : Bool) :
    (reportedToOtherLevel && progressReportingCompliant true false) = false := by
  simp [progressReportingCompliant]

example : progressReportingCompliant true true = true := by decide
example : progressReportingCompliant true false = false := by decide
example : progressReportingCompliant false false = true := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市公共文明行为条例»
