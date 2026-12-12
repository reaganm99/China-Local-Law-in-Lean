import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第五十八条　公安机关交通管理部门根据检验、鉴定的需要，可以收集与事故有关的证据，扣留事故车辆、嫌疑车辆和机动车驾驶证、行驶证，并妥善保管，检验、鉴定完成后5日内通知当事人领取事故车辆和机动车驾驶证、行驶证。
日数余量 · 「5日内」
-/
def check_3448b42a8954_58 := remaining .day 5
theorem rule_3448b42a8954_58 (used : Nat) :
    (∃ r : Int, check_3448b42a8954_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3448b42a8954_58 .day 4, check_3448b42a8954_58 .day 5, check_3448b42a8954_58 .day 6, check_3448b42a8954_58 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第六十条　因交通事故当事人处于抢救或者昏迷状态等特殊原因，无法收集证据，且现有证据不足以认定案件事实的，经上一级公安机关交通管理部门批准，可以中止交通事故认定时限。中止原因消除后，应当在10日内作出交通事故认定。
日数余量 · 「10日内」
-/
def check_3448b42a8954_60 := remaining .day 10
theorem rule_3448b42a8954_60 (used : Nat) :
    (∃ r : Int, check_3448b42a8954_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3448b42a8954_60 .day 9, check_3448b42a8954_60 .day 10, check_3448b42a8954_60 .day 11, check_3448b42a8954_60 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第六十六条　交通事故当事人具有下列情形之一的，应当认定为交通肇事逃逸行为：
（一）明知发生交通事故，仍驾车逃离事故现场或者为逃避法律责任弃车离开事故现场的；
（二）发生交通事故报案后，不履行现场听候处理义务或者无故弃车离开事故现场，且不向公安机关交通管理部门提供本人所处真实地点和真实身份信息的；
（三）虽将伤者送到医院，但未报案且无故离开医院的，或者给伤者、家属留下假姓名、假地址、假联系方式后离开医院的，或者将伤者送往医院报案后不履行听候处理义务的；
（四）未经协商或者协商未达成一致，肇事方未留下本人真实信息强行离开现场的；
（五）法律、法规规定为交通肇事逃逸的其他情形。
任一情形 · 「交通事故当事人具有下列情形之一的，应当认定为交通肇事逃逸行为：」
-/
def check_3448b42a8954_66 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3448b42a8954_66 (x1 x2 x3 x4 x5 : Bool) :
    check_3448b42a8954_66 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3448b42a8954_66, and_assoc]
example : (check_3448b42a8954_66 false false false false false, check_3448b42a8954_66 false false false false true, check_3448b42a8954_66 true false false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第六十九条　公安机关交通管理部门对交通技术监控设备记录的违法行为确认后，应当在3日内向社会公众提供查询。并积极创造条件，根据车辆管理所登记的联系方式通过发送手机信息或者电子邮件及时通知车辆所有人。
发生交通事故或者交通阻塞，公安机关交通管理部门应当及时赶赴现场，进行现场处置和疏导，并及时发布交通信息，保障交通畅通。
日数余量 · 「3日内」
-/
def check_3448b42a8954_69 := remaining .day 3
theorem rule_3448b42a8954_69 (used : Nat) :
    (∃ r : Int, check_3448b42a8954_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3448b42a8954_69 .day 2, check_3448b42a8954_69 .day 3, check_3448b42a8954_69 .day 4, check_3448b42a8954_69 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十二条　有下列行为之一，经教育后改正的，给予行为人口头警告处罚：
（一）外地驾驶人因道路不熟悉驾车驶入禁止通行道路的；
（二）机动车驾驶室前后窗范围内悬挂、放置妨碍驾驶人视线物品的；
（三）机动车行驶时没有关好车门、车厢的；
（四）乘坐两轮摩托车不正向骑坐的；
（五）高速公路以外的道路上机动车驾驶人违反临时停车规定，但未离开驾驶座经教育后立即驶离的，以及机动车在小巷、社区临时停放不妨碍通行的；
（六）非机动车不按规定载物，对行车安全影响不大的；
（七）行人不按照交通信号指示通行的；
（八）其他轻微交通安全违法行为，未影响交通安全、通行的。
任一情形 · 「有下列行为之一，经教育后改正的，给予行为人口头警告处罚：」
-/
def check_3448b42a8954_72 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3448b42a8954_72 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3448b42a8954_72 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3448b42a8954_72, and_assoc]
example : (check_3448b42a8954_72 false false false false false false false false, check_3448b42a8954_72 false false false false false false false true, check_3448b42a8954_72 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十三条　行人翻越交通隔离设施，在车行道溜冰、使用滑板、坐卧、停留、嬉闹以及兜售、发送物品、广告或者乞讨，处警告或者5元以上50元以下罚款。
罚款区间 · 「5元以上50元以下罚款」
-/
def check_3448b42a8954_73 := inBand 500 5000
theorem rule_3448b42a8954_73 (fen : Nat) :
    check_3448b42a8954_73 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_3448b42a8954_73 499, check_3448b42a8954_73 500, check_3448b42a8954_73 5000, check_3448b42a8954_73 5001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十四条　驾驶非机动车有下列行为之一的，处警告或者5元以上50元以下罚款：
（一）逆向行驶的；
（二）醉酒驾驶的；
（三）违反规定载人或者行驶时速超过15公里的；
（四）进入高速公路的；
（五）横过机动车道时不下车推行的；
（六）非下肢残疾人驾驶残疾人机动轮椅车的；
（七）自行车、三轮车加装动力装置的。
违反第二项规定醉酒驾驶电动自行车的，处200元以上500元以下罚款。
罚款区间 · 「5元以上50元以下罚款」
-/
def check_3448b42a8954_74 := inBand 500 5000
theorem rule_3448b42a8954_74 (fen : Nat) :
    check_3448b42a8954_74 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_3448b42a8954_74 499, check_3448b42a8954_74 500, check_3448b42a8954_74 5000, check_3448b42a8954_74 5001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十五条　驾驶机动车有下列行为之一的，处警告或者20元以上50元以下罚款：
（一）不避让正在作业的道路养护车、工程作业车的；
（二）不按规定鸣喇叭示意，或者在禁止鸣喇叭的区域、路段鸣喇叭的；
（三）行经漫水路或者漫水桥时未低速通过的；
（四）在没有划分机动车道、非机动车道和人行道的道路上行驶，不在道路中间通行的；
（五）违反警告标志、标线指示行车的；
（六）未粘贴放置检验合格标志、保险标志，或者未携带行驶证、驾驶证的；
（七）违反停放或者临时停车规定，妨碍其他车辆、行人通行，驾驶人不在现场的；
（八）驾驶人或者乘坐人员未按规定使用安全带的。
任一情形 · 「驾驶机动车有下列行为之一的，处警告或者20元以上50元以下罚款：」
-/
def check_3448b42a8954_75 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3448b42a8954_75 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3448b42a8954_75 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3448b42a8954_75, and_assoc]
example : (check_3448b42a8954_75 false false false false false false false false, check_3448b42a8954_75 false false false false false false false true, check_3448b42a8954_75 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十六条　驾驶机动车有下列行为之一的，处警告或者50元以上100元以下罚款：
（一）违反依次交替通行规定或者让行规定的；
（二）在划分机动车道、非机动车道和人行道的道路上违反规定行驶的；
（三）在划设专用车道的道路上，违反规定使用专用车道的；
（四）遇前方机动车停车排队等候或者缓慢行驶时，在人行横道、网状线区域内停车等候的；
（五）在单位院内、居民居住区内不低速行驶、避让行人的；
（六）违反规定会车或者倒车的；
（七）违反规定通行路口的；
（八）行经铁路道口或者渡口，违反规定通行的；
（九）违反规定牵引机动车的；
（十）未按规定喷涂标识、放大牌号的；
（十一）违反规定在车身玻璃部位喷涂、粘贴广告和标识的；
（十二）违反规定使用灯光、警报器、标志灯具的；
（十三）道路养护施工作业的车辆和机械，作业时未开启示警灯和危险报警闪光灯的；
（十四）拖拉机违反规定载人的；
（十五）拖拉机驶入禁止通行的道路，或者牵引多辆挂车的；
（十六）摩托车驾驶人或者乘坐人员未按规定戴安全头盔的。
罚款区间 · 「50元以上100元以下罚款」
-/
def check_3448b42a8954_76 := inBand 5000 10000
theorem rule_3448b42a8954_76 (fen : Nat) :
    check_3448b42a8954_76 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_3448b42a8954_76 4999, check_3448b42a8954_76 5000, check_3448b42a8954_76 10000, check_3448b42a8954_76 10001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十七条　驾驶机动车有下列行为之一的，处警告或者100元以上150元以下罚款：
（一）载货长度、宽度、高度超过规定的；
（二）载物行驶时遗洒、飘散载运物的；
（三）未经批准运载影响交通安全的超限不可解体物品，不按规定的时间、路线、速度行驶的，或者未悬挂明显标志的；
（四）遇前方停车排队等候或者缓慢行驶时，不依次等候，从前方车辆两侧穿插或者超越行驶的；
（五）有拨打、接听手持电话或者查看、发送手机信息，观看影像资料、吸烟、赤足和穿拖鞋等行为的；
（六）违反规定牵引挂车的；
（七）不避让盲人的；
（八）驾驶摩托车手离车把或者在车把上悬挂物品的；
（九）不按规定驶入导向车道的。
任一情形 · 「驾驶机动车有下列行为之一的，处警告或者100元以上150元以下罚款：」
-/
def check_3448b42a8954_77 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3448b42a8954_77 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3448b42a8954_77 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3448b42a8954_77, and_assoc]
example : (check_3448b42a8954_77 false false false false false false false false false, check_3448b42a8954_77 false false false false false false false false true, check_3448b42a8954_77 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十八条　驾驶机动车有下列行为之一的，处警告或者150元以上200元以下罚款：
（一）不按规定车道行驶或者一次连续变更2条以上车道的；
（二）违反规定掉头或者超车的；
（三）逆向行驶或者下陡坡时熄火、空挡滑行的；
（四）行经人行横道未减速行驶或者遇行人正在通过人行横道时未停车让行的；
（五）行经没有交通信号的道路遇行人横过道路未避让的；
（六）不按交通信号灯规定通行的；
（七）不按规定避让执行紧急任务的警车、消防车、救护车、工程救险车的；
（八）非客运车辆载人超过核定人数的；
（九）违反禁令标志、禁止标线指示的；
（十）在机动车道与非机动车道、人行道之间有隔离设施的路段停车的；
（十一）在交叉路口、铁道路口、急弯路、宽度不足4米的窄路、桥梁、陡坡、隧道以及公共汽车站、急救站门前停车的；
（十二）在县级以上人民政府发布的禁止停车的重点区域、重点路段停车的；
（十三）驾驶证丢失、损毁仍驾驶机动车的；
（十四）交通事故发生后，不服从交通警察指挥，造成交通阻塞的；
（十五）违反规定运载危险物品的；
（十六）不将可以移动的故障车辆移到不妨碍交通的地方停放的；
（十七）连续驾驶超过4小时未停车休息，或者停车休息时间少于20分钟的；
（十八）在道路上发生故障或交通事故后，不按规定使用灯光或者设置警告标志的；
（十九）未悬挂或者不按规定悬挂机动车号牌，以及故意遮挡、污损号牌的；
（二十）其他机动车喷涂警车、消防车、救护车、工程救险车专用或者与其相类似的标志图案的；
（二十一）服用国家管制的精神药品或者麻醉药品，或者过度疲劳的；
（二十二）在机动车上喷涂、粘贴影响交通技术监控信息接收材料的；
（二十三）违反规定拖曳故障车、事故车的；
（二十四）擅自改变机动车已登记的结构、构造或者特征的；
（二十五）持军队、武警驾驶证驾驶地方机动车的；
（二十六）实习期内违反规定驾驶机动车的；
（二十七）实习期内驾驶机动车未在最右侧车道行驶的。
罚款区间 · 「150元以上200元以下罚款」
-/
def check_3448b42a8954_78 := inBand 15000 20000
theorem rule_3448b42a8954_78 (fen : Nat) :
    check_3448b42a8954_78 fen = true ↔ 15000 ≤ fen ∧ fen - 15000 ≤ 5000 :=
  offset_iff 15000 20000 fen (by decide)
example : (check_3448b42a8954_78 14999, check_3448b42a8954_78 15000, check_3448b42a8954_78 20000, check_3448b42a8954_78 20001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第七十九条　驾驶机动车有下列违反高速公路通行规定行为之一的，处100元以上200元以下罚款：
（一）从匝道驶入或者驶离高速公路不按规定使用灯光的；
（二）从匝道驶入高速公路妨碍正常行驶车辆的；
（三）在匝道、加速车道或者减速车道上超车的；
（四）非紧急情况时在应急车道上行驶或者停车的；
（五）禁止进入高速公路的机动车进入高速公路的；
（六）发生故障，驾驶人没有组织车上人员迅速转移到右侧路肩上或者应急车道内的；
（七）发生故障，不按规定使用危险报警闪光灯或者设置警告标志的；
（八）违反规定拖曳故障车、事故车的；
（九）在正常情况下以低于规定的最低时速行驶的；
（十）在低能见度气象条件下不按规定行驶的；
（十一）倒车、逆行、穿越中央分隔带掉头或者在车道内停车的；
（十二）试车、学习驾驶，或者上下乘客、装卸货物的；
（十三）在路肩上行驶，或者骑、轧车行道分界线的；
（十四）通过施工作业路段，不按规定速度行驶的；
（十五）载货汽车车厢载人的；
（十六）两轮摩托车载人的。
罚款区间 · 「100元以上200元以下罚款」
-/
def check_3448b42a8954_79 := inBand 10000 20000
theorem rule_3448b42a8954_79 (fen : Nat) :
    check_3448b42a8954_79 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3448b42a8954_79 9999, check_3448b42a8954_79 10000, check_3448b42a8954_79 20000, check_3448b42a8954_79 20001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第八十条　机动车有下列情形之一的，对机动车所有人或者驾驶人处100元以上200元以下罚款：
（一）不按规定时限申请注册登记的；
（二）不按规定时限参加机动车安全技术检验的，或者不按规定时限申领机动车检测合格标志的；
（三）不按规定申请转移登记的；
（四）不按规定申请车辆变更登记的。
任一情形 · 「机动车有下列情形之一的，对机动车所有人或者驾驶人处100元以上200元以下罚款：」
-/
def check_3448b42a8954_80 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3448b42a8954_80 (x1 x2 x3 x4 : Bool) :
    check_3448b42a8954_80 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3448b42a8954_80, and_assoc]
example : (check_3448b42a8954_80 false false false false, check_3448b42a8954_80 false false false true, check_3448b42a8954_80 true false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第八十一条　中国机动车驾驶人未按规定办理相关手续驾驶临时入境的外国籍机动车的，处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_3448b42a8954_81 := inBand 10000 50000
theorem rule_3448b42a8954_81 (fen : Nat) :
    check_3448b42a8954_81 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_3448b42a8954_81 9999, check_3448b42a8954_81 10000, check_3448b42a8954_81 50000, check_3448b42a8954_81 50001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第八十二条　机动车教练员在教练过程中违反有关规定的，处100元以上200元以下罚款。
罚款区间 · 「100元以上200元以下罚款」
-/
def check_3448b42a8954_82 := inBand 10000 20000
theorem rule_3448b42a8954_82 (fen : Nat) :
    check_3448b42a8954_82 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3448b42a8954_82 9999, check_3448b42a8954_82 10000, check_3448b42a8954_82 20000, check_3448b42a8954_82 20001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第八十六条　有下列行为之一的，按照以下规定处罚：
（一）非法安装警报器、标志灯具的，处1000元罚款；
（二）未取得机动车驾驶证，驾驶营运机动车的，处2000元罚款；驾驶摩托车的，处200元以上500元以下罚款；驾驶除摩托车以外的非营运机动车的，处500元以上1000元以下罚款；
（三）机动车驾驶证被吊销期间，驾驶营运机动车的，处2000元罚款；驾驶摩托车的，处200元以上400元以下罚款；驾驶除摩托车以外的非营运机动车的，处400元以上800元以下罚款；
（四）机动车驾驶证被暂扣或者公告停止使用期间，驾驶营运机动车的，处1000元罚款；驾驶摩托车的，处200元罚款；驾驶除摩托车以外的非营运机动车的，处300元以上400元以下罚款；
（五）将机动车交由未取得机动车驾驶证或者驾驶证被吊销、暂扣的人员驾驶的，处500元以上1000元以下罚款；
（六）造成交通事故后逃逸，尚不构成犯罪的，对非机动车驾驶人处500元以上1000以下罚款，对机动车驾驶人处1000元以上2000元以下罚款；
（七）强迫机动车驾驶人违反道路交通安全法律、法规及安全要求驾驶机动车，造成交通事故，尚不构成犯罪的，处1000元以上2000元以下罚款；
（八）违反交通管制的规定强行通行、不听劝阻的，对行人或者非机动车驾驶人处200元罚款，对机动车驾驶人处500元以上1000元以下罚款；
（九）故意损毁、移动、涂改交通安全设施，造成危害后果，尚不构成犯罪的，处500元以上1000元以下罚款；
（十）非法拦截扣留机动车，不听劝阻，造成交通严重阻塞或者较大财产损失的，处500元以上1000元以下罚款；
（十一）驾驶机动车与驾驶证载明的准驾车型不相符合的，处300元以上500元以下罚款；
（十二）驾驶证超过有效期后仍驾驶机动车的，处200元以上400元以下罚款；
（十三）机动车驾驶人驾驶机动车在道路上追逐竞驶未构成犯罪的，处1000元以上2000元以下罚款；
（十四）单位或者个人未经批准组织、参与道路赛车的，对组织者或者参与者处1000元以上2000元以下罚款。
行为人有前款第一项情形的，由公安机关交通管理部门强制拆除，予以收缴；有第二项至第四项、第六项至第十二项情形之一的，可以依法并处15日以下拘留。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_3448b42a8954_86 := inBand 20000 50000
theorem rule_3448b42a8954_86 (fen : Nat) :
    check_3448b42a8954_86 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3448b42a8954_86 19999, check_3448b42a8954_86 20000, check_3448b42a8954_86 50000, check_3448b42a8954_86 50001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第八十七条　驾驶拼装的机动车或者已达到报废标准的机动车上道路行驶的，予以收缴，强制报废，处1000元以上2000元以下罚款，并处吊销机动车驾驶证。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_3448b42a8954_87 := inBand 100000 200000
theorem rule_3448b42a8954_87 (fen : Nat) :
    check_3448b42a8954_87 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_3448b42a8954_87 99999, check_3448b42a8954_87 100000, check_3448b42a8954_87 200000, check_3448b42a8954_87 200001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第八十八条　在道路两侧及隔离带上种植植物、设置广告牌或者管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处500元以上1000元以下罚款，并强制排除妨碍，所需费用由行为人负担。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_3448b42a8954_88 := inBand 50000 100000
theorem rule_3448b42a8954_88 (fen : Nat) :
    check_3448b42a8954_88 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3448b42a8954_88 49999, check_3448b42a8954_88 50000, check_3448b42a8954_88 100000, check_3448b42a8954_88 100001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第九十条　驾驶非机动车有下列情形之一的，处200元以上500元以下罚款，并可以扣留非机动车：
（一）应当注册登记的非机动车，不按规定时限申请注册登记的；
（二）伪造、变造或者使用伪造、变造的非机动车号牌、行驶证或者使用其他非机动车的号牌、行驶证的；
（三）改变已登记的非机动车电动机号码、车身号码的；
（四）驾驶拼装、擅自改装或者已达到报废标准的非机动车严重影响道路交通安全的。
任一情形 · 「驾驶非机动车有下列情形之一的，处200元以上500元以下罚款，并可以扣留非机动车：」
-/
def check_3448b42a8954_90 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3448b42a8954_90 (x1 x2 x3 x4 : Bool) :
    check_3448b42a8954_90 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3448b42a8954_90, and_assoc]
example : (check_3448b42a8954_90 false false false false, check_3448b42a8954_90 false false false true, check_3448b42a8954_90 true false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第九十一条　违反规定阻碍交通事故车辆撤离现场，影响道路交通安全，妨碍其他车辆、行人通行的，处200元以上800元以下罚款。
罚款区间 · 「200元以上800元以下罚款」
-/
def check_3448b42a8954_91 := inBand 20000 80000
theorem rule_3448b42a8954_91 (fen : Nat) :
    check_3448b42a8954_91 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 60000 :=
  offset_iff 20000 80000 fen (by decide)
example : (check_3448b42a8954_91 19999, check_3448b42a8954_91 20000, check_3448b42a8954_91 80000, check_3448b42a8954_91 80001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第九十二条　未按照规定征得公安机关交通管理部门同意，或者未在公安机关交通管理部门同意范围内施工的，公安机关交通管理部门可以责令道路施工作业单位停止违法行为，迅速恢复交通，并依法给予1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_3448b42a8954_92 := inBand 100000 500000
theorem rule_3448b42a8954_92 (fen : Nat) :
    check_3448b42a8954_92 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3448b42a8954_92 99999, check_3448b42a8954_92 100000, check_3448b42a8954_92 500000, check_3448b42a8954_92 500001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第九十七条　发生重特大道路交通安全事故，有下列情形之一的，由其主管部门对直接管理责任人依法给予处分：
（一）作出违反规定的条件、程序许可决定或者发放牌证、许可证的；
（二）没有按照规定实施安全检查的；
（三）对严重交通违法行为只处罚不纠正的；
（四）对存在的重大交通安全隐患，没有及时报告或者未及时整改的；
（五）有其他失职、渎职行为，尚不构成犯罪的。
任一情形 · 「发生重特大道路交通安全事故，有下列情形之一的，由其主管部门对直接管理责任人依法给予处分：」
-/
def check_3448b42a8954_97 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3448b42a8954_97 (x1 x2 x3 x4 x5 : Bool) :
    check_3448b42a8954_97 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3448b42a8954_97, and_assoc]
example : (check_3448b42a8954_97 false false false false false, check_3448b42a8954_97 false false false false true, check_3448b42a8954_97 true false false false false) =
    (false, true, true) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第二十条　开行农村客运班车的线路应当具备下列条件：
（一）行驶道路经验收合格；
（二）客运班线的起讫点应当设置客运站或者有固定发车点。
全部条件 · 「开行农村客运班车的线路应当具备下列条件：」
-/
def check_6110da471c08_20 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_6110da471c08_20 (x1 x2 : Bool) :
    check_6110da471c08_20 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_6110da471c08_20]
example : (check_6110da471c08_20 true true, check_6110da471c08_20 true false, check_6110da471c08_20 false true) =
    (true, false, false) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第二十一条　客运经营者和从业人员不得有下列行为：
（一）擅自变更运行线路、发车站点、日发班次、发车时间和营运车辆；
（二）堵站罢运；
（三）坑骗旅客；
（四）非因不可抗力拒载旅客；
（五）城市内站外揽客；
（六）擅自加价、恶意压价；
（七）运行中擅自变更车辆或者将旅客交他人承运；
（八）变更车辆或者将旅客交他人承运重复收费；
（九）降低车辆类型等级未向旅客退还相应票款；
（十）客运经营者转让客运线路经营权；
（十一）从业人员以转让客运车辆或者客运线路承包合同为名，倒卖客运线路经营权。
禁止行为 · 「客运经营者和从业人员不得有下列行为：」
-/
def check_6110da471c08_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_6110da471c08_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_6110da471c08_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_6110da471c08_21, and_assoc]
example : (check_6110da471c08_21 false false false false false false false false false false false, check_6110da471c08_21 false false false false false false false false false false true, check_6110da471c08_21 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第三十八条　从事危险货物运输车辆维修的经营者应当具备下列条件：
（一）符合从事汽车整车修理、总成修理、二级维护的国家标准；
（二）有与其作业内容相适应的专用维修车间和设备、设施，并设置明显的指示性标志；
（三）有相应的安全管理人员；
（四）有齐全的安全操作规程。
全部条件 · 「从事危险货物运输车辆维修的经营者应当具备下列条件：」
-/
def check_6110da471c08_38 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6110da471c08_38 (x1 x2 x3 x4 : Bool) :
    check_6110da471c08_38 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6110da471c08_38, and_assoc]
example : (check_6110da471c08_38 true true true true, check_6110da471c08_38 true true true false, check_6110da471c08_38 false true true true) =
    (true, false, false) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第四十条　机动车维修经营者不得有下列行为：
（一）采取非法或者不正当手段招揽业务；
（二）非以维修为目的使用送修车辆；
（三）占道或者占用公共场所进行维修作业；
（四）擅自改装、拼装机动车；
（五）承修报废机动车；
（六）为机动车打刻发动机或者车架号（车辆识别代号）；
（七）使用报废或者其他质量不符合标准的车辆总成、配件修理车辆。
禁止行为 · 「机动车维修经营者不得有下列行为：」
-/
def check_6110da471c08_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6110da471c08_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6110da471c08_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6110da471c08_40, and_assoc]
example : (check_6110da471c08_40 false false false false false false false, check_6110da471c08_40 false false false false false false true, check_6110da471c08_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构处50元以上500元以下罚款：
（一）客货运输经营者未对其使用车辆建立车辆技术档案，经县级以上道路运输管理机构责令限期改正，逾期不改的；
（二）经营性道路客货运输驾驶员不按照规定携带从业资格证的；
（三）客运经营者违反本条例第十八条第二款规定的；
（四）国际道路运输经营者运输车辆不按照规定标明国籍识别标志、携带国际汽车运输行车许可证的；
（五）教练员不按照规定携带教练车证的；
（六）教练员未使用教练车进行教练，脱岗、疲劳教练，教练车超载或者搭乘与教学无关人员的；
（七）机动车维修经营者未按照规定建立维修档案、做好维修记录，经县级以上道路运输管理机构责令改正，逾期不改的。
对前款第四项行为的罚款，可以由口岸国际道路运输管理机构作出。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_6110da471c08_45 := inBand 5000 50000
theorem rule_6110da471c08_45 (fen : Nat) :
    check_6110da471c08_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6110da471c08_45 4999, check_6110da471c08_45 5000, check_6110da471c08_45 50000, check_6110da471c08_45 50001) =
    (false, true, true, false) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第四十六条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构处1000元以上3000元以下罚款；有违法所得的，没收违法所得：
（一）伪造、涂改道路运输证件或者标志、标识的；
（二）道路运输经营者、道路运输相关业务经营者不按照本条例第九条规定制定相关应急预案，经县级以上道路运输管理机构责令限期改正，逾期不改的；
（三）客货运输经营者未按照规定安装和使用卫星定位车载终端的；
（四）包车客运经营者不按照规定对客运车辆进行发车前安全检查的；
（五）营运客货车辆不按照规定参加年审的；
（六）营运客车和危险货物运输车辆不按照规定到具备相应维修条件的维修企业进行日常维修的；
（七）营运客车、危险货物运输车辆未按照规定悬挂、放置、张贴统一式样标志、标牌的；
（八）托运人委托无道路危险货物运输资质的经营者承运危险货物的；
（九）无相应从业资格证的人员从事危险货物运输的；
（十）教练员在工作中饮酒，服用国家管制的精神药品、麻醉药品的；
（十一）机动车维修经营者违法占道或者未经批准占用公共场所进行维修作业的；
（十二）客运站经营者不按照规定售票的；
（十三）客运站经营者不执行客票退票有关规定的；
（十四）客运经营者及从业人员坑骗旅客、非法拒载、站外揽客、途中甩客、擅自加价、恶意压价、堵站罢运的；
（十五）客运经营者及从业人员降低车辆类型等级未向旅客退还相应票款的；
（十六）包车客运经营者沿途或者回程擅自揽客的；
（十七）班车客运经营者擅自停止班车运输或者擅自改变许可内容的；
（十八）货运经营者违反本条例第二十四条规定运输危险货物或者普通货物的；
（十九）国际道路运输经营者不按照批准的国际道路运输线路、站点、班次运输或者未经原许可机关同意终止国际道路旅客运输经营的；
（二十）机动车驾驶员培训机构不按照规定填写驾驶培训记录或者不按照规定核发结业证的；
（二十一）机动车驾驶员培训机构不按照规定给教练车安装培训学时里程记录仪的；
（二十二）教练车不按照规定参加年审的；
（二十三）教练车未按照规定悬挂、张贴统一式样标志的；
（二十四）客运站经营者违反规定向进站经营者收取费用的；
（二十五）客运站经营者允许进站客车私自揽客或者改变日发班次、发车时间的；
（二十六）伪造、倒卖、转借机动车维修合格证的。
有前款第十四项至第二十六项的行为，情节严重的，由原许可机关吊销其经营许可；有前款第一项、第二十六项行为的，由县级以上道路运输管理机构收缴有关证件、标志、标识和维修合格证；对前款第十九项行为的罚款，可以由口岸国际道路运输管理机构作出。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_6110da471c08_46 := inBand 100000 300000
theorem rule_6110da471c08_46 (fen : Nat) :
    check_6110da471c08_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_6110da471c08_46 99999, check_6110da471c08_46 100000, check_6110da471c08_46 300000, check_6110da471c08_46 300001) =
    (false, true, true, false) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第四十七条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构处1000元以上5000元以下罚款；有违法所得的，没收违法所得；情节严重的，由原许可机关吊销其经营许可：
