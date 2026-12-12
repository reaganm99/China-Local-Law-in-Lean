import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第十一条（节选）　重点管理区内个人申请养犬应当符合以下条件：（一）具有完全民事行为能力；（二）具有本市固定居所；（三）犬只已经按照规定实施狂犬病免疫接种；（四）犬只品种、数量符合规定；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_e9d04fe8975e_11 : Rule := ⟨.duty, "重点管理区内个人申请养犬应当符合以下条件：", ["具有完全民事行为能力", "具有本市固定居所", "犬只已经按照规定实施狂犬病免疫接种", "犬只品种、数量符合规定", "法律、法规规定的其他条件"]⟩
theorem rule_e9d04fe8975e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_e9d04fe8975e_11.items[k]? = some s) (a : eligible e s) :
    review check_e9d04fe8975e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e9d04fe8975e_11 e k s h a
example : tests check_e9d04fe8975e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第十二条（节选）　重点管理区内单位养犬应当符合下列条件：（一）有护卫工作需要；（二）具有单位合法主体资格；（三）具有养犬管理制度，配备管理人员；（四）有犬笼、犬舍或者围墙等圈养设施以及养犬标识；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_e9d04fe8975e_12 : Rule := ⟨.duty, "重点管理区内单位养犬应当符合下列条件：", ["有护卫工作需要", "具有单位合法主体资格", "具有养犬管理制度，配备管理人员", "有犬笼、犬舍或者围墙等圈养设施以及养犬标识", "法律、法规规定的其他条件"]⟩
theorem rule_e9d04fe8975e_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_e9d04fe8975e_12.items[k]? = some s) (a : eligible e s) :
    review check_e9d04fe8975e_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e9d04fe8975e_12 e k s h a
example : tests check_e9d04fe8975e_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第二十三条（节选）　城市公共交通企业应当遵守下列运营规定：（一）执行相关行业标准、规范；（二）按照核定的线路、站点、时间组织运营；（三）公布运营线路、停靠站点、运营时间、发车间隔、票价等信息；（四）定期对公共汽车及附属设备进行检测、维护、更新，保证其处于良好状态；（五）制定服务规范并定期对从业人员进行职业素质培训；（六）建立智能化信息管理服务系统；（七）及时向相关部门提供所需的信息和数据；（八）对特殊人群减免票价；（九）执行政府指令的抢险、救灾、处理突发事件等应急任务；（十）其他依法应当遵守的运营规定。
清单义务适用
-/
def check_828faf43a59b_23 : Rule := ⟨.duty, "城市公共交通企业应当遵守下列运营规定：", ["执行相关行业标准、规范", "按照核定的线路、站点、时间组织运营", "公布运营线路、停靠站点、运营时间、发车间隔、票价等信息", "定期对公共汽车及附属设备进行检测、维护、更新，保证其处于良好状态", "制定服务规范并定期对从业人员进行职业素质培训", "建立智能化信息管理服务系统", "及时向相关部门提供所需的信息和数据", "对特殊人群减免票价", "执行政府指令的抢险、救灾、处理突发事件等应急任务", "其他依法应当遵守的运营规定"]⟩
theorem rule_828faf43a59b_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_828faf43a59b_23.items[k]? = some s) (a : eligible e s) :
    review check_828faf43a59b_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_828faf43a59b_23 e k s h a
example : tests check_828faf43a59b_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第二十四条（节选）　城市公共交通从业人员应当遵守下列工作规定：（一）衣着整洁、文明礼貌，携带、佩戴相关证件；（二）保持车容车貌整洁美观；（三）按照核定的票价收费，提供有效的票证；（四）执行有关优惠或者免费乘车的规定；（五）正确及时报清线路名称、行驶方向和停靠站名称；（六）提示安全注意事项，引导文明让座，为老、幼、孕、病、残乘客提供必要的帮助；（七）发生突发事件时，及时组织疏散乘客；（八）公共汽车发生故障、事故无法正常行驶时，引导乘客免费换乘相同线路、相同方向的车辆；（九）按照核定的运营线路、时间发车，不得到站不停、滞站揽客、中途甩客、违章占道，不得擅自站外上下乘客、中途调头；（十）其他依法应当遵守的工作规定。
清单义务适用
-/
def check_828faf43a59b_24 : Rule := ⟨.duty, "城市公共交通从业人员应当遵守下列工作规定：", ["衣着整洁、文明礼貌，携带、佩戴相关证件", "保持车容车貌整洁美观", "按照核定的票价收费，提供有效的票证", "执行有关优惠或者免费乘车的规定", "正确及时报清线路名称、行驶方向和停靠站名称", "提示安全注意事项，引导文明让座，为老、幼、孕、病、残乘客提供必要的帮助", "发生突发事件时，及时组织疏散乘客", "公共汽车发生故障、事故无法正常行驶时，引导乘客免费换乘相同线路、相同方向的车辆", "按照核定的运营线路、时间发车，不得到站不停、滞站揽客、中途甩客、违章占道，不得擅自站外上下乘客、中途调头", "其他依法应当遵守的工作规定"]⟩
theorem rule_828faf43a59b_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_828faf43a59b_24.items[k]? = some s) (a : eligible e s) :
    review check_828faf43a59b_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_828faf43a59b_24 e k s h a
example : tests check_828faf43a59b_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
