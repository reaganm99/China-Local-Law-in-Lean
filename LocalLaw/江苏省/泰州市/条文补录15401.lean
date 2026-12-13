import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第三十二条（节选）　市、县级市（区）人民政府组织相关部门开展房屋安全应急抢险时，可以根据实际情况依法采取下列措施：（一）切断电力、可燃气体和液体的输送；（二）划定警示区、实行临时交通管理措施；（三）转移危险房屋内的人员；（四）对危及公共安全的危险房屋，采取临时加固措施；（五）对出现突发性险情且危及公共安全无法加固的房屋，经房屋所有权人同意后予以拆除；（六）利用邻近建筑物和有关设施；（七）拆除或者破损毗邻的建筑物、构筑物；（八）依法可以采取的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_37e02e8eeca7_32 : Rule :=
  ⟨"市、县级市（区）人民政府组织相关部门开展房屋安全应急抢险时，可以根据实际情况依法采取下列措施：", .candidate, ["切断电力、可燃气体和液体的输送", "划定警示区、实行临时交通管理措施", "转移危险房屋内的人员", "对危及公共安全的危险房屋，采取临时加固措施", "对出现突发性险情且危及公共安全无法加固的房屋，经房屋所有权人同意后予以拆除", "利用邻近建筑物和有关设施", "拆除或者破损毗邻的建筑物、构筑物", "依法可以采取的其他措施"]⟩
theorem rule_37e02e8eeca7_32 (e : Evidence) :
    confirmed check_37e02e8eeca7_32 e = true ↔ e.sameCase = true ∧ e.common check_37e02e8eeca7_32.head = .yes ∧
      (∃ s ∈ check_37e02e8eeca7_32.items, matched check_37e02e8eeca7_32 e s = true) ∧
      (requiresAll check_37e02e8eeca7_32.mode = true → ∀ s ∈ check_37e02e8eeca7_32.items, accounted check_37e02e8eeca7_32 e s = true) :=
  confirmed_iff check_37e02e8eeca7_32 e
set_option maxRecDepth 4096 in
example : tests check_37e02e8eeca7_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第十三条（节选）　公民应当自觉遵守下列交通文明行为规范：（一）驾驶车辆行经人行横道时，减速行驶；遇到行人正在通过人行横道，停车让行；遇到警车、消防车、救护车、工程救险车执行紧急任务，主动让行；（二）车辆停放在停车场、车库和划定的停车泊位；（三）公交车、出租车驾驶人文明待客、规范服务，保持车辆干净整洁，上下客时规范有序停靠；（四）爱护公共自行车，使用后在指定区域有序停放；（五）乘坐公交车时，自觉排队，先下后上，不在公交车内吸烟、饮食或者携带散发异味的物品；（六）行人按照交通信号通行，在人行道内行走，没有人行道的靠路边行走；通过路口或者横过道路走人行横道或者过街设施，通过没有人行横道的路口，或者在没有过街设施的路段横过道路，在确认安全后迅速通过。
连续编号分项核对·逐项要求的履行记录
-/
def check_d81e3b84bb66_13 : Rule :=
  ⟨"公民应当自觉遵守下列交通文明行为规范：", .duty, ["驾驶车辆行经人行横道时，减速行驶；遇到行人正在通过人行横道，停车让行；遇到警车、消防车、救护车、工程救险车执行紧急任务，主动让行", "车辆停放在停车场、车库和划定的停车泊位", "公交车、出租车驾驶人文明待客、规范服务，保持车辆干净整洁，上下客时规范有序停靠", "爱护公共自行车，使用后在指定区域有序停放", "乘坐公交车时，自觉排队，先下后上，不在公交车内吸烟、饮食或者携带散发异味的物品", "行人按照交通信号通行，在人行道内行走，没有人行道的靠路边行走；通过路口或者横过道路走人行横道或者过街设施，通过没有人行横道的路口，或者在没有过街设施的路段横过道路，在确认安全后迅速通过"]⟩