（一）道路运输经营者、道路运输相关业务经营者聘用未取得相应从业资格证的人员从事相关活动的；
（二）客运经营者从事包车营运时，其起讫地均不在车籍所在地的；
（三）客货运输经营者使用无道路运输证的车辆从事营运的；
（四）客货运输经营者的营运客货车辆不按照规定进行技术等级评定、二级维护和检测的；
（五）教练车无教练车证的；
（六）教练车、租赁车辆不按照规定进行技术等级评定、二级维护和检测的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_6110da471c08_47 := inBand 100000 500000
theorem rule_6110da471c08_47 (fen : Nat) :
    check_6110da471c08_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6110da471c08_47 99999, check_6110da471c08_47 100000, check_6110da471c08_47 500000, check_6110da471c08_47 500001) =
    (false, true, true, false) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第十七条　新设立的机关、企业、事业等单位和新建的居民住宅区，应当由单位或者居民住宅区的物业管理服务机构到当地邮政企业或者其分支机构办理邮件投递登记手续。
具备下列条件的，邮政企业应当予以登记，并自登记之日起7日内安排投递：
（一）具备邮政车辆和邮政服务人员的通行条件；
（二）有统一编制的门牌号码；
（三）已设置接收邮件的信报箱或者接收邮件的场所；
（四）按规定需要办理中外文名称登记，已办妥登记手续。
暂不具备投递条件的用户，邮政企业应当将邮件投递至与用户商定的邮件代收点或者信报箱。
日数余量 · 「自登记之日起7日内」
-/
def check_5332dcce0624_17 := remaining .day 7
theorem rule_5332dcce0624_17 (used : Nat) :
    (∃ r : Int, check_5332dcce0624_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5332dcce0624_17 .day 6, check_5332dcce0624_17 .day 7, check_5332dcce0624_17 .day 8, check_5332dcce0624_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第二十一条　邮政企业及其从业人员不得有下列行为：
（一）违反国家规定，收寄禁止寄递或者限制寄递的物品；
（二）冒领、私拆、隐匿、毁弃、盗窃、扣留邮件；
（三）盗窃、冒领、挪用、截留用户汇款；
（四）故意延误投递邮件，延付用户汇款；
（五）泄漏国家秘密、商业秘密和用户个人信息；
（六）擅自停止或者无故拖延、拒绝办理邮政普遍服务和特殊服务业务；
（七）擅自变更政府定价的邮政业务收费标准或者增加收费项目；
（八）强迫、欺骗用户使用邮政业务、邮件包装箱等邮政用品或者邮政延伸服务项目，搭售邮品及其他商品；
（九）转让、出借、出租邮政专用标志、邮政专用车辆、邮政专用品。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_5332dcce0624_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5332dcce0624_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5332dcce0624_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5332dcce0624_21, and_assoc]
example : (check_5332dcce0624_21 false false false false false false false false false, check_5332dcce0624_21 false false false false false false false false true, check_5332dcce0624_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第三十条　快递企业及其从业人员不得有下列行为：
（一）经营国家规定由邮政企业专营的信件和国家机关公文寄递业务；
（二）违反国家规定，收寄禁止寄递或者限制寄递的物品；
（三）冒领、私拆、隐匿、毁弃、盗窃、扣留快件；
（四）故意延误投递快件；
（五）泄露国家秘密、商业秘密和用户个人信息；
（六）擅自停止办理快递业务；
（七）出借、出租带有快递专用标志的专用车辆、专用标识。
禁止行为 · 「快递企业及其从业人员不得有下列行为：」
-/
def check_5332dcce0624_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5332dcce0624_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5332dcce0624_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5332dcce0624_30, and_assoc]
example : (check_5332dcce0624_30 false false false false false false false, check_5332dcce0624_30 false false false false false false true, check_5332dcce0624_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第四十五条　邮政企业违反本条例规定，有下列行为之一的，由邮政管理机构责令改正；情节严重的，处2000元以上1万元以下罚款；对直接负责的主管人员和其他直接责任人员给予处分：
（一）强迫、欺骗用户使用邮政业务、邮件包装箱等邮政用品或者邮政延伸服务项目，搭售邮品及其他商品的；
（二）将自办邮政营业网点改为代办网点降低邮政普遍服务标准或者未向邮政管理机构备案的。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_5332dcce0624_45 := inBand 200000 1000000
theorem rule_5332dcce0624_45 (fen : Nat) :
    check_5332dcce0624_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5332dcce0624_45 199999, check_5332dcce0624_45 200000, check_5332dcce0624_45 1000000, check_5332dcce0624_45 1000001) =
    (false, true, true, false) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第四十七条　快递企业违反本条例规定，故意延误投递快件，出借、出租带有快递专用标志的专用车辆、专用标识的，由邮政管理机构责令改正，可以并处200元以上2000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_5332dcce0624_47 := inBand 20000 200000
