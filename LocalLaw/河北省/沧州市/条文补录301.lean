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

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文
第二十条　公共停车场经营管理者提供停车服务，应当遵守下列规定：
（一）在入口显著位置设置停车场标志、停车场信息公示牌，公示停车场名称、营业执照、服务项目、服务内容和价格或者计价方式以及监督投诉电话；
（二）车位标志、停泊方向标志、车辆进出引导标志应当准确清晰，进出口匝机与城市道路保持安全距离；
（三）工作人员佩戴统一服务标识，引导车辆有序出入和停放，维护场内停放秩序；
（四）建立健全车辆停放、安全保障、设施维护、财务管理、消防等管理制度；
（五）按照技术规范接入智慧泊车城市系统平台，并保持停车场实时动态停车信息管理系统完好有效；
（六）履行停放车辆的保管义务，做好停车场的防火、防盗等安全防范工作，定期排查安全隐患和清点场内车辆，发现可疑车辆或者遇到火灾、交通事故和治安、刑事案件等情况时，立即采取相应处置措施，及时向有关部门报告；
（七）保持场内环境卫生整洁，不得在场内从事影响车辆行驶和停放的活动；
（八）遵守明码标价规定，按照公示的价格收取停放服务费，并出具税务部门监制的发票；
（九）法律、法规的其他规定。
分项义务 · 「公共停车场经营管理者提供停车服务，应当遵守下列规定：」
-/
def check_86ce3c6480e9_20 := review .obligation 9
theorem rule_86ce3c6480e9_20 (xs : List Item) :
    check_86ce3c6480e9_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_86ce3c6480e9_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_86ce3c6480e9_20 (List.replicate 9 .yes) = .clear := by decide
example : check_86ce3c6480e9_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_86ce3c6480e9_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文
第二十一条　在公共停车场停放车辆，应当遵守下列规定：
（一）按照允许停放的车辆类型停放车辆；
（二）遵守管理制度，接受工作人员指挥调度，按照场内交通标志、标线有序停放车辆；
（三）超过免费停放时间，按照公示的价格支付车辆停放服务费；
（四）非残疾人驾驶或者乘坐的机动车不得占用无障碍停车泊位；
（五）不得违规占用人行通道、消防通道或者无障碍通道；
（六）法律、法规的其他规定。
分项义务 · 「在公共停车场停放车辆，应当遵守下列规定：」
-/
def check_86ce3c6480e9_21 := review .obligation 6
theorem rule_86ce3c6480e9_21 (xs : List Item) :
    check_86ce3c6480e9_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_86ce3c6480e9_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_86ce3c6480e9_21 (List.replicate 6 .yes) = .clear := by decide
