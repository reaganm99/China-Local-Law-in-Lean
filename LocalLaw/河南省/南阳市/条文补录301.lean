import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文
第二条　本市行政区域内促进中医药产业发展等活动，适用本条例。
地域和事项 · 「本市行政区域内促进中医药产业发展等活动，适用本条例。」
-/
def domain_2c20fe55a4cf_2 : Domain := ⟨"河南省", "南阳市", "促进中医药产业发展等活动", false⟩
def check_2c20fe55a4cf_2 := route domain_2c20fe55a4cf_2
theorem rule_2c20fe55a4cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c20fe55a4cf_2 p c fact other = .included ↔ territory domain_2c20fe55a4cf_2 p c ∧
    fact domain_2c20fe55a4cf_2.subject = .yes ∧ (domain_2c20fe55a4cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c20fe55a4cf_2 p c fact other
example : check_2c20fe55a4cf_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_2c20fe55a4cf_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c20fe55a4cf_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第二条　本市行政区域内中小学校、幼儿园的规划和建设，适用本条例。
本条例所称中小学校，是指小学、初中、普通高中和完全学校。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划和建设，适用本条例。」
-/
def domain_190ef75e96d2_2 : Domain := ⟨"河南省", "南阳市", "中小学校、幼儿园的规划和建设", false⟩
def check_190ef75e96d2_2 := route domain_190ef75e96d2_2
theorem rule_190ef75e96d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_190ef75e96d2_2 p c fact other = .included ↔ territory domain_190ef75e96d2_2 p c ∧
    fact domain_190ef75e96d2_2.subject = .yes ∧ (domain_190ef75e96d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_190ef75e96d2_2 p c fact other
example : check_190ef75e96d2_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_190ef75e96d2_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_190ef75e96d2_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第十三条　经批准的中小学校、幼儿园布局规划应当纳入城市、镇控制性详细规划予以落实，纳入乡规划、村庄规划统筹实施，任何单位和个人不得擅自变更。
确需修改的，组织编制机关应当履行下列程序：
（一）组织专家对修改的必要性和可行性进行论证；
（二）在本地主要媒体上公示或者采用其他方式征求公众意见，并组织听证；
（三）依法提出修改建议并附论证、公示和听证等材料；
（四）经同级人民代表大会常务委员会批准。
中小学校、幼儿园布局规划修改后，应当由本级人民政府重新公布。
分项义务 · 「确需修改的，组织编制机关应当履行下列程序：」
-/
def check_190ef75e96d2_13 := review .obligation 4
theorem rule_190ef75e96d2_13 (xs : List Item) :
    check_190ef75e96d2_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_190ef75e96d2_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_190ef75e96d2_13 (List.replicate 4 .yes) = .clear := by decide
example : check_190ef75e96d2_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_190ef75e96d2_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第二十六条　在中小学校、幼儿园周边进行规划建设，应当遵守下列规定：
（一）周边五十米范围内，不得规划建设废弃物分类、收集、转运场所；
（二）周边二百米范围内，不得设立互联网上网服务营业场所、彩票销售等影响正常教学秩序和中小学生、学龄前儿童身心健康的经营性场所；
（三）周边一千米范围内，不得规划建设看守所、强制戒毒所、监狱等羁押场所、传染病医院、畜禽养殖场所、污水处理厂和高噪声企业；
（四）周边二千米范围内，不得规划建设殡仪馆、垃圾填埋场；
（五）不得进行其他可能影响中小学校、幼儿园教学秩序和安全的规划建设。
分项义务 · 「在中小学校、幼儿园周边进行规划建设，应当遵守下列规定：」
-/
def check_190ef75e96d2_26 := review .obligation 5
theorem rule_190ef75e96d2_26 (xs : List Item) :
    check_190ef75e96d2_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_190ef75e96d2_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_190ef75e96d2_26 (List.replicate 5 .yes) = .clear := by decide
example : check_190ef75e96d2_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_190ef75e96d2_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第十八条　公共停车场经营者应当遵守下列规定：
（一）在停车场出入口显著位置设置停车场信息公示牌，公示收费主体、收费依据、收费标准、停车泊位数量和投诉方式及经营者联系方式等信息；
（二）实行停车场智能化管理，将相关信息实时接入全市统一的停车信息管理和服务系统；
（三）电子计时计费装置依法经检定合格；
（四）按照规定收取停车费用；
（五）提供电子收费和现金收费服务，满足多元化支付需求；
（六）维护停车场场地、标志、标线及交通安全设施，并保持正常使用；
（七）保持新能源汽车充电设施正常运行；
（八）维护停车场内车辆停放秩序和行驶秩序，不得在停车场内从事影响车辆行驶和停放的活动；
（九）做好停车场防火、防盗、防汛等安全防范工作，发生火灾、盗窃、汛情、场内交通事故等情况时，应当依法采取紧急措施并及时向有关部门报告；
（十）定期清点停车场内车辆，发现长期停放或者状况异常的车辆，及时向公安机关报告；
（十一）法律、法规的其他规定。
分项义务 · 「公共停车场经营者应当遵守下列规定：」
-/
def check_076b07001083_18 := review .obligation 11
theorem rule_076b07001083_18 (xs : List Item) :
    check_076b07001083_18 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_076b07001083_18 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_076b07001083_18 (List.replicate 11 .yes) = .clear := by decide
example : check_076b07001083_18 (List.replicate 11 .unknown) = .pending := by decide
example : check_076b07001083_18 (List.replicate 10 .no) = .wrongCount := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第十九条　公共停车场车辆停放者应当遵守下列规定：
（一）遵守停车场管理制度，服从工作人员指挥，在划定的车位内有序停放车辆；
（二）不得在消防通道、人行通道、停车场出入口停放车辆，不得影响消防设施使用；
（三）按照规定支付停车费用；
（四）不得停放装载易燃、易爆、剧毒、放射性或者其他危险物品的车辆；
（五）非行动不便的残疾人、老年人、孕妇、婴幼儿等驾驶或者乘坐的车辆，不得占用无障碍停车泊位；
（六）法律、法规的其他规定。
分项义务 · 「公共停车场车辆停放者应当遵守下列规定：」
-/
def check_076b07001083_19 := review .obligation 6
theorem rule_076b07001083_19 (xs : List Item) :
    check_076b07001083_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_076b07001083_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_076b07001083_19 (List.replicate 6 .yes) = .clear := by decide
example : check_076b07001083_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_076b07001083_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第二十二条　道路停车泊位设置应当遵守下列规定：
（一）按照国家标准设置标志和施划标线，对停车泊位进行编号；
（二）设置免费停车泊位的，公安机关应当规定最长停放时限；
（三）撤销停车泊位的，应当及时清除交通标线，恢复原状，并及时向社会公布；
（四）法律、法规的其他规定。
分项义务 · 「道路停车泊位设置应当遵守下列规定：」
-/
def check_076b07001083_22 := review .obligation 4
theorem rule_076b07001083_22 (xs : List Item) :
    check_076b07001083_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_076b07001083_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_076b07001083_22 (List.replicate 4 .yes) = .clear := by decide
example : check_076b07001083_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_076b07001083_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第二十五条　道路停车泊位车辆停放者应当遵守下列规定：
（一）在允许停放的时段、时限和范围内停放车辆；
（二）按照标示方向在标线内停放车辆；
（三）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，应当按照要求驶离；
（四）不得停放装载易燃、易爆、剧毒、放射性或者其他危险物品的车辆；
（五）法律、法规的其他规定。
分项义务 · 「道路停车泊位车辆停放者应当遵守下列规定：」
-/
def check_076b07001083_25 := review .obligation 5
theorem rule_076b07001083_25 (xs : List Item) :
    check_076b07001083_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_076b07001083_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_076b07001083_25 (List.replicate 5 .yes) = .clear := by decide
example : check_076b07001083_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_076b07001083_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第二十六条　任何单位和个人不得实施下列行为：
（一）擅自设置、毁损、撤除道路停车泊位标志、标线、标牌；
（二）在道路停车管理设施上涂抹、刻划或者张贴、悬挂广告、招牌、标语等物品；
（三）破坏道路停车泊位设备、设施；
（四）在道路停车泊位设置地桩、地锁等障碍物；
（五）擅自收取停车费用；
（六）违反法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_076b07001083_26 := review .prohibition 6
theorem rule_076b07001083_26 (xs : List Item) :
    check_076b07001083_26 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_076b07001083_26 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_076b07001083_26 (List.replicate 6 .no) = .clear := by decide
example : check_076b07001083_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_076b07001083_26 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第十一条　道路两侧建筑物、构筑物的容貌应当符合下列规定：
（一）建筑物、构筑物保持整洁、完好、美观，出现结构损坏、墙面剥离或者外立面污损的，及时修缮、维护和清理；
（二）建筑物的顶部、阳（平）台、窗外，不得堆放、吊挂、晾晒有碍城市容貌或者影响安全的物品；
（三）建筑物封闭阳（平）台、安装防盗窗不得超出建筑物的设计外沿；
（四）建筑物外立面或者顶部安装空调外机、遮阳篷、太阳能板（管）的，应当规范设置；
（五）建筑物沿街立面不得违规开门、开窗或者窗改门；
（六）国家规定的其他容貌标准。
分项义务 · 「道路两侧建筑物、构筑物的容貌应当符合下列规定：」
-/
def check_3e99cd823179_11 := review .obligation 6
theorem rule_3e99cd823179_11 (xs : List Item) :
    check_3e99cd823179_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3e99cd823179_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3e99cd823179_11 (List.replicate 6 .yes) = .clear := by decide
example : check_3e99cd823179_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_3e99cd823179_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第十五条　道路及其公共设施的容貌应当符合下列规定：
（一）道路路面平坦、完好，坡道、盲道等无障碍设施畅通、完好，道缘石整齐、无缺损；
（二）交通护栏、隔离设施、交通指示牌、照明等设施整洁、完好；
（三）雨箅、井（箱）盖等齐全、完好、正位，并标明产权单位；
（四）道路两侧和公共场所设置的体育器械、报刊栏、公共信息栏、雕塑等设施整洁、完好、安全、美观。
道路及其公共设施出现污损、移位、缺失的，产权单位或者管理单位应当及时清洗、维修、更换；无法及时维修、更换的，应当立即采取有效的安全防护措施。
分项义务 · 「道路及其公共设施的容貌应当符合下列规定：」
-/
def check_3e99cd823179_15 := review .obligation 4
theorem rule_3e99cd823179_15 (xs : List Item) :
    check_3e99cd823179_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3e99cd823179_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3e99cd823179_15 (List.replicate 4 .yes) = .clear := by decide
example : check_3e99cd823179_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_3e99cd823179_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第二十二条　城市水域应当符合下列规定：
（一）水域保持清洁，水面无漂浮垃圾、杂物；
（二）坡岸、护栏、涵闸、泵站、亲水平台、码头、沿河景观带等设施的外观与周围环境协调，无违规悬挂物品，无积存污物、垃圾；
（三）各类船舶外观容貌整洁。
分项义务 · 「城市水域应当符合下列规定：」
-/
def check_3e99cd823179_22 := review .obligation 3
theorem rule_3e99cd823179_22 (xs : List Item) :
    check_3e99cd823179_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3e99cd823179_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3e99cd823179_22 (List.replicate 3 .yes) = .clear := by decide
example : check_3e99cd823179_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_3e99cd823179_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第二十四条　房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：
（一）建设项目开工前，在施工现场周边设置硬质围挡并进行维护；暂未开工的建设用地，对裸露地面进行覆盖；超过三个月未开工的，应当采取绿化、铺装或者遮盖等防尘措施；
（二）在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染控制措施、举报电话等信息；
（三）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路以及出口周边的道路不得存留建筑垃圾和泥土；
（四）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效措施进行抑尘；
（五）对在施工工地内堆放的水泥、灰土、砂石等易产生扬尘污染的物料，以及工地堆存的建筑垃圾、工程渣土、建筑土方应当采取遮盖、密闭或者其他抑尘措施，建筑垃圾应当及时清运，不得无许可证清运和随意倾倒；
（六）规模以上施工工地应当安装在线监测和视频监控，并与当地行业主管部门联网；
（七）其他应当采取的防尘措施。
分项义务 · 「房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：」
-/
def check_3c1549533e0f_24 := review .obligation 7
theorem rule_3c1549533e0f_24 (xs : List Item) :
    check_3c1549533e0f_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3c1549533e0f_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3c1549533e0f_24 (List.replicate 7 .yes) = .clear := by decide
example : check_3c1549533e0f_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_3c1549533e0f_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文
第二条　本市行政区域内的学校食品安全管理，适用本规定。
本规定所称学校，包括实施学历教育的各级各类学校、幼儿园。
本规定所称学校供餐单位，包括学校自营食堂、承包经营企业和校外供餐单位。
地域和事项 · 「本市行政区域内的学校食品安全管理，适用本规定。」
-/
def domain_8770546c87ce_2 : Domain := ⟨"河南省", "南阳市", "的学校食品安全管理", false⟩
def check_8770546c87ce_2 := route domain_8770546c87ce_2
theorem rule_8770546c87ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8770546c87ce_2 p c fact other = .included ↔ territory domain_8770546c87ce_2 p c ∧
    fact domain_8770546c87ce_2.subject = .yes ∧ (domain_8770546c87ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8770546c87ce_2 p c fact other
example : check_8770546c87ce_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_8770546c87ce_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8770546c87ce_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文
第二条　本市行政区域内的居民住宅区消防安全管理，适用本条例。
本条例所称居民住宅区，是指提供家庭居住使用的建筑及配套的设施、设备和相关场地，包括城镇居民住宅区、农村居民集中居住区等。
地域和事项 · 「本市行政区域内的居民住宅区消防安全管理，适用本条例。」
-/
def domain_70fb1203820c_2 : Domain := ⟨"河南省", "南阳市", "的居民住宅区消防安全管理", false⟩
def check_70fb1203820c_2 := route domain_70fb1203820c_2
theorem rule_70fb1203820c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70fb1203820c_2 p c fact other = .included ↔ territory domain_70fb1203820c_2 p c ∧
    fact domain_70fb1203820c_2.subject = .yes ∧ (domain_70fb1203820c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70fb1203820c_2 p c fact other
example : check_70fb1203820c_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_70fb1203820c_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70fb1203820c_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文
第十三条　市、县（市、区）人民政府消防救援机构应当履行下列职责：
（一）加强消防法律、法规的宣传，督促、指导、协助有关单位做好消防宣传教育工作；
（二）指导乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门履行消防安全职责；
（三）对居民住宅区中性质重要、功能复杂、规模大、消防安全技术要求高的消防安全重点单位实施消防监督检查，处理消防安全违法行为；
（四）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府消防救援机构应当履行下列职责：」
-/
def check_70fb1203820c_13 := review .obligation 4
theorem rule_70fb1203820c_13 (xs : List Item) :
    check_70fb1203820c_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_70fb1203820c_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_70fb1203820c_13 (List.replicate 4 .yes) = .clear := by decide
example : check_70fb1203820c_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_70fb1203820c_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文
第十四条　市、县（市、区）人民政府住房城乡建设部门应当履行下列职责：
（一）负责居民住宅区内特殊建设工程的消防设计审查、消防验收以及其他建设工程的消防验收备案与抽查；
（二）负责居民住宅外墙保温材料的监督管理；
（三）指导、督促物业服务人按照合同约定履行消防安全职责；
（四）指导业主依照有关规定使用专项维修资金对共用的消防设施进行维修、更新和改造；
（五）依法查处居民住宅区在建工程消防安全违法行为；
（六）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府住房城乡建设部门应当履行下列职责：」
-/
def check_70fb1203820c_14 := review .obligation 6
theorem rule_70fb1203820c_14 (xs : List Item) :
    check_70fb1203820c_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_70fb1203820c_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_70fb1203820c_14 (List.replicate 6 .yes) = .clear := by decide
example : check_70fb1203820c_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_70fb1203820c_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文
第十六条　村（居）民委员会应当履行下列职责：
（一）确定消防安全管理人，建立消防工作档案，制定防火安全公约，开展防火宣传教育、防火安全检查巡查、消防演练和初起火灾扑救等工作；
（二）按照规定建立微型消防站，配备必要的消防器材；
（三）协助消防救援机构及有关部门进行火灾扑救、火灾现场保护和火灾事故处理；
（四）对空巢老人和独居残疾人、瘫痪病人等人员登记造册，帮助其排查消除火灾隐患，必要时请有关部门和机构予以帮助；
（五）法律、法规规定的其他职责。
分项义务 · 「村（居）民委员会应当履行下列职责：」
-/
def check_70fb1203820c_16 := review .obligation 5
theorem rule_70fb1203820c_16 (xs : List Item) :
    check_70fb1203820c_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_70fb1203820c_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_70fb1203820c_16 (List.replicate 5 .yes) = .clear := by decide
example : check_70fb1203820c_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_70fb1203820c_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第二条　本市行政区域内文物保护及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内文物保护及其相关活动，适用本条例。」
-/
def domain_c1b4f83ac9bc_2 : Domain := ⟨"河南省", "南阳市", "文物保护及其相关活动", false⟩
def check_c1b4f83ac9bc_2 := route domain_c1b4f83ac9bc_2
theorem rule_c1b4f83ac9bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1b4f83ac9bc_2 p c fact other = .included ↔ territory domain_c1b4f83ac9bc_2 p c ∧
    fact domain_c1b4f83ac9bc_2.subject = .yes ∧ (domain_c1b4f83ac9bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1b4f83ac9bc_2 p c fact other
example : check_c1b4f83ac9bc_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_c1b4f83ac9bc_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1b4f83ac9bc_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文
第二条　本市行政区域内月季产业发展促进等活动，适用本条例。
地域和事项 · 「本市行政区域内月季产业发展促进等活动，适用本条例。」
-/
def domain_16e515d3cf45_2 : Domain := ⟨"河南省", "南阳市", "月季产业发展促进等活动", false⟩
def check_16e515d3cf45_2 := route domain_16e515d3cf45_2
theorem rule_16e515d3cf45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16e515d3cf45_2 p c fact other = .included ↔ territory domain_16e515d3cf45_2 p c ∧
    fact domain_16e515d3cf45_2.subject = .yes ∧ (domain_16e515d3cf45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16e515d3cf45_2 p c fact other
example : check_16e515d3cf45_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_16e515d3cf45_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16e515d3cf45_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文
第二条　本条例适用于本市行政区域内河湖及其工程设施的保护与管理。
本条例所称河湖包括河流、湖泊、水库、人工水道及其水体。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内河湖及其工程设施的保护与管理。」
-/
def domain_3ecf2e2ebba4_2 : Domain := ⟨"河南省", "南阳市", "河湖及其工程设施的保护与管理", false⟩
def check_3ecf2e2ebba4_2 := route domain_3ecf2e2ebba4_2
theorem rule_3ecf2e2ebba4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ecf2e2ebba4_2 p c fact other = .included ↔ territory domain_3ecf2e2ebba4_2 p c ∧
    fact domain_3ecf2e2ebba4_2.subject = .yes ∧ (domain_3ecf2e2ebba4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ecf2e2ebba4_2 p c fact other
example : check_3ecf2e2ebba4_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_3ecf2e2ebba4_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ecf2e2ebba4_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文
第二条　本市行政区域内的生态文明建设，适用本条例。
本条例所称生态文明，是指树立尊重自然、顺应自然和保护自然的理念，遵循人与自然和谐发展的客观规律，实现人与自然和谐共生、良性循环、全面发展、持续繁荣的社会形态。
本条例所称生态文明建设，是指为实现生态文明而从事的各项建设及其相关活动。
地域和事项 · 「本市行政区域内的生态文明建设，适用本条例。」
-/
def domain_1626f539fee1_2 : Domain := ⟨"河南省", "南阳市", "的生态文明建设", false⟩
def check_1626f539fee1_2 := route domain_1626f539fee1_2
theorem rule_1626f539fee1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1626f539fee1_2 p c fact other = .included ↔ territory domain_1626f539fee1_2 p c ∧
    fact domain_1626f539fee1_2.subject = .yes ∧ (domain_1626f539fee1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1626f539fee1_2 p c fact other
example : check_1626f539fee1_2 "河南省" "南阳市" (fun _ => .yes) .no = .included := by decide
example : check_1626f539fee1_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1626f539fee1_2 "河南省" "南阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第二十条　电梯乘用人应当遵守电梯安全注意事项和警示标志的要求，不得实施下列行为：
（一）乘用明示处于非正常状态的电梯；
（二）超过额定载荷使用电梯；
（三）在电梯内嬉戏、打闹、蹦跳、吸烟，或者在运行的自动扶梯、自动人行道攀爬、逆行以及在其出入口滞留；
（四）采用非正常手段开启电梯层门、轿厢门；
（五）破坏电梯安全标识、救援标识、零部件和其他附属设施；
（六）使用载人电梯运载电动车或者蓄电池；
（七）在电梯轿厢内遗撒建筑（装修）垃圾、生活垃圾，便溺；
（八）非紧急状态下使用紧急停止装置；
（九）其他影响电梯安全运行的行为。
分项禁止 · 「电梯乘用人应当遵守电梯安全注意事项和警示标志的要求，不得实施下列行为：」
-/
def check_21708708c562_20 := review .prohibition 9
theorem rule_21708708c562_20 (xs : List Item) :
    check_21708708c562_20 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_21708708c562_20 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_21708708c562_20 (List.replicate 9 .no) = .clear := by decide
example : check_21708708c562_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_21708708c562_20 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第十五条　在饮用水水源二级保护区内，除遵守本条例第十四条规定外，还禁止下列行为：
（一）设置排污口；
（二）建设畜禽养殖场、养殖小区；
（三）新建、改建、扩建排放污染物的建设项目；
（四）擅自从事网箱养殖活动；
（五）从事未采取有效措施防止污染饮用水水体的旅游、餐饮等活动；
（六）法律、法规规定的其他禁止行为。
已建成的排放污染物的建设项目，由县级以上人民政府依法组织拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除遵守本条例第十四条规定外，还禁止下列行为：」
-/
def check_041fa2996583_15 := review .prohibition 6
theorem rule_041fa2996583_15 (xs : List Item) :
    check_041fa2996583_15 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_041fa2996583_15 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_041fa2996583_15 (List.replicate 6 .no) = .clear := by decide
example : check_041fa2996583_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_041fa2996583_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第十六条　在饮用水水源一级保护区内，除遵守本条例第十四条、第十五条第一、二项规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施、防汛设施和保护水源无关的建设项目；
（二）从事网箱养殖、围汊养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动；
（三）法律、法规规定的其他禁止行为。
已建成的与供水设施、防汛设施和保护水源无关的建设项目，由县级以上人民政府依法组织拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除遵守本条例第十四条、第十五条第一、二项规定外，还禁止下列行为：」
-/
def check_041fa2996583_16 := review .prohibition 3
theorem rule_041fa2996583_16 (xs : List Item) :
    check_041fa2996583_16 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_041fa2996583_16 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_041fa2996583_16 (List.replicate 3 .no) = .clear := by decide
example : check_041fa2996583_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_041fa2996583_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第十八条　市、县（市）、区人民政府履行下列职责：
（一）制定区域水环境保护目标和方案并组织实施；
（二）负责水环境保护目标考核评价，落实水环境质量责任制；
（三）负责辖区内污水处理厂、污泥处置场、垃圾处理场等环境保护设施的建设、运行和管理；
（四）负责辖区内固体废物的收集、运输和无害化处理，依法处置危险废物；
（五）依法应当履行的其他职责。
分项义务 · 「市、县（市）、区人民政府履行下列职责：」
-/
def check_041fa2996583_18 := review .obligation 5
theorem rule_041fa2996583_18 (xs : List Item) :
    check_041fa2996583_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_041fa2996583_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_041fa2996583_18 (List.replicate 5 .yes) = .clear := by decide
example : check_041fa2996583_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_041fa2996583_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第二十三条　生态环境主管部门履行下列职责：
（一）负责水环境保护综合协调工作；
（二）组织编制和实施水环境保护规划；
（三）负责饮用水水源地水质监测、评估和信息发布；
（四）依法做好水污染事故应急准备、应急处置和事后恢复等工作；
（五）依法应当履行的其他职责。
分项义务 · 「生态环境主管部门履行下列职责：」
-/
def check_041fa2996583_23 := review .obligation 5
theorem rule_041fa2996583_23 (xs : List Item) :
    check_041fa2996583_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_041fa2996583_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_041fa2996583_23 (List.replicate 5 .yes) = .clear := by decide
example : check_041fa2996583_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_041fa2996583_23 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