theorem rule_5332dcce0624_47 (fen : Nat) :
    check_5332dcce0624_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5332dcce0624_47 19999, check_5332dcce0624_47 20000, check_5332dcce0624_47 200000, check_5332dcce0624_47 200001) =
    (false, true, true, false) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第四十八条　邮政企业、快递企业违反本条例规定，未按照规定报送相关材料的，由邮政管理机构责令限期改正；逾期不改正的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_5332dcce0624_48 := inBand 200000 1000000
theorem rule_5332dcce0624_48 (fen : Nat) :
    check_5332dcce0624_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5332dcce0624_48 199999, check_5332dcce0624_48 200000, check_5332dcce0624_48 1000000, check_5332dcce0624_48 1000001) =
    (false, true, true, false) := by decide

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文
第十五条　入湖河道管控范围内禁止下列行为：
（一）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物；
（二）擅自填堵、覆盖、围垦入湖河道；
（三）爆破、取土、采砂、采石，未经许可采矿；
（四）倾倒、填埋、堆放、弃置、存贮、处理固体废弃物和其他污染物；
（五）随意倾倒、堆放、填埋废弃菜叶、秸秆等农业废弃物；
（六）畜禽规模养殖；
（七）在入湖河道清洗车辆、宠物、畜禽和其他可能污染水体的物品；
（八）围堰、网箱、围栏（网）养殖；
（九）使用禁用的渔具、捕捞方法和不符合规定的网具捕捞或者在禁渔区、禁渔期进行捕捞；
（十）在入湖河道开放水域养殖、投放外来物种或者其他非本地物种种质资源；
（十一）其他妨碍行洪、污染环境或者破坏生态的行为。
禁止行为 · 「入湖河道管控范围内禁止下列行为：」
-/
def check_4579c6346962_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4579c6346962_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4579c6346962_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4579c6346962_15, and_assoc]
example : (check_4579c6346962_15 false false false false false false false false false false false, check_4579c6346962_15 false false false false false false false false false false true, check_4579c6346962_15 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文
第二十七条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_e51433ff7a1e_27 := reached 20260815
theorem rule_e51433ff7a1e_27 (d : Nat) (h : check_e51433ff7a1e_27 d) (later : Nat) (le : d ≤ later) :
    check_e51433ff7a1e_27 later := reached_later h le
example : ¬ check_e51433ff7a1e_27 20260814 ∧ check_e51433ff7a1e_27 20260815 := by
  unfold check_e51433ff7a1e_27 reached
  decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第二十四条　林木所有人或者管理人应当加强林木的定期修剪、管理和维护，防止因林木自然生长或者倒伏后侵入铁路线路区域、铁路封闭区域和铁路电力设施保护区。
铁路运输企业发现林木可能影响铁路安全的，应当告知所有人或者管理人依法及时处理。所有人或者管理人怠于处理的，铁路运输企业应当及时报告有关部门协调处理。发生倾斜、倒伏等危及铁路安全的，铁路运输企业可以采取修剪、砍伐或者其他必要的处理措施，并在采取措施之日起30日内向有关部门报告，补办相关手续，修剪、砍伐费用按照有关规定承担。
日数余量 · 「30日内」
-/
def check_89d26a5e34bd_24 := remaining .day 30
theorem rule_89d26a5e34bd_24 (used : Nat) :
    (∃ r : Int, check_89d26a5e34bd_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_89d26a5e34bd_24 .day 29, check_89d26a5e34bd_24 .day 30, check_89d26a5e34bd_24 .day 31, check_89d26a5e34bd_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第四十五条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_89d26a5e34bd_45 := reached 20261101
theorem rule_89d26a5e34bd_45 (d : Nat) (h : check_89d26a5e34bd_45 d) (later : Nat) (le : d ≤ later) :
    check_89d26a5e34bd_45 later := reached_later h le
example : ¬ check_89d26a5e34bd_45 20261031 ∧ check_89d26a5e34bd_45 20261101 := by
  unfold check_89d26a5e34bd_45 reached
  decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第二十三条　在生态保护缓冲区内的区域以及绿色发展区主要入湖河道两侧20米各水平外延50米以内的区域，禁止下列行为：
（一）新建、改建、扩建工业项目；
（二）新建、改建、扩建商品住宅、宾馆、酒店等商业性质的开发项目，新建房屋开展民宿；
（三）新建、改建、扩建移民搬迁安置项目、农村居民回迁安置项目；
（四）新建、改建、扩建排污口；
（五）新建、改建、扩建陵园、墓地；
（六）爆破、采矿、采石、取土、挖砂；
（七）畜禽规模养殖、放牧；
（八）绿色发展区禁止的行为。
禁止行为 · 「在生态保护缓冲区内的区域以及绿色发展区主要入湖河道两侧20米各水平外延50米以内的区域，禁止下列行为：」
-/
def check_a6c1c93fcfac_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a6c1c93fcfac_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a6c1c93fcfac_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a6c1c93fcfac_23, and_assoc]
example : (check_a6c1c93fcfac_23 false false false false false false false false, check_a6c1c93fcfac_23 false false false false false false false true, check_a6c1c93fcfac_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第二十四条　阳宗海最高运行水位东西向外水平延伸600米，南北向外水平延伸1300米以内未纳入生态保护核心区、生态保护缓冲区的区域的所有设施和开发性、生产性建设活动应当严格管控，提升环保标准，做到垃圾、污水全收集全处理，确保不让垃圾、污水入湖，禁止下列行为：
（一）新建、改建、扩建排污口和工业项目；
（二）新建、改建、扩建陵园、墓地；
（三）爆破、采矿、采石、取土、挖砂；
（四）畜禽规模养殖、放牧。
禁止行为 · 「阳宗海最高运行水位东西向外水平延伸600米，南北向外水平延伸1300米以内未纳入生态保护核心区、生态保护缓冲区的区域的所有设施和开发性、生产性建设活动应当严格管控，提升环保标准，做到垃圾、污水全收集全处理，确保不让垃圾、污水入湖，禁止下列行为：」
-/
def check_a6c1c93fcfac_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a6c1c93fcfac_24 (x1 x2 x3 x4 : Bool) :
    check_a6c1c93fcfac_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a6c1c93fcfac_24, and_assoc]
example : (check_a6c1c93fcfac_24 false false false false, check_a6c1c93fcfac_24 false false false true, check_a6c1c93fcfac_24 true false false false) =
    (false, true, true) := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第六十九条　违反本条例第二十一条规定的，由管理机构予以处罚：
（一）擅自新建、改建、扩建建（构）筑物或者设施的，责令停止建设、限期拆除，对个人处2万元以上5万元以下罚款，对单位处20万元以上50万元以下罚款；
（二）填湖、围湖造田造地等侵占水体、缩小水面的，责令停止违法行为、恢复原状或者采取其他补救措施，处1万元以上5万元以下罚款；
（三）露营、野炊、烧烤、篝火或者在划定区域外搭棚、摆摊、设点经营的，责令改正，限期清理、恢复原状，可以处200元以上2000元以下罚款；
（四）围堰、网箱、围栏（网）养殖，暂养水生生物的，责令限期拆除；逾期不拆除的，依法强制拆除，拆除费用由违法者承担，处1000元以上1万元以下罚款；
（五）擅自采捞对净化水质有益的水草、底栖生物和其他水生生物的，予以警告；情节严重的，并处100元以上500元以下罚款；
（六）违法设置、张贴商业广告的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处5万元以上10万元以下罚款；情节严重的，并处10万元以上20万元以下罚款；
（七）在阳宗海水体、入湖河道、湿地清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品的，责令停止违法行为，予以警告，可以并处200元以上1000元以下罚款；
（八）违反规定垂钓的，责令停止违法行为，没收渔获物；情节严重的，并处200元以下罚款，没收钓具。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_a6c1c93fcfac_69 := inBand 2000000 5000000
theorem rule_a6c1c93fcfac_69 (fen : Nat) :
    check_a6c1c93fcfac_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a6c1c93fcfac_69 1999999, check_a6c1c93fcfac_69 2000000, check_a6c1c93fcfac_69 5000000, check_a6c1c93fcfac_69 5000001) =
    (false, true, true, false) := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第七十一条　违反本条例第二十六条规定的，由管理机构予以处罚：