example : check_86ce3c6480e9_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_86ce3c6480e9_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文
第二条　本市行政区域内地下水的规划、利用、节约、保护和监督管理等活动，适用本条例。
本条例所称地下水，是指赋存于地表以下的水体（含地热水、矿泉水）。
地域和事项 · 「本市行政区域内地下水的规划、利用、节约、保护和监督管理等活动，适用本条例。」
-/
def domain_f5e44d2c5062_2 : Domain := ⟨"河北省", "沧州市", "地下水的规划、利用、节约、保护和监督管理等活动", false⟩
def check_f5e44d2c5062_2 := route domain_f5e44d2c5062_2
theorem rule_f5e44d2c5062_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5e44d2c5062_2 p c fact other = .included ↔ territory domain_f5e44d2c5062_2 p c ∧
    fact domain_f5e44d2c5062_2.subject = .yes ∧ (domain_f5e44d2c5062_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5e44d2c5062_2 p c fact other
example : check_f5e44d2c5062_2 "河北省" "沧州市" (fun _ => .yes) .no = .included := by decide
example : check_f5e44d2c5062_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5e44d2c5062_2 "河北省" "沧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文
第十三条　城市公共汽车客运经营企业应当遵守下列规定：
（一）遵守服务标准、规范、要求等，保证服务质量；
（二）不得将其运营的城市公共交通线路转让、出租或者变相转让、出租给他人运营；
（三）按照核定的线路、站点、车次和时间运营；
（四）按照核准的收费标准收费，提供有效的报销票证，执行有关老年人、残疾人和学生等乘车费用优惠的相关规定；
（五）按照法律、法规规定的标准设置运营线路标识、标牌和相关服务设施；
（六）定期对客运车辆进行维护和检测，保持车辆技术、性能符合运营安全、环保、节能标准；
（七）按照法律、法规的规定投保相应的险种；
（八）法律、法规规定的其他事项。
分项义务 · 「城市公共汽车客运经营企业应当遵守下列规定：」
-/
def check_d18274ccfc10_13 := review .obligation 8
theorem rule_d18274ccfc10_13 (xs : List Item) :
    check_d18274ccfc10_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d18274ccfc10_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d18274ccfc10_13 (List.replicate 8 .yes) = .clear := by decide
example : check_d18274ccfc10_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_d18274ccfc10_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文
第十五条　城市公共汽车客运经营企业直接涉及运营安全的驾驶员、乘务员、调度员、值班员、信号工、通信工等重点岗位人员（以下统称重点岗位人员），应当符合下列条件：
（一）具有履行岗位职责的能力；
（二）无可能危及运营安全的疾病；
（三）无暴力犯罪和吸毒行为记录；
（四）国务院城市公共交通主管部门规定的其他条件。
除符合前款规定条件外，城市公共汽车驾驶员还应当取得相应准驾车型机动车驾驶证。
分项义务 · 「城市公共汽车客运经营企业直接涉及运营安全的驾驶员、乘务员、调度员、值班员、信号工、通信工等重点岗位人员（以下统称重点岗位人员），应当符合下列条件：」
-/
def check_d18274ccfc10_15 := review .obligation 4
theorem rule_d18274ccfc10_15 (xs : List Item) :
    check_d18274ccfc10_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d18274ccfc10_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d18274ccfc10_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d18274ccfc10_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d18274ccfc10_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文
第十七条　驾驶员应当遵守下列规定：
（一）遵守道路交通安全法律、法规，文明行车，不得随意变道，通过人行横道应当礼让行人；
（二）统一着装，规范服务，为老、幼、病、残、孕乘客提供合理帮助，向乘客提示安全注意事项；
（三）载客运营中不得有闲谈、使用手机等妨碍安全驾驶的行为；
（四）按照规定线路行驶，不得私自改道；
（五）不得擅自停止车辆运营；
（六）运营车辆发生故障不能正常行驶时，应安排乘客换乘；
（七）及时对车辆运营中出现的突发情况进行处置；
（八）法律、法规规定的其他事项。
分项义务 · 「驾驶员应当遵守下列规定：」
-/
def check_d18274ccfc10_17 := review .obligation 8
theorem rule_d18274ccfc10_17 (xs : List Item) :
    check_d18274ccfc10_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d18274ccfc10_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d18274ccfc10_17 (List.replicate 8 .yes) = .clear := by decide
example : check_d18274ccfc10_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_d18274ccfc10_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文
第十八条　城市公共汽车客运经营企业经营的车辆，应当符合下列规定：
（一）车辆整洁、设施完好；
（二）配置救生锤、灭火器等安全设备；
（三）安装具有车辆行驶轨迹记录功能的车载设备、接入具备车辆数据传输、处理和管理的智能化系统平台；
（四）设置老、弱、病、残、孕和怀抱婴幼儿的乘客专用座位；
（五）在规定位置张贴运营线路图、运营收费标准、禁烟标志、乘坐规则和投诉联系方式；
（六）法律、法规规定的其他事项。
分项义务 · 「城市公共汽车客运经营企业经营的车辆，应当符合下列规定：」
-/
def check_d18274ccfc10_18 := review .obligation 6
theorem rule_d18274ccfc10_18 (xs : List Item) :
    check_d18274ccfc10_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d18274ccfc10_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d18274ccfc10_18 (List.replicate 6 .yes) = .clear := by decide
example : check_d18274ccfc10_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_d18274ccfc10_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第十条　施工现场建筑垃圾处置责任单位应当遵守下列规定：
（一）对施工现场产生的建筑垃圾进行分类，不得混入工业垃圾、生活垃圾和其他有毒有害垃圾；
（二）建筑垃圾及时清运，对暂时不能清运的采取覆盖、临时绿化等防尘措施；
（三）设置符合要求的车辆冲洗保洁设施，配置专职保洁员，进出施工现场的车辆经冲洗保洁设施处置干净后，方可驶离；
（四）配备与监管部门联网的视频监控设施；
（五）法律、法规规定的其他要求。
分项义务 · 「施工现场建筑垃圾处置责任单位应当遵守下列规定：」
-/
def check_449bf207f876_10 := review .obligation 5
theorem rule_449bf207f876_10 (xs : List Item) :
    check_449bf207f876_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_449bf207f876_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_449bf207f876_10 (List.replicate 5 .yes) = .clear := by decide
example : check_449bf207f876_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_449bf207f876_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第十二条　建筑垃圾运输单位应当遵守下列规定：
（一）不得超出核准范围承运建筑垃圾；
（二）不得将承运的建筑垃圾转包或者分包；
（三）运输车辆驶出施工现场前自觉接受冲洗，车轮不得带泥行驶；
（四）密闭运输，不得沿途丢弃、遗撒建筑垃圾；
（五）随车携带建筑垃圾处置核准文件，自觉接受监督检查；
（六）按照规定的时间、路线和地点运输；
（七）规范使用运输车辆行驶记录、卫星定位等电子装置，驾驶人员安全文明行驶；
（八）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾运输单位应当遵守下列规定：」
-/
def check_449bf207f876_12 := review .obligation 8
theorem rule_449bf207f876_12 (xs : List Item) :
    check_449bf207f876_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_449bf207f876_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_449bf207f876_12 (List.replicate 8 .yes) = .clear := by decide
example : check_449bf207f876_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_449bf207f876_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第十五条　建筑垃圾消纳处置场所运营单位应当遵守下列规定：
（一）按照规定处置或者利用建筑垃圾，不得消纳工业垃圾、生活垃圾和其他有毒有害垃圾；
（二）保持建筑垃圾消纳处置场所相关设备、设施完好，周边环境整洁；
（三）离开建筑垃圾消纳处置场所的车辆应当经冲洗保洁设施处置干净后方可驶离；
（四）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾消纳处置场所运营单位应当遵守下列规定：」
-/
def check_449bf207f876_15 := review .obligation 4
theorem rule_449bf207f876_15 (xs : List Item) :
    check_449bf207f876_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_449bf207f876_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_449bf207f876_15 (List.replicate 4 .yes) = .clear := by decide
example : check_449bf207f876_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_449bf207f876_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第二条　本规定适用于本市行政区域内的大气污染防治。
地域和事项 · 「本规定适用于本市行政区域内的大气污染防治。」
-/
def domain_c1b8c3268ce2_2 : Domain := ⟨"河北省", "沧州市", "的大气污染防治", false⟩
def check_c1b8c3268ce2_2 := route domain_c1b8c3268ce2_2
theorem rule_c1b8c3268ce2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1b8c3268ce2_2 p c fact other = .included ↔ territory domain_c1b8c3268ce2_2 p c ∧
    fact domain_c1b8c3268ce2_2.subject = .yes ∧ (domain_c1b8c3268ce2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1b8c3268ce2_2 p c fact other
example : check_c1b8c3268ce2_2 "河北省" "沧州市" (fun _ => .yes) .no = .included := by decide
example : check_c1b8c3268ce2_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1b8c3268ce2_2 "河北省" "沧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文
第二条　本市行政区域内快递业的规划、服务、安全以及监督管理，适用本条例。
本条例所称快递企业是指经营快递业务的邮政企业和其他快递企业。
地域和事项 · 「本市行政区域内快递业的规划、服务、安全以及监督管理，适用本条例。」
-/
def domain_0f20c2466ad0_2 : Domain := ⟨"河北省", "沧州市", "快递业的规划、服务、安全以及监督管理", false⟩
def check_0f20c2466ad0_2 := route domain_0f20c2466ad0_2
theorem rule_0f20c2466ad0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f20c2466ad0_2 p c fact other = .included ↔ territory domain_0f20c2466ad0_2 p c ∧
    fact domain_0f20c2466ad0_2.subject = .yes ∧ (domain_0f20c2466ad0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f20c2466ad0_2 p c fact other
example : check_0f20c2466ad0_2 "河北省" "沧州市" (fun _ => .yes) .no = .included := by decide
example : check_0f20c2466ad0_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f20c2466ad0_2 "河北省" "沧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_70fe7d2fcdf7_2 : Domain := ⟨"河北省", "沧州市", "的文明行为促进及其相关工作", false⟩
def check_70fe7d2fcdf7_2 := route domain_70fe7d2fcdf7_2
theorem rule_70fe7d2fcdf7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70fe7d2fcdf7_2 p c fact other = .included ↔ territory domain_70fe7d2fcdf7_2 p c ∧
    fact domain_70fe7d2fcdf7_2.subject = .yes ∧ (domain_70fe7d2fcdf7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70fe7d2fcdf7_2 p c fact other
example : check_70fe7d2fcdf7_2 "河北省" "沧州市" (fun _ => .yes) .no = .included := by decide
example : check_70fe7d2fcdf7_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70fe7d2fcdf7_2 "河北省" "沧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第二条　在本市行政区域内从事电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、应急处置以及安全监督管理等活动，适用本条例。
本条例所称电梯，是指动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物的机电设备，包括载人（货）电梯、自动扶梯、自动人行道等。具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「在本市行政区域内从事电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、应急处置以及安全监督管理等活动，适用本条例。」
-/
def domain_729e86370a9c_2 : Domain := ⟨"河北省", "沧州市", "从事电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、应急处置以及安全监督管理等活动", false⟩
def check_729e86370a9c_2 := route domain_729e86370a9c_2
theorem rule_729e86370a9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_729e86370a9c_2 p c fact other = .included ↔ territory domain_729e86370a9c_2 p c ∧
    fact domain_729e86370a9c_2.subject = .yes ∧ (domain_729e86370a9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_729e86370a9c_2 p c fact other
example : check_729e86370a9c_2 "河北省" "沧州市" (fun _ => .yes) .no = .included := by decide
example : check_729e86370a9c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_729e86370a9c_2 "河北省" "沧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第二十条　乘客使用电梯应当文明有序，遵守使用安全注意事项的要求，服从有关工作人员的指挥，不得实施下列行为：
（一）采用扒撬等非正常手段开启电梯层门、轿厢门；
（二）在电梯内嬉戏、打闹、蹦跳，或者在运行的自动扶梯、自动人行道逆行以及在其出入口滞留；
（三）拆除、破坏电梯的特种设备使用标志、安全注意事项、警示标志、应急救援和投诉电话号码或者紧急报警装置、安全部件以及其他附属设施；
（四）使用电梯运载电动自行车、电动摩托车及其蓄电池；
（五）违反法律法规规定，携带易燃、易爆、腐蚀性强的危险物品乘坐电梯；
（六）乘用超过额定载荷或者明示处于非正常状态的电梯；
（七）乘用处于火灾、地震等灾害中的电梯；
（八）运送建筑材料、建筑垃圾及家具电器等易造成电梯损坏的物品时，未采取安全防护措施；
（九）法律、法规规定的其他危及电梯安全运行的行为。
监护人应当履行对被监护人安全、文明使用电梯的监护义务。
分项禁止 · 「乘客使用电梯应当文明有序，遵守使用安全注意事项的要求，服从有关工作人员的指挥，不得实施下列行为：」
-/
def check_729e86370a9c_20 := review .prohibition 9
theorem rule_729e86370a9c_20 (xs : List Item) :
    check_729e86370a9c_20 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_729e86370a9c_20 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_729e86370a9c_20 (List.replicate 9 .no) = .clear := by decide
example : check_729e86370a9c_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_729e86370a9c_20 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文
第二条　本市行政区域内禁止燃放烟花爆竹及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹及相关监督管理活动，适用本规定。」
-/
def domain_5e5745a157e6_2 : Domain := ⟨"河北省", "沧州市", "禁止燃放烟花爆竹及相关监督管理活动", false⟩
def check_5e5745a157e6_2 := route domain_5e5745a157e6_2
theorem rule_5e5745a157e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e5745a157e6_2 p c fact other = .included ↔ territory domain_5e5745a157e6_2 p c ∧
    fact domain_5e5745a157e6_2.subject = .yes ∧ (domain_5e5745a157e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e5745a157e6_2 p c fact other
example : check_5e5745a157e6_2 "河北省" "沧州市" (fun _ => .yes) .no = .included := by decide
example : check_5e5745a157e6_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e5745a157e6_2 "河北省" "沧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第八条　任何单位和个人不得实施下列行为：
（一）以餐厨垃圾为原料生产加工食品；
（二）随意倾倒、抛撒、堆放或者焚烧餐厨垃圾；
（三）非法掏捞、交易餐厨垃圾；
（四）法律、法规规定的其他禁止性行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_5d81d5b50af1_8 := review .prohibition 4
theorem rule_5d81d5b50af1_8 (xs : List Item) :
    check_5d81d5b50af1_8 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5d81d5b50af1_8 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5d81d5b50af1_8 (List.replicate 4 .no) = .clear := by decide
example : check_5d81d5b50af1_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d81d5b50af1_8 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第十六条　餐厨垃圾收集、运输企业应当遵守下列规定：
（一）按照环境卫生作业标准，与餐厨垃圾产生者、处置单位签订收集运输服务协议；
（二）按照相关标准、规范和协议内容，及时收运餐厨垃圾，并根据餐厨垃圾产生量及时调整收运时间和频次，实现应收尽收、日产日清；
（三）餐厨垃圾收集、运输应使用专用密闭车辆，保持运输车辆及相关设施完好、整洁，在运输过程中不得沿途丢弃、遗撒餐厨垃圾；
（四）收集餐厨垃圾后运至餐厨垃圾处置企业，不得将其他物质混入餐厨垃圾，不得擅自处置餐厨垃圾；
（五）建立餐厨垃圾收集、运输台账，台账应真实、完整，定期报所在地市、县级环境卫生主管部门；
（六）制定餐厨垃圾收集、运输突发事件防范应急预案，并报所在地县级环境卫生主管部门；
（七）不得擅自停业或者歇业；确需停业、歇业的，应当及时向所在地市、县级环境卫生主管部门报告并征得其同意；
（八）安装、使用在线视频监控设备，并接入餐厨垃圾管理信息平台，不得擅自拆除、改装、闲置或者损毁；
（九）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾收集、运输企业应当遵守下列规定：」
-/
def check_5d81d5b50af1_16 := review .obligation 9
theorem rule_5d81d5b50af1_16 (xs : List Item) :
    check_5d81d5b50af1_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5d81d5b50af1_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5d81d5b50af1_16 (List.replicate 9 .yes) = .clear := by decide
example : check_5d81d5b50af1_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_5d81d5b50af1_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第十七条　餐厨垃圾处置企业应当遵守下列规定：
（一）应配备符合有关规定和技术标准的餐厨垃圾处置设施、设备，并保证设施、设备运行良好；
（二）按照有关规定和技术标准处置餐厨垃圾，不得转交其他单位和个人处置；
（三）建立餐厨垃圾处置台账，台账应真实、完整，定期报所在地市、县级环境卫生主管部门；
（四）制定餐厨垃圾处置突发事件防范应急预案，并报所在地县级环境卫生主管部门；
（五）不得擅自停业或者歇业；确需停业、歇业的，应当及时向所在地市、县级环境卫生主管部门报告并征得其同意；
（六）安装、使用在线视频监控设备，并接入餐厨垃圾管理信息平台，不得擅自拆除、改装、闲置或者损毁；
（七）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾处置企业应当遵守下列规定：」
-/
def check_5d81d5b50af1_17 := review .obligation 7
theorem rule_5d81d5b50af1_17 (xs : List Item) :
    check_5d81d5b50af1_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5d81d5b50af1_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5d81d5b50af1_17 (List.replicate 7 .yes) = .clear := by decide
example : check_5d81d5b50af1_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_5d81d5b50af1_17 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
