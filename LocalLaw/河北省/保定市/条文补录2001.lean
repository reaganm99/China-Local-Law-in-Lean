import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十条（节选）　个人办理养犬登记的，应当提交下列材料：（一）养犬人身份证明；（二）房产证明或者固定居所证明；（三）犬只免疫证明；（四）犬只全身照片；（五）犬只信息登记表和养犬管理承诺书。
清单义务适用
-/
def check_6bfb76cfe082_20 : Rule := ⟨.duty, "个人办理养犬登记的，应当提交下列材料：", ["养犬人身份证明", "房产证明或者固定居所证明", "犬只免疫证明", "犬只全身照片", "犬只信息登记表和养犬管理承诺书"]⟩
theorem rule_6bfb76cfe082_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_6bfb76cfe082_20.items[k]? = some s) (a : eligible e s) :
    review check_6bfb76cfe082_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6bfb76cfe082_20 e k s h a
example : tests check_6bfb76cfe082_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十五条（节选）　城市公共汽车客运企业聘用的从事城市公共汽车客运的驾驶员、乘务员，应当具备以下条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病或者病史；（三）无吸毒或者暴力犯罪记录；（四）无其他不宜从事公共汽车客运服务的行为。
清单义务适用
-/
def check_5d78b5f33c4b_35 : Rule := ⟨.duty, "城市公共汽车客运企业聘用的从事城市公共汽车客运的驾驶员、乘务员，应当具备以下条件：", ["具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病或者病史", "无吸毒或者暴力犯罪记录", "无其他不宜从事公共汽车客运服务的行为"]⟩
theorem rule_5d78b5f33c4b_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_5d78b5f33c4b_35.items[k]? = some s) (a : eligible e s) :
    review check_5d78b5f33c4b_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5d78b5f33c4b_35 e k s h a
example : tests check_5d78b5f33c4b_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十八条（节选）　从事城市公共汽车客运的驾驶员、乘务员，应当遵守以下规定：（一）着装整洁，文明、安全行车，规范作业；（二）按照规定的时段、线路和站点运营，不得滞站、甩站、拒载、超载、中途逐客、强行拉客、无故半途返回；（三）按照价格主管部门核准的票价收费，并执行有关优惠乘车的规定，向乘客提供票据；（四）在规定的区域停靠，依次进出站；（五）维护城市公共汽车场站和车厢内的正常运营秩序，播报线路名称、走向和停靠站，提示安全注意事项；（六）为老、幼、病、残、孕乘客提供必要的帮助；（七）按照相关服务规范开启换气、空调设备；（八）发生突发事件时应当及时处置，保护乘客安全；（九）遵守市、县级人民政府交通运输主管部门、城市公共汽车客运企业制定的其他行业服务标准及服务规范。
清单义务适用
-/
def check_5d78b5f33c4b_38 : Rule := ⟨.duty, "从事城市公共汽车客运的驾驶员、乘务员，应当遵守以下规定：", ["着装整洁，文明、安全行车，规范作业", "按照规定的时段、线路和站点运营，不得滞站、甩站、拒载、超载、中途逐客、强行拉客、无故半途返回", "按照价格主管部门核准的票价收费，并执行有关优惠乘车的规定，向乘客提供票据", "在规定的区域停靠，依次进出站", "维护城市公共汽车场站和车厢内的正常运营秩序，播报线路名称、走向和停靠站，提示安全注意事项", "为老、幼、病、残、孕乘客提供必要的帮助", "按照相关服务规范开启换气、空调设备", "发生突发事件时应当及时处置，保护乘客安全", "遵守市、县级人民政府交通运输主管部门、城市公共汽车客运企业制定的其他行业服务标准及服务规范"]⟩
theorem rule_5d78b5f33c4b_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_5d78b5f33c4b_38.items[k]? = some s) (a : eligible e s) :
    review check_5d78b5f33c4b_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5d78b5f33c4b_38 e k s h a
example : tests check_5d78b5f33c4b_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第四十一条（节选）　乘客应当遵守下列票务管理规定：（一）按照运营收费标准主动支付车费或者出示其他有效乘车证件并且接受查验；（二）携带20公斤以上或者体积0.125立方米以上的行李、物品，应当另行购票，并且安全放置；（三）不得使用伪造、涂改的乘车凭证乘车；（四）不得借用他人专用乘车凭证乘车；（五）法律法规规定的其他票务要求。
清单义务适用
-/
def check_5d78b5f33c4b_41 : Rule := ⟨.duty, "乘客应当遵守下列票务管理规定：", ["按照运营收费标准主动支付车费或者出示其他有效乘车证件并且接受查验", "携带20公斤以上或者体积0.125立方米以上的行李、物品，应当另行购票，并且安全放置", "不得使用伪造、涂改的乘车凭证乘车", "不得借用他人专用乘车凭证乘车", "法律法规规定的其他票务要求"]⟩
theorem rule_5d78b5f33c4b_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_5d78b5f33c4b_41.items[k]? = some s) (a : eligible e s) :
    review check_5d78b5f33c4b_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5d78b5f33c4b_41 e k s h a
example : tests check_5d78b5f33c4b_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第十二条（节选）　在禁牧区域内禁止从事下列活动：（一）放养羊、牛等草食性牲畜；（二）擅自移动或者毁坏禁牧标志、界桩、围栏等封禁设施；（三）放养人非法野外用火；（四）法律法规禁止的其他活动。
清单禁止适用
-/
def check_c6b513582776_12 : Rule := ⟨.prohibition, "在禁牧区域内禁止从事下列活动：", ["放养羊、牛等草食性牲畜", "擅自移动或者毁坏禁牧标志、界桩、围栏等封禁设施", "放养人非法野外用火", "法律法规禁止的其他活动"]⟩
theorem rule_c6b513582776_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_c6b513582776_12.items[k]? = some s) (a : eligible e s) :
    review check_c6b513582776_12 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_c6b513582776_12 e k s h a
example : tests check_c6b513582776_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