（一）违法修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的，责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处50万元以上100万元以下罚款；
（二）违规倾倒、堆放、填埋废弃菜叶等农业废弃物的，责令停止违法行为，采取治理措施消除污染，没收违法所得，拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；对单位和其他生产经营者并处10万元以上100万元以下罚款；情节严重的，责令限制生产、停产整治；对个人并处100元以上500元以下罚款；
（三）损毁或者擅自移动界桩、标识的，责令恢复原状，处500元以上2000元以下罚款。
罚款区间 · 「50万元以上100万元以下罚款」
-/
def check_a6c1c93fcfac_71 := inBand 50000000 100000000
theorem rule_a6c1c93fcfac_71 (fen : Nat) :
    check_a6c1c93fcfac_71 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_a6c1c93fcfac_71 49999999, check_a6c1c93fcfac_71 50000000, check_a6c1c93fcfac_71 100000000, check_a6c1c93fcfac_71 100000001) =
    (false, true, true, false) := by decide

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文
第二十九条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_70c04c95a4c5_29 := reached 20260815
theorem rule_70c04c95a4c5_29 (d : Nat) (h : check_70c04c95a4c5_29 d) (later : Nat) (le : d ≤ later) :
    check_70c04c95a4c5_29 later := reached_later h le
example : ¬ check_70c04c95a4c5_29 20260814 ∧ check_70c04c95a4c5_29 20260815 := by
  unfold check_70c04c95a4c5_29 reached
  decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第六条　企业职工一方或者企业方提出签订集体合同书面要求的，另一方应当在十五日内与对方进行平等协商。