theorem rule_d81e3b84bb66_13 (e : Evidence) :
    confirmed check_d81e3b84bb66_13 e = true ↔ e.sameCase = true ∧ e.common check_d81e3b84bb66_13.head = .yes ∧
      (∃ s ∈ check_d81e3b84bb66_13.items, matched check_d81e3b84bb66_13 e s = true) ∧
      (requiresAll check_d81e3b84bb66_13.mode = true → ∀ s ∈ check_d81e3b84bb66_13.items, accounted check_d81e3b84bb66_13 e s = true) :=
  confirmed_iff check_d81e3b84bb66_13 e
set_option maxRecDepth 4096 in
example : tests check_d81e3b84bb66_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十七条（节选）　市、县级市（区）人民政府应当建设、完善下列文明行为规范与倡导工作基础设施：（一）公共交通站台、站点配套设施和交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、盲道、绿化照明、停车泊位等市政设施；（三）公共厕所、垃圾分类收集存放清运等环卫设施；（四）行政区划、自然地理、居住小区、街道、楼宇、门牌等地名指示设施；（五）广告栏、宣传栏等公益广告宣传设施和文明标识标志；（六）志愿服务站等志愿服务设施；（七）其他与文明行为规范与倡导工作有关的设施。
连续编号分项核对·列举事项的分项归属
-/
def check_d81e3b84bb66_37 : Rule :=
  ⟨"市、县级市（区）人民政府应当建设、完善下列文明行为规范与倡导工作基础设施：", .candidate, ["公共交通站台、站点配套设施和交通标志标线等交通设施", "人行横道、过街天桥、地下通道、盲道、绿化照明、停车泊位等市政设施", "公共厕所、垃圾分类收集存放清运等环卫设施", "行政区划、自然地理、居住小区、街道、楼宇、门牌等地名指示设施", "广告栏、宣传栏等公益广告宣传设施和文明标识标志", "志愿服务站等志愿服务设施", "其他与文明行为规范与倡导工作有关的设施"]⟩
theorem rule_d81e3b84bb66_37 (e : Evidence) :
    confirmed check_d81e3b84bb66_37 e = true ↔ e.sameCase = true ∧ e.common check_d81e3b84bb66_37.head = .yes ∧
      (∃ s ∈ check_d81e3b84bb66_37.items, matched check_d81e3b84bb66_37 e s = true) ∧
      (requiresAll check_d81e3b84bb66_37.mode = true → ∀ s ∈ check_d81e3b84bb66_37.items, accounted check_d81e3b84bb66_37 e s = true) :=
  confirmed_iff check_d81e3b84bb66_37 e
set_option maxRecDepth 4096 in
example : tests check_d81e3b84bb66_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十二条（节选）　在饮（备）用水水源二级保护区除准保护区规定的禁止行为和活动外，还禁止下列行为和活动：（一）围垦河道和滩地；（二）在水域内采砂、取土；（三）从事围网、网箱养殖和畜禽养殖；（四）设置船舶停靠区（场）、锚地，设置水上餐饮、娱乐设施（场所），从事旅游活动；（五）可能污染饮用水水体的其他行为和活动；（六）法律、法规禁止的其他行为和活动。
连续编号分项核对·列举事项的分项归属
-/
def check_91529792f64c_12 : Rule :=
  ⟨"在饮（备）用水水源二级保护区除准保护区规定的禁止行为和活动外，还禁止下列行为和活动：", .candidate, ["围垦河道和滩地", "在水域内采砂、取土", "从事围网、网箱养殖和畜禽养殖", "设置船舶停靠区（场）、锚地，设置水上餐饮、娱乐设施（场所），从事旅游活动", "可能污染饮用水水体的其他行为和活动", "法律、法规禁止的其他行为和活动"]⟩
