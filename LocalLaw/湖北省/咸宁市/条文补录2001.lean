import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十二条（节选）　山体保护规划应当明确下列内容：（一）山体保护名录；（二）山体保护线及图则；（三）山体保护和修复治理措施；（四）山体保护线内建筑物、构筑物及其他设施的规划、设计要求；（五）山体景观视觉廊道和山前建筑限高区域的控制性要求等。
清单义务适用
-/
def check_a8a6ce332521_12 : Rule := ⟨.duty, "山体保护规划应当明确下列内容：", ["山体保护名录", "山体保护线及图则", "山体保护和修复治理措施", "山体保护线内建筑物、构筑物及其他设施的规划、设计要求", "山体景观视觉廊道和山前建筑限高区域的控制性要求等"]⟩
theorem rule_a8a6ce332521_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a8a6ce332521_12.items[k]? = some s) (a : eligible e s) :
    review check_a8a6ce332521_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a8a6ce332521_12 e k s h a
example : tests check_a8a6ce332521_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十一条（节选）　公民应当遵守下列交通安全秩序行为规范：（一）行人通过路口或者人行横道时，按照交通信号灯指示通行，没有交通信号灯的，应当在确认安全后通过；（二）乘坐公共交通工具先下后上，主动为行动不便的乘客让座，不抢占、霸占座位，不妨碍安全驾驶；（三）不向车外抛掷物品；（四）车辆规范停放、停靠，不占用、堵塞通道和专用停车泊位，不妨碍通行和影响市容；（五）出租汽车驾驶员不非法揽客、无故拒载、途中甩客、故意绕道行驶，未经乘客同意不搭载其他乘客；（六）驾驶车辆行经路口、人行横道和积水、泥泞、易产生扬尘的路段时减速行驶，遇行人正在通过时停车让行；（七）驾驶车辆规范使用灯光和喇叭，不拨打、接听手机，不闯红灯，不超速、逆行，不随意穿插、掉头、倒车；（八）非机动车应当在非机动车道内行驶，在没有非机动车道的道路上靠车行道右侧行驶，不在机动车之间穿行；（九）驾驶和乘坐摩托车、电动自行车佩戴安全头盔；（十）摩托车、电动自行车不加装车篷；（十一）不丢弃、侵占、损坏共享车辆；（十二）其他交通安全秩序行为规范。
清单义务适用
-/
def check_fadb820f5d6d_11 : Rule := ⟨.duty, "公民应当遵守下列交通安全秩序行为规范：", ["行人通过路口或者人行横道时，按照交通信号灯指示通行，没有交通信号灯的，应当在确认安全后通过", "乘坐公共交通工具先下后上，主动为行动不便的乘客让座，不抢占、霸占座位，不妨碍安全驾驶", "不向车外抛掷物品", "车辆规范停放、停靠，不占用、堵塞通道和专用停车泊位，不妨碍通行和影响市容", "出租汽车驾驶员不非法揽客、无故拒载、途中甩客、故意绕道行驶，未经乘客同意不搭载其他乘客", "驾驶车辆行经路口、人行横道和积水、泥泞、易产生扬尘的路段时减速行驶，遇行人正在通过时停车让行", "驾驶车辆规范使用灯光和喇叭，不拨打、接听手机，不闯红灯，不超速、逆行，不随意穿插、掉头、倒车", "非机动车应当在非机动车道内行驶，在没有非机动车道的道路上靠车行道右侧行驶，不在机动车之间穿行", "驾驶和乘坐摩托车、电动自行车佩戴安全头盔", "摩托车、电动自行车不加装车篷", "不丢弃、侵占、损坏共享车辆", "其他交通安全秩序行为规范"]⟩
theorem rule_fadb820f5d6d_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_fadb820f5d6d_11.items[k]? = some s) (a : eligible e s) :
    review check_fadb820f5d6d_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fadb820f5d6d_11 e k s h a
example : tests check_fadb820f5d6d_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十四条（节选）　公民应当遵守下列家庭行为规范：（一）孝老爱亲，履行赡养义务，看望照料老人；（二）夫妻和睦，勤俭节约，培育和传承良好家风；（三）注重家教，关爱未成年人成长，培养文明行为习惯；（四）家庭成员互敬互爱，互相扶持，不虐待、遗弃或者实施家庭暴力；（五）其他家庭行为规范。
清单义务适用
-/
def check_fadb820f5d6d_14 : Rule := ⟨.duty, "公民应当遵守下列家庭行为规范：", ["孝老爱亲，履行赡养义务，看望照料老人", "夫妻和睦，勤俭节约，培育和传承良好家风", "注重家教，关爱未成年人成长，培养文明行为习惯", "家庭成员互敬互爱，互相扶持，不虐待、遗弃或者实施家庭暴力", "其他家庭行为规范"]⟩
theorem rule_fadb820f5d6d_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_fadb820f5d6d_14.items[k]? = some s) (a : eligible e s) :
    review check_fadb820f5d6d_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fadb820f5d6d_14 e k s h a
example : tests check_fadb820f5d6d_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