日数余量 · 「十五日内」
-/
def check_400fe869816a_6 := remaining .day 15
theorem rule_400fe869816a_6 (used : Nat) :
    (∃ r : Int, check_400fe869816a_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_400fe869816a_6 .day 14, check_400fe869816a_6 .day 15, check_400fe869816a_6 .day 16, check_400fe869816a_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第十二条　企业集体合同应当自签字之日起七日内，由企业报有管辖权的劳动保障行政部门审核，并送地方工会或者产业工会。
日数余量 · 「自签字之日起七日内」
-/
def check_400fe869816a_12 := remaining .day 7
theorem rule_400fe869816a_12 (used : Nat) :
    (∃ r : Int, check_400fe869816a_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_400fe869816a_12 .day 6, check_400fe869816a_12 .day 7, check_400fe869816a_12 .day 8, check_400fe869816a_12 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第十三条　劳动保障行政部门对集体合同的下列内容进行审核：
（一）双方的主体资格是否符合法律、法规的规定；
（二）集体协商是否按照法律、法规规定的原则和程序进行；
（三）合同的内容是否与法律、法规相抵触。
审核时应当听取同级地方工会或者产业工会的意见。
审核不合格的，将书面异议送达集体合同双方代表，双方应当另行协商。
劳动保障行政部门自收到集体合同文本之日起十五日内未提出书面异议的，集体合同即行生效。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_400fe869816a_13 := remaining .day 15
theorem rule_400fe869816a_13 (used : Nat) :
    (∃ r : Int, check_400fe869816a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_400fe869816a_13 .day 14, check_400fe869816a_13 .day 15, check_400fe869816a_13 .day 16, check_400fe869816a_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第二十三条　因签订集体合同发生争议，当事人双方应当协商解决；经协商未达成一致的，可以中止协商，但中止协商的期限不得超过六十日。协商解决不成的，由有管辖权的劳动保障行政部门组织有关各方协调处理。
劳动保障行政部门处理签订集体合同争议，应当自受理之日起三十日内处理完毕。情况复杂需要延期的，延长期限不得超过十五日。
日数余量 · 「自受理之日起三十日内」
-/
def check_400fe869816a_23 := remaining .day 30
theorem rule_400fe869816a_23 (used : Nat) :
    (∃ r : Int, check_400fe869816a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_400fe869816a_23 .day 29, check_400fe869816a_23 .day 30, check_400fe869816a_23 .day 31, check_400fe869816a_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第二十四条　因履行集体合同发生争议，当事人协商不成的，可以向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提出诉讼。
日数余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def check_400fe869816a_24 := remaining .day 15
theorem rule_400fe869816a_24 (used : Nat) :
    (∃ r : Int, check_400fe869816a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_400fe869816a_24 .day 14, check_400fe869816a_24 .day 15, check_400fe869816a_24 .day 16, check_400fe869816a_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第二十六条　企业违反本条例规定，有下列情形之一的，由劳动保障行政部门责令限期改正，逾期不改的，处二千元以上一万元以下罚款；对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下的罚款：
（一）拒绝或者拖延签订集体合同的；
（二）不执行集体合同约定的劳动标准或者其他事项的；
（三）不提供或者不如实提供签订或者履行集体合同所需真实情况和资料的；
（四）不当变更或者解除职工一方代表的劳动合同的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_400fe869816a_26 := inBand 200000 1000000
theorem rule_400fe869816a_26 (fen : Nat) :
    check_400fe869816a_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_400fe869816a_26 199999, check_400fe869816a_26 200000, check_400fe869816a_26 1000000, check_400fe869816a_26 1000001) =
    (false, true, true, false) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文
第十七条　有下列情形之一的，应当办理退付：
（一）擅自提高标准、扩大范围多征的；
（二）发生技术性差错需要退付的；
（三）经财政部门核准的其他退付款项。
缴款人要求退付的，应当向执收单位或者受委托单位提出书面申请。执收单位或者受委托单位应当在10个工作日内核实，报本级人民政府财政部门审批。
执收单位或者受委托单位发现需要向缴款人退付的，应当在5个工作日内提出书面申请，报本级人民政府财政部门审批。
财政部门接到退付申请后，属于本级管理权限的，应当在10个工作日内审批，审批同意退付的，财政部门、执收单位或者受委托单位应当在10个工作日内退付；涉及上级财政部门管理的非税收入的，应当在15个工作日内审核后，按规定程序报批。
工作日数余量 · 「15个工作日内」
-/
def check_177328e32259_17 := remaining .workday 15
theorem rule_177328e32259_17 (used : Nat) :
    (∃ r : Int, check_177328e32259_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_177328e32259_17 .workday 14, check_177328e32259_17 .workday 15, check_177328e32259_17 .workday 16, check_177328e32259_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文
第二十九条　任何单位和个人不得有下列行为：
（一）违反规定印制非税收入票据；
（二）转借、串用、违反规定代开非税收入票据；
（三）伪造、变造、买卖、擅自销毁非税收入票据；
（四）伪造、使用伪造的非税收入票据监（印）制章；
（五）法律、法规规定的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_177328e32259_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_177328e32259_29 (x1 x2 x3 x4 x5 : Bool) :
    check_177328e32259_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_177328e32259_29, and_assoc]
example : (check_177328e32259_29 false false false false false, check_177328e32259_29 false false false false true, check_177328e32259_29 true false false false false) =
    (false, true, true) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文
第三十六条　执收单位及其工作人员违反本条例规定，有下列行为之一的，依照国务院《财政违法行为处罚处分条例》的有关规定予以查处：
（一）违法设定非税收入项目、范围、标准的；
（二）违反权限或者程序减征、免征、缓征非税收入的；
（三）违反规定开设非税收入过渡性账户，或者有隐匿、截留、坐支、挪用、私存私放、私分所收款项等行为，或者将所收款项存入财政部门规定外的银行账户的；
（四）违反规定当场收取现金的；
（五）未按规定分享非税收入的；
（六）滞留、截留应当上缴或者下拨非税收入资金的；
（七）将非税收入资金直接或者变相上缴上级执收单位、拨付下级执收单位的；
（八）违反规定退付非税收入的；
（九）其他违反法律、法规规定行为的。
任一情形 · 「执收单位及其工作人员违反本条例规定，有下列行为之一的，依照国务院《财政违法行为处罚处分条例》的有关规定予以查处：」
-/
def check_177328e32259_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_177328e32259_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_177328e32259_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_177328e32259_36, and_assoc]
example : (check_177328e32259_36 false false false false false false false false false, check_177328e32259_36 false false false false false false false false true, check_177328e32259_36 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文
第四十九条　有下列行为之一的，责令限期改正，由有关部门对负有直接责任的主管人员和其他直接责任人员追究行政责任：
（一）未按照规定编制、报送预算草案、预算调整方案、决算草案及部门预算、决算和有关材料，以及批复预算、决算的；
（二）未按照法定程序进行预算调整的；
（三）未按照规定向本级人大常委会报送备案事项的；
（四）未按照规定向本级人大常委会报告有关财政管理体制调整、财税改革、预算执行、审计工作等重要情况的；
（五）违反规定安排使用超收收入的；
（六）未研究处理并按时反馈预算、决算、审计工作报告等审议意见、初审意见，以及询问和质询意见的；
（七）对审计查出问题未进行整改落实的。
任一情形 · 「有下列行为之一的，责令限期改正，由有关部门对负有直接责任的主管人员和其他直接责任人员追究行政责任：」
-/
def check_e7cdf2e70fbc_49 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e7cdf2e70fbc_49 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e7cdf2e70fbc_49 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e7cdf2e70fbc_49, and_assoc]
example : (check_e7cdf2e70fbc_49 false false false false false false false, check_e7cdf2e70fbc_49 false false false false false false true, check_e7cdf2e70fbc_49 true false false false false false false) =
    (false, true, true) := by decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文
第十四条　有下列情形之一的，各级人民政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会、村（居）民委员会、学校和社会组织可以提供家庭教育指导服务：
（一）沉迷网络、实施校园欺凌等严重不良行为的未成年人家庭；
（二）离异或者重组家庭、父母长期分居家庭、收养家庭、留守未成年人家庭、强制戒毒人员家庭、服刑人员家庭、残疾人家庭、曾遭受违法犯罪侵害的未成年人家庭等对家庭教育指导有特殊需求的家庭；
（三）父母或者其他监护人侵犯未成年人合法权益的；
（四）父母或者其他监护人对未成年人监护教育不当或者失管失教的其他情形。
任一情形 · 「有下列情形之一的，各级人民政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会、村（居）民委员会、学校和社会组织可以提供家庭教育指导服务：」
-/
def check_ad2cf94bfbcd_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ad2cf94bfbcd_14 (x1 x2 x3 x4 : Bool) :
    check_ad2cf94bfbcd_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ad2cf94bfbcd_14, and_assoc]
example : (check_ad2cf94bfbcd_14 false false false false, check_ad2cf94bfbcd_14 false false false true, check_ad2cf94bfbcd_14 true false false false) =
    (false, true, true) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十条　违反本条例第十五条规定的，由风景名胜区管理机构责令停止建设，限期拆除，并可根据情节处以违法建设工程总造价2％—5％或者每平方米100元以上200元以下罚款。
罚款区间 · 「100元以上200元以下罚款」
-/
def check_4527826d65d0_40 := inBand 10000 20000
theorem rule_4527826d65d0_40 (fen : Nat) :
    check_4527826d65d0_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_4527826d65d0_40 9999, check_4527826d65d0_40 10000, check_4527826d65d0_40 20000, check_4527826d65d0_40 20001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十一条　违反本条例第十六条第二款规定的，由风景名胜区管理机构责令停止违法行为，恢复原状或者限期拆除，没收违法所得，并处50万元以上100万元以下罚款。
罚款区间 · 「50万元以上100万元以下罚款」
-/
def check_4527826d65d0_41 := inBand 50000000 100000000
theorem rule_4527826d65d0_41 (fen : Nat) :
    check_4527826d65d0_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_4527826d65d0_41 49999999, check_4527826d65d0_41 50000000, check_4527826d65d0_41 100000000, check_4527826d65d0_41 100000001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十二条　违反本条例第二十一条第二款规定的，由风景名胜区管理机构责令改正，逾期未改正的，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_4527826d65d0_42 := inBand 1000000 10000000
theorem rule_4527826d65d0_42 (fen : Nat) :
    check_4527826d65d0_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4527826d65d0_42 999999, check_4527826d65d0_42 1000000, check_4527826d65d0_42 10000000, check_4527826d65d0_42 10000001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十三条　违反本条例第二十五条第二款规定的，由有关主管部门责令改正，可以并处200元以上1000元以下罚款；情节严重的，处1000元以上1万元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_4527826d65d0_43 := inBand 20000 100000
theorem rule_4527826d65d0_43 (fen : Nat) :
    check_4527826d65d0_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4527826d65d0_43 19999, check_4527826d65d0_43 20000, check_4527826d65d0_43 100000, check_4527826d65d0_43 100001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十四条　违反本条例第二十六条规定的，由风景名胜区管理机构责令改正，恢复原状，可以并处1000元以上1万元以下罚款；情节严重的，处5万元以上10万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_4527826d65d0_44 := inBand 100000 1000000
theorem rule_4527826d65d0_44 (fen : Nat) :
    check_4527826d65d0_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4527826d65d0_44 99999, check_4527826d65d0_44 100000, check_4527826d65d0_44 1000000, check_4527826d65d0_44 1000001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十五条　违反本条例第二十八条规定的，由风景名胜区管理机构责令改正，并处2万元以上5万元以下罚款，恢复原貌所需费用由建设单位承担。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_4527826d65d0_45 := inBand 2000000 5000000
theorem rule_4527826d65d0_45 (fen : Nat) :
    check_4527826d65d0_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4527826d65d0_45 1999999, check_4527826d65d0_45 2000000, check_4527826d65d0_45 5000000, check_4527826d65d0_45 5000001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十六条　违反本条例第三十条规定的，由风景名胜区管理机构责令改正；拒不改正的，处50元以上200元以下罚款；情节严重的，处200元以上1000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_4527826d65d0_46 := inBand 5000 20000
theorem rule_4527826d65d0_46 (fen : Nat) :
    check_4527826d65d0_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4527826d65d0_46 4999, check_4527826d65d0_46 5000, check_4527826d65d0_46 20000, check_4527826d65d0_46 20001) =
    (false, true, true, false) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十七条　违反本条例第三十一条第一款规定的，将未达到排放标准的污水排入下水道的，由风景名胜区管理机构责令改正，可以并处500元以上2000元以下罚款；情节严重的，处2万元以上10万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_4527826d65d0_47 := inBand 50000 200000
theorem rule_4527826d65d0_47 (fen : Nat) :
    check_4527826d65d0_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4527826d65d0_47 49999, check_4527826d65d0_47 50000, check_4527826d65d0_47 200000, check_4527826d65d0_47 200001) =
    (false, true, true, false) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第十条　勘查、开采龙陵黄龙玉资源，应当具备法定的资质条件，并依法办理勘查、采矿许可证。
