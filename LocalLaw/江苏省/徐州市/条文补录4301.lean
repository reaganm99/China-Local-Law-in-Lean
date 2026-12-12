import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十六条（节选）　公共停车场、专用停车场应当具备下列条件:（一）有照明、通讯、排水、通风、消防、监控等设施；（二）有符合设置标准和设计规范的标志、标线以及交通安全设施；（三）有符合停车场建设规范的残疾人停车泊位；（四）有符合有关标准配建的电动汽车充电设施；（五）有符合停车场设计规范要求的出入口闸机；（六）法律、法规和相关技术规范规定的其他条件。
逐项履行核对
-/
def check_afc6089e8fc8_16 : Rule := ⟨.duty, "公共停车场、专用停车场应当具备下列条件:", ["有照明、通讯、排水、通风、消防、监控等设施", "有符合设置标准和设计规范的标志、标线以及交通安全设施", "有符合停车场建设规范的残疾人停车泊位", "有符合有关标准配建的电动汽车充电设施", "有符合停车场设计规范要求的出入口闸机", "法律、法规和相关技术规范规定的其他条件"]⟩
theorem rule_afc6089e8fc8_16 (e : Evidence) (k : Nat) (s : String) (h : check_afc6089e8fc8_16.items[k]? = some s) :
    (review check_afc6089e8fc8_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_afc6089e8fc8_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_afc6089e8fc8_16 e k s h, applicable check_afc6089e8fc8_16 e k s h⟩
example : probes check_afc6089e8fc8_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第三十三条（节选）　巡游车驾驶员在运营中不得有下列拒载乘客的行为：（一）在停车候客站点或者准停路段停车候客时，拒绝乘客运送要求的；（二）在机场、车站、旅游景区及其他客流集中地方专用候客区域不服从载客调配的；（三）开启空车待租标志灯，在得知乘客去向后不提供运送服务的；（四）接受电召、网络等服务预约后，无正当理由取消预约订单或者未按照承诺提供服务的；（五）其他无正当理由拒载乘客的。
逐项禁令核对
-/
def check_c6581baf50d3_33 : Rule := ⟨.prohibition, "巡游车驾驶员在运营中不得有下列拒载乘客的行为：", ["在停车候客站点或者准停路段停车候客时，拒绝乘客运送要求的", "在机场、车站、旅游景区及其他客流集中地方专用候客区域不服从载客调配的", "开启空车待租标志灯，在得知乘客去向后不提供运送服务的", "接受电召、网络等服务预约后，无正当理由取消预约订单或者未按照承诺提供服务的", "其他无正当理由拒载乘客的"]⟩
theorem rule_c6581baf50d3_33 (e : Evidence) (k : Nat) (s : String) (h : check_c6581baf50d3_33.items[k]? = some s) :
    (review check_c6581baf50d3_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c6581baf50d3_33 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c6581baf50d3_33 e k s h, applicable check_c6581baf50d3_33 e k s h⟩
example : probes check_c6581baf50d3_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十六条（节选）　中小学（幼儿园）依法行使下列权利：（一）安排教学计划、运用教学方式、组织研训活动、实施教学评价；（二）严肃校规校纪，合理实施教育惩戒，加强对学生的教育管理；（三）设置内设机构，选聘中层管理人员；（四）提出教师招聘需求和岗位条件，参与面试、考察、确定拟聘用人员；（五）分配奖励性绩效工资；（六）提出年度预算建议，执行批准的预算项目，对预算资金进行全过程绩效管理；（七）管理、使用学校经费，使用社会捐资助学经费；（八）拒绝任何组织和个人对教育教学活动的非法干涉；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_66676db82969_36 : Rule := ⟨.right, "中小学（幼儿园）依法行使下列权利：", ["安排教学计划、运用教学方式、组织研训活动、实施教学评价", "严肃校规校纪，合理实施教育惩戒，加强对学生的教育管理", "设置内设机构，选聘中层管理人员", "提出教师招聘需求和岗位条件，参与面试、考察、确定拟聘用人员", "分配奖励性绩效工资", "提出年度预算建议，执行批准的预算项目，对预算资金进行全过程绩效管理", "管理、使用学校经费，使用社会捐资助学经费", "拒绝任何组织和个人对教育教学活动的非法干涉", "法律、法规规定的其他权利"]⟩
theorem rule_66676db82969_36 (e : Evidence) (k : Nat) (s : String) (h : check_66676db82969_36.items[k]? = some s) :
    (review check_66676db82969_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_66676db82969_36 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_66676db82969_36 e k s h, applicable check_66676db82969_36 e k s h⟩
example : probes check_66676db82969_36 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶，应当采取下列扬尘污染防治措施：（一）采取密闭或者其他措施防止物料遗撒；（二）运输车辆冲洗干净后方可上路行驶；（三）按照规定路线行驶。
逐项履行核对
-/
def check_daf7360b461e_20 : Rule := ⟨.duty, "运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶，应当采取下列扬尘污染防治措施：", ["采取密闭或者其他措施防止物料遗撒", "运输车辆冲洗干净后方可上路行驶", "按照规定路线行驶"]⟩
theorem rule_daf7360b461e_20 (e : Evidence) (k : Nat) (s : String) (h : check_daf7360b461e_20.items[k]? = some s) :
    (review check_daf7360b461e_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_daf7360b461e_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_daf7360b461e_20 e k s h, applicable check_daf7360b461e_20 e k s h⟩
example : probes check_daf7360b461e_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十一条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）遵守经营服务者设置的引导标识，依次排队；（二）合理选择场地和时间开展广场舞、健步走等娱乐、健身活动，控制音量，避免干扰他人；（三）经营活动避免妨碍公共秩序和公共交通；（四）观看电影、文艺演出、体育比赛等注重观赏礼仪，服从现场管理；（五）乘坐公共交通工具、电梯先出后进，使用楼梯、自动扶梯时靠其右侧上下；（六）在公共场所使用电子设备时避免外放声音干扰他人；（七）其他维护公共秩序的行为规范。
逐项履行核对
-/
def check_ff3fe3fcde9a_11 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列行为规范：", ["遵守经营服务者设置的引导标识，依次排队", "合理选择场地和时间开展广场舞、健步走等娱乐、健身活动，控制音量，避免干扰他人", "经营活动避免妨碍公共秩序和公共交通", "观看电影、文艺演出、体育比赛等注重观赏礼仪，服从现场管理", "乘坐公共交通工具、电梯先出后进，使用楼梯、自动扶梯时靠其右侧上下", "在公共场所使用电子设备时避免外放声音干扰他人", "其他维护公共秩序的行为规范"]⟩
theorem rule_ff3fe3fcde9a_11 (e : Evidence) (k : Nat) (s : String) (h : check_ff3fe3fcde9a_11.items[k]? = some s) :
    (review check_ff3fe3fcde9a_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff3fe3fcde9a_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ff3fe3fcde9a_11 e k s h, applicable check_ff3fe3fcde9a_11 e k s h⟩
example : probes check_ff3fe3fcde9a_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十五条（节选）　公民应当文明出行，遵守下列行为规范:（一）乘坐公共交通工具时不抢座、霸座，不嬉戏、打闹、拉扯等影响驾驶人安全驾驶；（二）按照道路交通安全管理规定驾驶车辆、使用灯光，不加塞抢行，不随意变道、穿插、超车，不向车外抛撒物品，不以瞬间提速等方式制造噪声；（三）驾驶机动车行经人行横道时主动礼让行人，遇有执行紧急任务的警车、消防车、救护车、工程抢险车时主动让行；（四）步行时在人行道内行走，没有人行道的靠路边行走，不随意横穿道路，不跨越、倚坐道路隔离设施，通过路口或者横穿道路时不浏览、操作电子设备，不嬉戏打闹；（五）不擅自设置、占用、涂改道路停车泊位，不在道路两侧擅自设置地桩、接坡等障碍物；（六）其他文明出行的行为规范。
逐项履行核对
-/
def check_ff3fe3fcde9a_15 : Rule := ⟨.duty, "公民应当文明出行，遵守下列行为规范:", ["乘坐公共交通工具时不抢座、霸座，不嬉戏、打闹、拉扯等影响驾驶人安全驾驶", "按照道路交通安全管理规定驾驶车辆、使用灯光，不加塞抢行，不随意变道、穿插、超车，不向车外抛撒物品，不以瞬间提速等方式制造噪声", "驾驶机动车行经人行横道时主动礼让行人，遇有执行紧急任务的警车、消防车、救护车、工程抢险车时主动让行", "步行时在人行道内行走，没有人行道的靠路边行走，不随意横穿道路，不跨越、倚坐道路隔离设施，通过路口或者横穿道路时不浏览、操作电子设备，不嬉戏打闹", "不擅自设置、占用、涂改道路停车泊位，不在道路两侧擅自设置地桩、接坡等障碍物", "其他文明出行的行为规范"]⟩
theorem rule_ff3fe3fcde9a_15 (e : Evidence) (k : Nat) (s : String) (h : check_ff3fe3fcde9a_15.items[k]? = some s) :
    (review check_ff3fe3fcde9a_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff3fe3fcde9a_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ff3fe3fcde9a_15 e k s h, applicable check_ff3fe3fcde9a_15 e k s h⟩
example : probes check_ff3fe3fcde9a_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十六条（节选）　公民应当文明旅游，遵守下列行为规范:（一）服从景区、景点引导、管理，不从事危及人身财产安全的活动；（二）不破坏、毁损文物古迹、风景名胜等旅游资源；（三）爱护景区、景点公共设施和花草树木，不采摘花果，不攀花折枝；（四）出境旅游自觉维护国家荣誉，不从事有损国家形象的行为；（五）其他文明旅游的行为规范。
逐项履行核对
-/
def check_ff3fe3fcde9a_16 : Rule := ⟨.duty, "公民应当文明旅游，遵守下列行为规范:", ["服从景区、景点引导、管理，不从事危及人身财产安全的活动", "不破坏、毁损文物古迹、风景名胜等旅游资源", "爱护景区、景点公共设施和花草树木，不采摘花果，不攀花折枝", "出境旅游自觉维护国家荣誉，不从事有损国家形象的行为", "其他文明旅游的行为规范"]⟩
theorem rule_ff3fe3fcde9a_16 (e : Evidence) (k : Nat) (s : String) (h : check_ff3fe3fcde9a_16.items[k]? = some s) :
    (review check_ff3fe3fcde9a_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff3fe3fcde9a_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ff3fe3fcde9a_16 e k s h, applicable check_ff3fe3fcde9a_16 e k s h⟩
example : probes check_ff3fe3fcde9a_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第十五条（节选）　老年教育机构享有下列权利：（一）设置管理机构，制定和修订规章制度；（二）制订教学计划，选编教材，实施教育教学活动；（三）进行老年教育研究，开展教学交流和合作办学；（四）自主招收学员，负责学员管理，实施奖励，颁发相应的证书；（五）聘请教学和工作人员，确定其工资收入标准，实施奖惩；（六）管理、使用教育设施和经费；（七）接受捐赠和资助；（八）依法应当享有的其他权利。
逐项权利核对
-/
def check_b254fc823888_15 : Rule := ⟨.right, "老年教育机构享有下列权利：", ["设置管理机构，制定和修订规章制度", "制订教学计划，选编教材，实施教育教学活动", "进行老年教育研究，开展教学交流和合作办学", "自主招收学员，负责学员管理，实施奖励，颁发相应的证书", "聘请教学和工作人员，确定其工资收入标准，实施奖惩", "管理、使用教育设施和经费", "接受捐赠和资助", "依法应当享有的其他权利"]⟩
theorem rule_b254fc823888_15 (e : Evidence) (k : Nat) (s : String) (h : check_b254fc823888_15.items[k]? = some s) :
    (review check_b254fc823888_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b254fc823888_15 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b254fc823888_15 e k s h, applicable check_b254fc823888_15 e k s h⟩
example : probes check_b254fc823888_15 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
