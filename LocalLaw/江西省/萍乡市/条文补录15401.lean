import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第八条（节选）　在公共场所，倡导下列文明行为：（一）衣着整洁，礼貌用语，不喧哗、干扰他人；（二）观看展览、体育比赛、文艺演出、电影等，遵守场馆管理规定和礼仪规范；（三）开展广场舞、室外演唱演奏等文体活动，合理选择活动的时间、地点以及方式，避免影响他人；（四）等候公共服务、使用公共设施、参加公共活动时，相互礼让，依次排队；（五）乘坐公共交通工具时有序上下，主动为老弱病残孕、携带婴幼儿和其他有需要的乘客让座；（六）驾驶机动车时，有序通行，礼让行人；（七）诚实守信，自觉履行法定和约定义务；（八）热情好客，礼貌待人，做文明有礼萍乡人；（九）聚餐用膳，公勺公筷；（十）节俭办理婚丧嫁娶、节庆等事宜；（十一）就医时，遵守医疗秩序，医患相互尊重，协商、依法处理医疗纠纷；（十二）旅游时，尊重当地习俗、传统文化和宗教信仰，爱护文物古迹、旅游设施和环境卫生。
连续编号分项核对·列举事项的分项归属
-/
def check_2555d66fe92e_8 : Rule :=
  ⟨"在公共场所，倡导下列文明行为：", .candidate, ["衣着整洁，礼貌用语，不喧哗、干扰他人", "观看展览、体育比赛、文艺演出、电影等，遵守场馆管理规定和礼仪规范", "开展广场舞、室外演唱演奏等文体活动，合理选择活动的时间、地点以及方式，避免影响他人", "等候公共服务、使用公共设施、参加公共活动时，相互礼让，依次排队", "乘坐公共交通工具时有序上下，主动为老弱病残孕、携带婴幼儿和其他有需要的乘客让座", "驾驶机动车时，有序通行，礼让行人", "诚实守信，自觉履行法定和约定义务", "热情好客，礼貌待人，做文明有礼萍乡人", "聚餐用膳，公勺公筷", "节俭办理婚丧嫁娶、节庆等事宜", "就医时，遵守医疗秩序，医患相互尊重，协商、依法处理医疗纠纷", "旅游时，尊重当地习俗、传统文化和宗教信仰，爱护文物古迹、旅游设施和环境卫生"]⟩
theorem rule_2555d66fe92e_8 (e : Evidence) :
    confirmed check_2555d66fe92e_8 e = true ↔ e.sameCase = true ∧ e.common check_2555d66fe92e_8.head = .yes ∧
      (∃ s ∈ check_2555d66fe92e_8.items, matched check_2555d66fe92e_8 e s = true) ∧
      (requiresAll check_2555d66fe92e_8.mode = true → ∀ s ∈ check_2555d66fe92e_8.items, accounted check_2555d66fe92e_8 e s = true) :=
  confirmed_iff check_2555d66fe92e_8 e
set_option maxRecDepth 4096 in
example : tests check_2555d66fe92e_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第十三条（节选）　电动自行车上道路行驶时应当保持车辆制动器、鸣号装置（车铃）、灯具和夜间反光装置等安全部件完整、安全性能良好，并遵守下列规定：（一）按照交通信号灯、交通标志、交通标线指示通行，服从交通警察指挥，不得超速行驶、逆向行驶；（二）超车时确认有安全距离，不得妨碍被超越的车辆正常行驶；（三）禁止进入高速公路、城市快速路或者其他封闭的机动车专用道；（四）禁止在步行街、人行道等专属行人步行道路行驶；（五）禁止扶身并行、互相追逐、曲折竞驶等妨碍交通安全的行为；（六）禁止以手持方式拨打接听电话或者收发信息、观看手机视频、操作手机软件；（七）禁止牵引动物；（八）禁止向道路上抛洒物品；（九）法律、法规、规章规定电动自行车上道路行驶应当遵守的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_4128eb28702e_13 : Rule :=
  ⟨"电动自行车上道路行驶时应当保持车辆制动器、鸣号装置（车铃）、灯具和夜间反光装置等安全部件完整、安全性能良好，并遵守下列规定：", .duty, ["按照交通信号灯、交通标志、交通标线指示通行，服从交通警察指挥，不得超速行驶、逆向行驶", "超车时确认有安全距离，不得妨碍被超越的车辆正常行驶", "禁止进入高速公路、城市快速路或者其他封闭的机动车专用道", "禁止在步行街、人行道等专属行人步行道路行驶", "禁止扶身并行、互相追逐、曲折竞驶等妨碍交通安全的行为", "禁止以手持方式拨打接听电话或者收发信息、观看手机视频、操作手机软件", "禁止牵引动物", "禁止向道路上抛洒物品", "法律、法规、规章规定电动自行车上道路行驶应当遵守的其他规定"]⟩
theorem rule_4128eb28702e_13 (e : Evidence) :
    confirmed check_4128eb28702e_13 e = true ↔ e.sameCase = true ∧ e.common check_4128eb28702e_13.head = .yes ∧
      (∃ s ∈ check_4128eb28702e_13.items, matched check_4128eb28702e_13 e s = true) ∧
      (requiresAll check_4128eb28702e_13.mode = true → ∀ s ∈ check_4128eb28702e_13.items, accounted check_4128eb28702e_13 e s = true) :=
  confirmed_iff check_4128eb28702e_13 e
set_option maxRecDepth 4096 in
example : tests check_4128eb28702e_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第十六条（节选）　互联网租赁电动自行车企业应当依法规范经营，维护道路交通安全和市容环境秩序，并遵守下列规定：（一）按照县级以上人民政府根据道路交通和停车设施条件确定的辖区总量调控要求投放车辆；（二）对投入使用的车辆统一编号，进行电子注册；（三）运用电子围栏等现代信息技术手段规范承租人依法停放车辆。
连续编号分项核对·逐项要求的履行记录
-/
def check_4128eb28702e_16 : Rule :=
  ⟨"互联网租赁电动自行车企业应当依法规范经营，维护道路交通安全和市容环境秩序，并遵守下列规定：", .duty, ["按照县级以上人民政府根据道路交通和停车设施条件确定的辖区总量调控要求投放车辆", "对投入使用的车辆统一编号，进行电子注册", "运用电子围栏等现代信息技术手段规范承租人依法停放车辆"]⟩
theorem rule_4128eb28702e_16 (e : Evidence) :
    confirmed check_4128eb28702e_16 e = true ↔ e.sameCase = true ∧ e.common check_4128eb28702e_16.head = .yes ∧
      (∃ s ∈ check_4128eb28702e_16.items, matched check_4128eb28702e_16 e s = true) ∧
      (requiresAll check_4128eb28702e_16.mode = true → ∀ s ∈ check_4128eb28702e_16.items, accounted check_4128eb28702e_16 e s = true) :=
  confirmed_iff check_4128eb28702e_16 e
set_option maxRecDepth 4096 in
example : tests check_4128eb28702e_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