违反前款规定，有下列行为之一的，由龙陵县国土资源行政主管部门责令停止违法行为、封闭矿洞和填埋采坑，并按照下列规定予以处罚：
（一）未取得勘查、采矿许可证，擅自勘查、开采黄龙玉的，没收采出的黄龙玉矿石和违法所得，处违法所得50%以下罚款；
（二）勘查、采矿许可证有效期满，未办理延续手续擅自勘查、开采黄龙玉，以及探矿权人无采矿权以探代采的，没收采出的黄龙玉矿石和违法所得，处违法所得40%以下罚款；
（三）超越批准范围勘查、开采黄龙玉的，没收采出的黄龙玉矿石和违法所得，处违法所得30%以下罚款；拒绝接受监管，不退回本矿区范围内勘查、开采，造成矿产资源破坏的，报发证机关吊销勘查、采矿许可证。
任一情形 · 「违反前款规定，有下列行为之一的，由龙陵县国土资源行政主管部门责令停止违法行为、封闭矿洞和填埋采坑，并按照下列规定予以处罚：」
-/
def check_abaa2ad4b8a0_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_abaa2ad4b8a0_10 (x1 x2 x3 : Bool) :
    check_abaa2ad4b8a0_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_abaa2ad4b8a0_10, and_assoc]