theorem rule_91529792f64c_12 (e : Evidence) :
    confirmed check_91529792f64c_12 e = true ↔ e.sameCase = true ∧ e.common check_91529792f64c_12.head = .yes ∧
      (∃ s ∈ check_91529792f64c_12.items, matched check_91529792f64c_12 e s = true) ∧
      (requiresAll check_91529792f64c_12.mode = true → ∀ s ∈ check_91529792f64c_12.items, accounted check_91529792f64c_12 e s = true) :=
  confirmed_iff check_91529792f64c_12 e
set_option maxRecDepth 4096 in
example : tests check_91529792f64c_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十五条（节选）　电力设施的保护范围包括：（一）用电计量装置、用电信息采集与控制装置、电力交易运营系统及其有关辅助设施；（二）集中式风力发电、集中式太阳能发电、生物质能发电等可再生能源和清洁能源发电设施及其电网接入系统；（三）电网侧储能装置、港口岸基供电装置、充换电站及其有关辅助设施、电网连接装置；（四）法律、法规规定的其他电力设施。
连续编号分项核对·列举事项的分项归属
-/
def check_60f694c8ea35_15 : Rule :=
  ⟨"电力设施的保护范围包括：", .candidate, ["用电计量装置、用电信息采集与控制装置、电力交易运营系统及其有关辅助设施", "集中式风力发电、集中式太阳能发电、生物质能发电等可再生能源和清洁能源发电设施及其电网接入系统", "电网侧储能装置、港口岸基供电装置、充换电站及其有关辅助设施、电网连接装置", "法律、法规规定的其他电力设施"]⟩
theorem rule_60f694c8ea35_15 (e : Evidence) :
    confirmed check_60f694c8ea35_15 e = true ↔ e.sameCase = true ∧ e.common check_60f694c8ea35_15.head = .yes ∧
      (∃ s ∈ check_60f694c8ea35_15.items, matched check_60f694c8ea35_15 e s = true) ∧
      (requiresAll check_60f694c8ea35_15.mode = true → ∀ s ∈ check_60f694c8ea35_15.items, accounted check_60f694c8ea35_15 e s = true) :=
  confirmed_iff check_60f694c8ea35_15 e
set_option maxRecDepth 4096 in
example : tests check_60f694c8ea35_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十六条（节选）　下列区域为电力设施保护区：（一）不足1千伏非绝缘架空电力线路的保护区为，导线边线向外侧水平延伸二米并垂直于地面所形成的两平行面内的区域；（二）±800千伏、1000千伏架空电力线路在一般地区的保护区为，导线边线向外侧水平延伸三十米并垂直于地面所形成的两平行面内的区域；在厂矿、城镇等人口密集地区的保护区为，导线边线在最大计算风偏后的水平距离和风偏后距离建筑物十五米安全距离之和，并垂直于地面所形成的两平行面内的区域；（三）法律、法规规定的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_60f694c8ea35_16 : Rule :=
  ⟨"下列区域为电力设施保护区：", .candidate, ["不足1千伏非绝缘架空电力线路的保护区为，导线边线向外侧水平延伸二米并垂直于地面所形成的两平行面内的区域", "±800千伏、1000千伏架空电力线路在一般地区的保护区为，导线边线向外侧水平延伸三十米并垂直于地面所形成的两平行面内的区域；在厂矿、城镇等人口密集地区的保护区为，导线边线在最大计算风偏后的水平距离和风偏后距离建筑物十五米安全距离之和，并垂直于地面所形成的两平行面内的区域", "法律、法规规定的其他区域"]⟩
theorem rule_60f694c8ea35_16 (e : Evidence) :
    confirmed check_60f694c8ea35_16 e = true ↔ e.sameCase = true ∧ e.common check_60f694c8ea35_16.head = .yes ∧
      (∃ s ∈ check_60f694c8ea35_16.items, matched check_60f694c8ea35_16 e s = true) ∧
      (requiresAll check_60f694c8ea35_16.mode = true → ∀ s ∈ check_60f694c8ea35_16.items, accounted check_60f694c8ea35_16 e s = true) :=
  confirmed_iff check_60f694c8ea35_16 e
set_option maxRecDepth 4096 in
example : tests check_60f694c8ea35_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
