import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第二十八条（节选）　任何单位和个人不得实施下列妨碍机动车停放或者通行的行为：（一）擅自在道路上或者其他公共区域内设置道闸、地桩、地锁、石墩或者其他障碍物妨碍机动车停放或者通行；（二）擅自设置或者撤除停车位；（三）擅自占用停车位用于停放机动车辆以外的用途；（四）其他妨碍机动车停放或者通行的行为。
清单禁止适用
-/
def check_526414e6e088_28 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列妨碍机动车停放或者通行的行为：", ["擅自在道路上或者其他公共区域内设置道闸、地桩、地锁、石墩或者其他障碍物妨碍机动车停放或者通行", "擅自设置或者撤除停车位", "擅自占用停车位用于停放机动车辆以外的用途", "其他妨碍机动车停放或者通行的行为"]⟩
theorem rule_526414e6e088_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_526414e6e088_28.items[k]? = some s) (a : eligible e s) :
    review check_526414e6e088_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_526414e6e088_28 e k s h a
example : tests check_526414e6e088_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十五条（节选）　公共交通运营企业聘用的从事公共交通服务的驾驶员、安全员等重点岗位从业人员，应当符合以下条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病；（三）无暴力犯罪和吸毒行为记录；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_80299e21f8eb_25 : Rule := ⟨.duty, "公共交通运营企业聘用的从事公共交通服务的驾驶员、安全员等重点岗位从业人员，应当符合以下条件：", ["具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病", "无暴力犯罪和吸毒行为记录", "法律、法规规定的其他条件"]⟩
theorem rule_80299e21f8eb_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_80299e21f8eb_25.items[k]? = some s) (a : eligible e s) :
    review check_80299e21f8eb_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_80299e21f8eb_25 e k s h a
example : tests check_80299e21f8eb_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十六条（节选）　从事公共交通服务的驾驶员，应当遵守以下规定：（一）着装整洁，耐心礼貌待客，文明安全行车；（二）按照规定的时段、线路和站点运营，不得到站不停、滞站揽客、站外上下乘客；（三）为老、幼、病、残、孕和怀抱婴幼儿的乘客提供必要的帮助；（四）发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离；（五）因故中断运营的，及时向乘客说明原因，并安排乘客免费换乘同线路车辆；（六）不得疲劳驾驶、超速驾驶；（七）交通运输主管部门制定的其他服务规范。
清单义务适用
-/
def check_80299e21f8eb_26 : Rule := ⟨.duty, "从事公共交通服务的驾驶员，应当遵守以下规定：", ["着装整洁，耐心礼貌待客，文明安全行车", "按照规定的时段、线路和站点运营，不得到站不停、滞站揽客、站外上下乘客", "为老、幼、病、残、孕和怀抱婴幼儿的乘客提供必要的帮助", "发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离", "因故中断运营的，及时向乘客说明原因，并安排乘客免费换乘同线路车辆", "不得疲劳驾驶、超速驾驶", "交通运输主管部门制定的其他服务规范"]⟩
theorem rule_80299e21f8eb_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_80299e21f8eb_26.items[k]? = some s) (a : eligible e s) :
    review check_80299e21f8eb_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_80299e21f8eb_26 e k s h a
example : tests check_80299e21f8eb_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十二条（节选）　市容和环境卫生责任人应当在责任区履行下列义务：（一）保持市容整洁，无乱搭建、乱开挖、乱堆放、乱停放、乱排放、乱晾晒等行为；（二）及时清理垃圾、粪便、污水（油）以及道路雨水篦子、进水井的杂物，清除积水（冰雪）；（三）保持环境卫生设施整洁、完好；（四）履行市容和环境卫生责任书载明的其他义务。
清单义务适用
-/
def check_87aa5a181f3a_12 : Rule := ⟨.duty, "市容和环境卫生责任人应当在责任区履行下列义务：", ["保持市容整洁，无乱搭建、乱开挖、乱堆放、乱停放、乱排放、乱晾晒等行为", "及时清理垃圾、粪便、污水（油）以及道路雨水篦子、进水井的杂物，清除积水（冰雪）", "保持环境卫生设施整洁、完好", "履行市容和环境卫生责任书载明的其他义务"]⟩
theorem rule_87aa5a181f3a_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_87aa5a181f3a_12.items[k]? = some s) (a : eligible e s) :
    review check_87aa5a181f3a_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87aa5a181f3a_12 e k s h a
example : tests check_87aa5a181f3a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第十五条（节选）　建设项目应当落实下列海绵城市建设要求：（一）建筑与小区建设应当因地制宜采取屋顶绿化、透水铺装、植草沟、下沉式绿地等措施，提高对雨水的积存和滞蓄能力；（二）市政道路、广场和停车场建设应当改变雨水快排、直排方式，扩大使用透水铺装，利用人行道、绿化隔离带及相邻绿地对雨水进行下渗、滞蓄、净化和利用，增强对雨水的消纳功能；（三）公园和绿地建设应当采取雨水花园、人工湿地、植被缓冲带等低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝设施建设应当实施雨污分流，科学布局雨水调蓄利用设施，改造和消除城市易涝点；（五）城市河湖、湿地、坑塘等水体及岸线整治应当注重恢复和保护水系自然连通，增强水体流动性，实现水体自我净化、修复功能，提高雨水径流的调蓄调配能力；（六）工矿企业和工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施；（七）海绵城市建设的其他要求。
清单义务适用
-/
def check_1dc2b558c1ff_15 : Rule := ⟨.duty, "建设项目应当落实下列海绵城市建设要求：", ["建筑与小区建设应当因地制宜采取屋顶绿化、透水铺装、植草沟、下沉式绿地等措施，提高对雨水的积存和滞蓄能力", "市政道路、广场和停车场建设应当改变雨水快排、直排方式，扩大使用透水铺装，利用人行道、绿化隔离带及相邻绿地对雨水进行下渗、滞蓄、净化和利用，增强对雨水的消纳功能", "公园和绿地建设应当采取雨水花园、人工湿地、植被缓冲带等低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝设施建设应当实施雨污分流，科学布局雨水调蓄利用设施，改造和消除城市易涝点", "城市河湖、湿地、坑塘等水体及岸线整治应当注重恢复和保护水系自然连通，增强水体流动性，实现水体自我净化、修复功能，提高雨水径流的调蓄调配能力", "工矿企业和工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施", "海绵城市建设的其他要求"]⟩
theorem rule_1dc2b558c1ff_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_1dc2b558c1ff_15.items[k]? = some s) (a : eligible e s) :
    review check_1dc2b558c1ff_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1dc2b558c1ff_15 e k s h a
example : tests check_1dc2b558c1ff_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