example : (check_abaa2ad4b8a0_10 false false false, check_abaa2ad4b8a0_10 false false true, check_abaa2ad4b8a0_10 true false false) =
    (false, true, true) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第十一条　下列区域和设施的安全范围内禁止开采龙陵黄龙玉资源：
（一）学校、军营、工厂；
（二）城镇、村（居）民集中居住区；
（三）公路、铁路；
（四）水库、河流、引水干渠、城乡供水水源地；
（五）输电线路、铁塔、油气管道。
违反前款规定的，由龙陵县国土资源行政主管部门责令停止违法行为，赔偿损失，没收采出的黄龙玉矿石和违法所得，并处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_abaa2ad4b8a0_11 := inBand 5000000 10000000
theorem rule_abaa2ad4b8a0_11 (fen : Nat) :
    check_abaa2ad4b8a0_11 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_abaa2ad4b8a0_11 4999999, check_abaa2ad4b8a0_11 5000000, check_abaa2ad4b8a0_11 10000000, check_abaa2ad4b8a0_11 10000001) =
    (false, true, true, false) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第十二条　禁止盗窃或者哄抢黄龙玉矿石；禁止为非法开采黄龙玉资源提供工程机械、运输工具、电力设备等便利；禁止侵占、买卖或者以其他形式非法转让土地和林地开采黄龙玉资源；禁止阻碍国家机关工作人员依法执行黄龙玉资源管理职务。
违反前款规定的，按照下列规定予以处罚：
（一）盗窃或者哄抢黄龙玉矿石的，阻碍国家机关工作人员依法执行黄龙玉资源管理职务的，由龙陵县公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；
（二）为非法开采黄龙玉资源的企业和个人提供工程机械、运输工具、电力设备等便利的，由龙陵县国土资源行政主管部门责令停止违法行为，扣押作业设备，没收采出的黄龙玉矿石和违法所得，并处5000元以上2万元以下罚款；
（三）侵占、买卖或者以其他形式非法转让土地和林地开采黄龙玉资源的，由龙陵县国土资源行政主管部门责令停止违法行为，没收违法所得，可以并处违法所得50%以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_abaa2ad4b8a0_12 := inBand 500000 2000000
theorem rule_abaa2ad4b8a0_12 (fen : Nat) :
    check_abaa2ad4b8a0_12 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_abaa2ad4b8a0_12 499999, check_abaa2ad4b8a0_12 500000, check_abaa2ad4b8a0_12 2000000, check_abaa2ad4b8a0_12 2000001) =
    (false, true, true, false) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第十六条　龙陵县黄龙玉集中交易市场的开办者应当维护正常经营秩序，并协助龙陵县人民政府有关部门查处经营户欺诈销售行为。
违反前款规定，黄龙玉集中交易市场经营秩序混乱，消费者月投诉和举报5次以上，经查证属实的，由龙陵县工商行政管理部门对交易市场的开办者予以警告，可以并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_abaa2ad4b8a0_16 := inBand 100000 500000
theorem rule_abaa2ad4b8a0_16 (fen : Nat) :
    check_abaa2ad4b8a0_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_abaa2ad4b8a0_16 99999, check_abaa2ad4b8a0_16 100000, check_abaa2ad4b8a0_16 500000, check_abaa2ad4b8a0_16 500001) =
    (false, true, true, false) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第十七条　国家机关工作人员在龙陵黄龙玉资源管理工作中，有下列行为之一的，由其所在单位、上级主管部门或者行政监察机关依法予以处分：
（一）违法批准勘查、开采黄龙玉资源的；
（二）违法颁发勘查、采矿许可证的；
（三）对符合勘查、开采登记条件而不予登记的；
（四）不按照规定返还扣押的作业设备的；
（五）对违法采矿行为不依法制止和处罚的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「国家机关工作人员在龙陵黄龙玉资源管理工作中，有下列行为之一的，由其所在单位、上级主管部门或者行政监察机关依法予以处分：」
-/
def check_abaa2ad4b8a0_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_abaa2ad4b8a0_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_abaa2ad4b8a0_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_abaa2ad4b8a0_17, and_assoc]
example : (check_abaa2ad4b8a0_17 false false false false false false, check_abaa2ad4b8a0_17 false false false false false true, check_abaa2ad4b8a0_17 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
