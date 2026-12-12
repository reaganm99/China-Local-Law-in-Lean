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

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文
第二条　本市行政区域内专利的促进、保护、管理、服务以及相关活动，适用本规定。
地域和事项 · 「本市行政区域内专利的促进、保护、管理、服务以及相关活动，适用本规定。」
-/
def domain_c70014a067ec_2 : Domain := ⟨"山东省", "淄博市", "专利的促进、保护、管理、服务以及相关活动", false⟩
def check_c70014a067ec_2 := route domain_c70014a067ec_2
theorem rule_c70014a067ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c70014a067ec_2 p c fact other = .included ↔ territory domain_c70014a067ec_2 p c ∧
    fact domain_c70014a067ec_2.subject = .yes ∧ (domain_c70014a067ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c70014a067ec_2 p c fact other
example : check_c70014a067ec_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_c70014a067ec_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c70014a067ec_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文
第十三条　人防工程建设规划应当包括下列内容：
（一）城市人防工程的总体规模、防护等级和配套布局；
（二）人防指挥通信、人员掩蔽、医疗救护、物资储备、防空专业队、疏散干道等工程的布局和规模；
（三）已建人防工程加固改造和平时利用方案；
（四）城市现有地下空间战时利用和改造方案；
（五）人防工程建设与城市地下空间开发相结合的主要方面和项目；
（六）其他应当规划的内容。
分项义务 · 「人防工程建设规划应当包括下列内容：」
-/
def check_be37a6e5850b_13 := review .obligation 6
theorem rule_be37a6e5850b_13 (xs : List Item) :
    check_be37a6e5850b_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_be37a6e5850b_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_be37a6e5850b_13 (List.replicate 6 .yes) = .clear := by decide
example : check_be37a6e5850b_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_be37a6e5850b_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文
第六条　禁止吸烟场所的所在单位应当履行下列职责：
（一）制定本单位禁止吸烟的制度和措施，并以文字形式明示，做好禁止吸烟的宣传教育工作；
（二）在禁止吸烟场所内应当设置醒目的禁止吸烟标志，不得设置吸烟器具和附有烟草广告的标志和物品；
（三）对在禁止吸烟场所的吸烟者，按有关规定处理。
分项义务 · 「禁止吸烟场所的所在单位应当履行下列职责：」
-/
def check_42b3b55a88c7_6 := review .obligation 3
theorem rule_42b3b55a88c7_6 (xs : List Item) :
    check_42b3b55a88c7_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_42b3b55a88c7_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_42b3b55a88c7_6 (List.replicate 3 .yes) = .clear := by decide
example : check_42b3b55a88c7_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_42b3b55a88c7_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第十七条　经营者应当加强对营运车辆的检查、维修和保养。营运车辆除应当符合公安车辆管理部门的有关要求外，还应当符合下列要求：
（一）符合规定的车型；
（二）车辆整洁，车窗、车门、坐椅及其他设施完好；
（三）车辆性能、尾气排放符合国家规定的标准；
（四）在规定的位置设置线路牌、营运证、企业标识、经营者名称、载客人数、营运线路图、票价标准、乘坐规则和投诉电话号码；
（五）在规定的位置设置老、幼、病、残、孕专用坐席。
分项义务 · 「营运车辆除应当符合公安车辆管理部门的有关要求外，还应当符合下列要求：」
-/
def check_84ff438e164a_17 := review .obligation 5
theorem rule_84ff438e164a_17 (xs : List Item) :
    check_84ff438e164a_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_84ff438e164a_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_84ff438e164a_17 (List.replicate 5 .yes) = .clear := by decide
example : check_84ff438e164a_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_84ff438e164a_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第十八条　经营者应当遵守下列规定：
（一）按照规定的营运线路、站点、时间、班次营运；
（二）执行物价主管部门核定的票价标准；
（三）使用统一客票；
（四）不得将车辆交给不符合本条例规定条件的人员进行经营活动；
（五）依法缴纳税费；
（六）按照规定向市交通运输管理机构报送统计资料。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_84ff438e164a_18 := review .obligation 6
theorem rule_84ff438e164a_18 (xs : List Item) :
    check_84ff438e164a_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_84ff438e164a_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_84ff438e164a_18 (List.replicate 6 .yes) = .clear := by decide
example : check_84ff438e164a_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_84ff438e164a_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第二十条　公共汽车驾驶员、乘务员应当遵守下列规定：
（一）遵纪守法，遵守职业道德；
（二）服饰整洁，服务规范，礼貌待客；
（三）携带营运证、上岗证；
（四）按照核准的线路、站点、班次营运；
（五）按照核定的票价标准收费并向乘客提供客票；
（六）按照规定报清线路名称、车辆行驶去向和停靠站点名称；
（七）积极疏导乘客并为老、幼、病、残、孕以及怀抱婴儿的乘客提供必要的帮助；
（八）保持车客车貌整洁卫生，车内垃圾不得随意丢出车外；
（九）不得强行拉客或者使用高音喇叭招揽乘客；
（十）不得倒客、超员载客；
（十一）对乘客遗失的物品，应当设法归还失主或者及时交有关部门处理，不得藏匿、损毁。
分项义务 · 「公共汽车驾驶员、乘务员应当遵守下列规定：」
-/
def check_84ff438e164a_20 := review .obligation 11
theorem rule_84ff438e164a_20 (xs : List Item) :
    check_84ff438e164a_20 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_84ff438e164a_20 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_84ff438e164a_20 (List.replicate 11 .yes) = .clear := by decide
example : check_84ff438e164a_20 (List.replicate 11 .unknown) = .pending := by decide
example : check_84ff438e164a_20 (List.replicate 10 .no) = .wrongCount := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第二十二条　调度员从事客运调度时应当遵守下列规定：
（一）佩带上岗证；
（二）按照行车作业计划调度车辆；
（三）如实记录行车数据。
分项义务 · 「调度员从事客运调度时应当遵守下列规定：」
-/
def check_84ff438e164a_22 := review .obligation 3
theorem rule_84ff438e164a_22 (xs : List Item) :
    check_84ff438e164a_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_84ff438e164a_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_84ff438e164a_22 (List.replicate 3 .yes) = .clear := by decide
example : check_84ff438e164a_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_84ff438e164a_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文
第三条　本市行政区域内农业综合开发项目的管护，适用本办法。
地域和事项 · 「本市行政区域内农业综合开发项目的管护，适用本办法。」
-/
def domain_214e34e24580_3 : Domain := ⟨"山东省", "淄博市", "农业综合开发项目的管护", false⟩
def check_214e34e24580_3 := route domain_214e34e24580_3
theorem rule_214e34e24580_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_214e34e24580_3 p c fact other = .included ↔ territory domain_214e34e24580_3 p c ∧
    fact domain_214e34e24580_3.subject = .yes ∧ (domain_214e34e24580_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_214e34e24580_3 p c fact other
example : check_214e34e24580_3 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_214e34e24580_3 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_214e34e24580_3 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第十二条　编制和实施地下管线专项规划、综合规划，应当遵循下列规定：
（一）地下管线的走向宜平行于规划道路中心线，并与地下隐蔽性工程相协调，避免交叉和互相干扰；
（二）同类管线应当合并建设；
（三）新建、改建、扩建道路，配套管线应当同步埋入地下；
（四）城市建成区内现有的架空通信、110千伏以下等级电力线路，应当埋入地下；超过110千伏等级电力线路，应当配合城市建设逐步埋入地下；
（五）新建管线避让已建管线，临时管线避让永久管线，分支管线避让主干管线，小口径管线避让大口径管线，压力管线避让重力自流管线，可弯曲的管线避让不宜弯曲的管线；
（六）地下管线埋设的深度和各类管线的水平净距、垂直净距以及与建筑物、构筑物、树木等的净距，执行国家有关技术标准。
分项义务 · 「编制和实施地下管线专项规划、综合规划，应当遵循下列规定：」
-/
def check_c7fd25d443ef_12 := review .obligation 6
theorem rule_c7fd25d443ef_12 (xs : List Item) :
    check_c7fd25d443ef_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c7fd25d443ef_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c7fd25d443ef_12 (List.replicate 6 .yes) = .clear := by decide
example : check_c7fd25d443ef_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_c7fd25d443ef_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文
第二条　本市行政区域内城乡建设档案的收集、整理、移交、接收、保护、利用和管理活动，适用本条例。
地域和事项 · 「本市行政区域内城乡建设档案的收集、整理、移交、接收、保护、利用和管理活动，适用本条例。」
-/
def domain_acc2d22a4989_2 : Domain := ⟨"山东省", "淄博市", "城乡建设档案的收集、整理、移交、接收、保护、利用和管理活动", false⟩
def check_acc2d22a4989_2 := route domain_acc2d22a4989_2
theorem rule_acc2d22a4989_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_acc2d22a4989_2 p c fact other = .included ↔ territory domain_acc2d22a4989_2 p c ∧
    fact domain_acc2d22a4989_2.subject = .yes ∧ (domain_acc2d22a4989_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_acc2d22a4989_2 p c fact other
example : check_acc2d22a4989_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_acc2d22a4989_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_acc2d22a4989_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第二条　在本市行政区域内制定和实施城乡规划，适用本办法。
地域和事项 · 「在本市行政区域内制定和实施城乡规划，适用本办法。」
-/
def domain_06f1855bafa6_2 : Domain := ⟨"山东省", "淄博市", "制定和实施城乡规划", false⟩
def check_06f1855bafa6_2 := route domain_06f1855bafa6_2
theorem rule_06f1855bafa6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_06f1855bafa6_2 p c fact other = .included ↔ territory domain_06f1855bafa6_2 p c ∧
    fact domain_06f1855bafa6_2.subject = .yes ∧ (domain_06f1855bafa6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_06f1855bafa6_2 p c fact other
example : check_06f1855bafa6_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_06f1855bafa6_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_06f1855bafa6_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文
第十条　市、区（县）、乡（镇）人民政府应当逐级签订基本农田保护责任书。乡（镇）人民政府应当同农村集体经济组织或者村民委员会签订基本农田保护责任书。
基本农田保护责任书应当包括下列内容：
（一）基本农田的范围、面积、地块；
（二）基本农田的地力等级；
（三）保护措施；
（四）当事人的权利与义务；
（五）奖励与处罚。
分项义务 · 「基本农田保护责任书应当包括下列内容：」
-/
def check_ec16154cc421_10 := review .obligation 5
theorem rule_ec16154cc421_10 (xs : List Item) :
    check_ec16154cc421_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ec16154cc421_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ec16154cc421_10 (List.replicate 5 .yes) = .clear := by decide
example : check_ec16154cc421_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_ec16154cc421_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第十七条　在准保护区内禁止下列行为：
（一）新建、改建、扩建有毒有害、放射性物质、无隔离设施的输油、输气管道以及其他对水质有严重污染或者可能造成严重污染的建设项目和设施；
（二）设置排污口；
（三）设置有毒有害化学品贮存、堆放场所；
（四）倾倒、填埋医疗废弃物或者含有有毒有害污染物或者放射性物质的废弃物；
（五）在河道中清洗装储过油类或者有毒有害污染物的车辆和器具；
（六）使用剧毒、高毒、高残留农药；
（七）毁坏护岸林、水源保护植被和水源涵养林以及与水源保护有关的植被；
（八）无防护措施运输强酸，强碱，毒性液体，有机溶剂，石油类，高毒、高残留农药等危险物品的车辆进入；
（九）法律、法规规定的其他禁止行为。
在准保护区内禁止的行为，在一级、二级保护区内同时禁止。
分项禁止 · 「在准保护区内禁止下列行为：」
-/
def check_9e3a5f471a41_17 := review .prohibition 9
theorem rule_9e3a5f471a41_17 (xs : List Item) :
    check_9e3a5f471a41_17 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_9e3a5f471a41_17 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_9e3a5f471a41_17 (List.replicate 9 .no) = .clear := by decide
example : check_9e3a5f471a41_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_9e3a5f471a41_17 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第二十五条　市水行政主管部门在水源地保护管理中应当履行下列职责：
（一）组织拟定水源地保护专项规划；
（二）管理水源地的水资源，健全水资源监控体系，合理制定水量分配调度方案，并进行年度水资源状况评价；
（三）监测水库水文水质，定期向市生态环境主管部门提供水文水质资料；
（四）在本条例规定的运输危险物品车辆、重型车辆禁止通行的路段设立明显的禁行标志；
（五）协调有关部门和区人民政府依法做好水源地的保护和管理；
（六）其他应当履行的职责。
分项义务 · 「市水行政主管部门在水源地保护管理中应当履行下列职责：」
-/
def check_9e3a5f471a41_25 := review .obligation 6
theorem rule_9e3a5f471a41_25 (xs : List Item) :
    check_9e3a5f471a41_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9e3a5f471a41_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9e3a5f471a41_25 (List.replicate 6 .yes) = .clear := by decide
example : check_9e3a5f471a41_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_9e3a5f471a41_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第二十六条　市生态环境主管部门在水源地保护管理中应当履行下列职责：
（一）按照水源地保护专项规划，编制水源地水污染防治方案，报市人民政府批准后实施，并组织协调水源地环境污染防治工作；
（二）依法实施水污染物排放许可制度，调查处理水污染纠纷和事故，监督企业事业单位落实水污染事故应急准备工作；
（三）负责建设项目环境影响评价文件审批，并做好监督工作；
（四）负责水源地环境质量和水质状况的监测，健全监测网络，汇总监测资料，定期向市人民政府报告，并向社会公布水源地水质情况；
（五）其他应当履行的职责。
分项义务 · 「市生态环境主管部门在水源地保护管理中应当履行下列职责：」
-/
def check_9e3a5f471a41_26 := review .obligation 5
theorem rule_9e3a5f471a41_26 (xs : List Item) :
    check_9e3a5f471a41_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9e3a5f471a41_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9e3a5f471a41_26 (List.replicate 5 .yes) = .clear := by decide
example : check_9e3a5f471a41_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_9e3a5f471a41_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第二十八条　太河水库管理机构在水源地保护管理中履行下列职责：
（一）配合生态环境主管部门和卫生健康部门在水库合理布设水质监测点，定期监测水质；
（二）负责供水工程设施的保护和管理；
（三）依法制止损害水源、毁坏供水工程设施的行为；
（四）对一级保护区内违反本条例规定的禁止性行为进行劝阻、制止，协助有关部门进行查处；
（五）做好水源地保护法律、法规的宣传教育；
（六）其他应当履行的职责。
分项义务 · 「太河水库管理机构在水源地保护管理中履行下列职责：」
-/
def check_9e3a5f471a41_28 := review .obligation 6
theorem rule_9e3a5f471a41_28 (xs : List Item) :
    check_9e3a5f471a41_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9e3a5f471a41_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9e3a5f471a41_28 (List.replicate 6 .yes) = .clear := by decide
example : check_9e3a5f471a41_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_9e3a5f471a41_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文
第二条　本市行政区域内的居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以村（社区）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织市场化服务、基层群众性自治组织和志愿者公益服务共同组成，为居家老年人提供的养老服务。
居家养老服务主要包括下列内容：
（一）生活照料、助餐、助洁、助浴、助行、助购、助医等日常生活服务；
（二）健康体检、家庭病床、医疗康复、安宁疗护等健康护理服务；
（三）探访关爱、生活陪伴、心理咨询等精神慰藉服务；
（四）安全指导、紧急救援服务；
（五）法律咨询、法律援助、人民调解服务；
（六）文化娱乐、体育健身、休闲养生服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理，适用本条例。」
-/
def domain_027ede070cb1_2 : Domain := ⟨"山东省", "淄博市", "的居家养老服务及其监督管理", false⟩
def check_027ede070cb1_2 := route domain_027ede070cb1_2
theorem rule_027ede070cb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_027ede070cb1_2 p c fact other = .included ↔ territory domain_027ede070cb1_2 p c ∧
    fact domain_027ede070cb1_2.subject = .yes ∧ (domain_027ede070cb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_027ede070cb1_2 p c fact other
example : check_027ede070cb1_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_027ede070cb1_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_027ede070cb1_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文
第二条　本办法适用于本市行政区域内城市建成区的市容和环境卫生管理及相关活动。
地域和事项 · 「本办法适用于本市行政区域内城市建成区的市容和环境卫生管理及相关活动。」
-/
def domain_a8d377d02356_2 : Domain := ⟨"山东省", "淄博市", "城市建成区的市容和环境卫生管理及相关活动", false⟩
def check_a8d377d02356_2 := route domain_a8d377d02356_2
theorem rule_a8d377d02356_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8d377d02356_2 p c fact other = .included ↔ territory domain_a8d377d02356_2 p c ∧
    fact domain_a8d377d02356_2.subject = .yes ∧ (domain_a8d377d02356_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8d377d02356_2 p c fact other
example : check_a8d377d02356_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_a8d377d02356_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8d377d02356_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第二条　本市行政区域内城市建成区市政基础设施的规划、建设、使用、养护、维修和监督管理，适用本条例。
本条例所称市政基础设施，是指城市道路、城市排水和污水处理设施、城市道路照明设施。
地域和事项 · 「本市行政区域内城市建成区市政基础设施的规划、建设、使用、养护、维修和监督管理，适用本条例。」
-/
def domain_a706f4520460_2 : Domain := ⟨"山东省", "淄博市", "城市建成区市政基础设施的规划、建设、使用、养护、维修和监督管理", false⟩
def check_a706f4520460_2 := route domain_a706f4520460_2
theorem rule_a706f4520460_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a706f4520460_2 p c fact other = .included ↔ territory domain_a706f4520460_2 p c ∧
    fact domain_a706f4520460_2.subject = .yes ∧ (domain_a706f4520460_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a706f4520460_2 p c fact other
example : check_a706f4520460_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_a706f4520460_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a706f4520460_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第二十二条　经批准占用、挖掘城市道路的单位和个人应当遵守下列规定：
（一）将施工项目信息在现场显著位置公示；
（二）按照批准的范围、用途、时限占用或者挖掘；
（三）挖掘现场应当实行封闭施工，并设置安全警示标志；
（四）采取有效措施控制施工扬尘和路面污染；
（五）占道堆放施工材料、建筑渣土和搭建工棚应当保持规范、整洁；
（六）法律、法规规定的其他情形。
施工作业完毕，占用、挖掘城市道路的单位和个人，应当清理施工现场，恢复道路设施功能，并经城市管理部门和公安机关交通管理部门验收合格，符合通行要求后，方可恢复通行。
分项义务 · 「经批准占用、挖掘城市道路的单位和个人应当遵守下列规定：」
-/
def check_a706f4520460_22 := review .obligation 6
theorem rule_a706f4520460_22 (xs : List Item) :
    check_a706f4520460_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a706f4520460_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a706f4520460_22 (List.replicate 6 .yes) = .clear := by decide
example : check_a706f4520460_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_a706f4520460_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文
第二条　本市行政区域内的志愿服务组织和志愿者从事志愿服务活动，适用本条例。
地域和事项 · 「本市行政区域内的志愿服务组织和志愿者从事志愿服务活动，适用本条例。」
-/
def domain_f9c9473f78d8_2 : Domain := ⟨"山东省", "淄博市", "的志愿服务组织和志愿者从事志愿服务活动", false⟩
def check_f9c9473f78d8_2 := route domain_f9c9473f78d8_2
theorem rule_f9c9473f78d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9c9473f78d8_2 p c fact other = .included ↔ territory domain_f9c9473f78d8_2 p c ∧
    fact domain_f9c9473f78d8_2.subject = .yes ∧ (domain_f9c9473f78d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9c9473f78d8_2 p c fact other
example : check_f9c9473f78d8_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_f9c9473f78d8_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9c9473f78d8_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第十条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）占用人行道、绿地或者利用行道树的；
（三）利用危房、违法建筑物的；
（四）在国家机关、文物保护单位和名胜风景点的建筑控制地带内的；
（五）法律、法规规定的其他情形。
城区禁止设置楼（屋）顶广告、大型立柱广告。
设置户外广告，不得影响市政公共设施、交通安全设施、交通标志和无障碍设施使用；不得危及建筑物安全；不得妨碍生产或者人民生活；不得损害市容市貌。
列举情形之一 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_1c37f3c31ecf_10 := review .alternative 5
theorem rule_1c37f3c31ecf_10 (xs : List Item) :
    check_1c37f3c31ecf_10 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1c37f3c31ecf_10 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1c37f3c31ecf_10 (List.replicate 5 .no) = .clear := by decide
example : check_1c37f3c31ecf_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_1c37f3c31ecf_10 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第二十七条　房地产开发项目竣工依照《建设工程质量管理条例》等法律、法规的规定验收合格后，方可交付使用。
房地产住宅项目的交付使用应当符合下列条件：
（一）房地产开发项目及其配套建设的基础设施和公共服务配套设施验收合格；
（二）供水、供电、供气、供暖纳入城市管网，通信、有线电视和宽带数据传输信息端口敷设到户；
（三）雨水、污水管线分别纳入城镇雨水、污水排放系统；
（四）法律、法规规定的其他条件。
房地产开发项目未经验收或者经验收不合格的，房地产开发企业不得交付。
分项义务 · 「房地产住宅项目的交付使用应当符合下列条件：」
-/
def check_a18af50f8859_27 := review .obligation 4
theorem rule_a18af50f8859_27 (xs : List Item) :
    check_a18af50f8859_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a18af50f8859_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a18af50f8859_27 (List.replicate 4 .yes) = .clear := by decide
example : check_a18af50f8859_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_a18af50f8859_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第二条　本市行政区域内工程建设项目的招标投标活动及其监督管理，适用本条例。
本条例所称工程建设项目，是指工程以及与工程建设有关的货物和服务等内容。所称工程，是指建设工程（含土木工程、建筑工程、线路管道和设备安装工程以及装修工程），包括建筑物和构筑物的新建、改建、扩建及其相关的装修、拆除、修缮等。所称与工程建设有关的货物，是指构成工程不可分割的组成部分，且为实现工程基本功能所必需的设备、材料等；所称与工程建设有关的服务，是指为完成工程所需的勘察、设计、监理等服务。
政府采购工程建设项目不进行招标投标的，应当按照《中华人民共和国政府采购法》及有关规定开展采购活动。
地域和事项 · 「本市行政区域内工程建设项目的招标投标活动及其监督管理，适用本条例。」
-/
def domain_c4f65ec0abb4_2 : Domain := ⟨"山东省", "淄博市", "工程建设项目的招标投标活动及其监督管理", false⟩
def check_c4f65ec0abb4_2 := route domain_c4f65ec0abb4_2
theorem rule_c4f65ec0abb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4f65ec0abb4_2 p c fact other = .included ↔ territory domain_c4f65ec0abb4_2 p c ∧
    fact domain_c4f65ec0abb4_2.subject = .yes ∧ (domain_c4f65ec0abb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4f65ec0abb4_2 p c fact other
example : check_c4f65ec0abb4_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_c4f65ec0abb4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4f65ec0abb4_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文
第二条　本市行政区域内散装水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理，适用本办法。
本办法所称散装水泥，是指不用包装，直接通过专用装备出厂、运输、储存和使用的水泥。
本办法所称预拌混凝土，是指由水泥、集料、水以及所需的外加剂和掺合料等，在搅拌站按一定比例计量、拌制后，通过专用设备运输、使用的拌合物。
本办法所称预拌砂浆，是指由水泥、砂以及所需的外加剂和掺合料等，在搅拌站按一定比例计量、拌制后，通过专用设备运输、使用的拌合物。预拌砂浆包括干混砂浆和湿拌砂浆。
地域和事项 · 「本市行政区域内散装水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理，适用本办法。」
-/
def domain_a452a06586d9_2 : Domain := ⟨"山东省", "淄博市", "散装水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理", false⟩
def check_a452a06586d9_2 := route domain_a452a06586d9_2
theorem rule_a452a06586d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a452a06586d9_2 p c fact other = .included ↔ territory domain_a452a06586d9_2 p c ∧
    fact domain_a452a06586d9_2.subject = .yes ∧ (domain_a452a06586d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a452a06586d9_2 p c fact other
example : check_a452a06586d9_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_a452a06586d9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a452a06586d9_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第二条　本市行政区域内文物保护及其相关活动，适用本办法。
地域和事项 · 「本市行政区域内文物保护及其相关活动，适用本办法。」
-/
def domain_da961abc1585_2 : Domain := ⟨"山东省", "淄博市", "文物保护及其相关活动", false⟩
def check_da961abc1585_2 := route domain_da961abc1585_2
theorem rule_da961abc1585_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da961abc1585_2 p c fact other = .included ↔ territory domain_da961abc1585_2 p c ∧
    fact domain_da961abc1585_2.subject = .yes ∧ (domain_da961abc1585_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da961abc1585_2 p c fact other
example : check_da961abc1585_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_da961abc1585_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da961abc1585_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第二条　本市行政区域内新型墙体材料的发展应用与民用建筑节能活动，适用本条例。
地域和事项 · 「本市行政区域内新型墙体材料的发展应用与民用建筑节能活动，适用本条例。」
-/
def domain_9dc7230bb69a_2 : Domain := ⟨"山东省", "淄博市", "新型墙体材料的发展应用与民用建筑节能活动", false⟩
def check_9dc7230bb69a_2 := route domain_9dc7230bb69a_2
theorem rule_9dc7230bb69a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dc7230bb69a_2 p c fact other = .included ↔ territory domain_9dc7230bb69a_2 p c ∧
    fact domain_9dc7230bb69a_2.subject = .yes ∧ (domain_9dc7230bb69a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dc7230bb69a_2 p c fact other
example : check_9dc7230bb69a_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_9dc7230bb69a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dc7230bb69a_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第十条　禁止下列危害林木林地的行为：
（一）在林地内开垦种植农作物；
（二）在林地内建造坟墓；
（三）在封山育林区、自然保护区、森林公园、防护林地、未成林造林地和幼林地内放牧；
（四）在林地及其边缘地带烧荒、烧纸、吸烟、野炊等野外用火和其他可能引起火灾的活动；
（五）在树下堆放或者焚烧作物秸秆、杂草等可燃物；
（六）乱砍、乱折树木；
（七）在林地或者树下堆放垃圾；
（八）其他危害林木的行为。
本规定实施之前林地内已有的坟墓，除受国家保护具有历史、艺术、科学价值的予以保留外，应当按照区、县林业行政主管部门的规划要求逐步迁出或者深埋不留坟头。
分项禁止 · 「禁止下列危害林木林地的行为：」
-/
def check_bba5986f57b5_10 := review .prohibition 8
theorem rule_bba5986f57b5_10 (xs : List Item) :
    check_bba5986f57b5_10 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_bba5986f57b5_10 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_bba5986f57b5_10 (List.replicate 8 .no) = .clear := by decide
example : check_bba5986f57b5_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_bba5986f57b5_10 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第二条　在本市行政区域内开发、利用、配置、节约、保护和管理水资源，适用本条例。
本条例所称水资源，是指地表水、地下水和再生水。
本条例所称再生水，是指污水经处理后，达到一定的水质标准，可在一定范围内重复使用的水。
地域和事项 · 「在本市行政区域内开发、利用、配置、节约、保护和管理水资源，适用本条例。」
-/
def domain_dc53312064fc_2 : Domain := ⟨"山东省", "淄博市", "开发、利用、配置、节约、保护和管理水资源", false⟩
def check_dc53312064fc_2 := route domain_dc53312064fc_2
theorem rule_dc53312064fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dc53312064fc_2 p c fact other = .included ↔ territory domain_dc53312064fc_2 p c ∧
    fact domain_dc53312064fc_2.subject = .yes ∧ (domain_dc53312064fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dc53312064fc_2 p c fact other
example : check_dc53312064fc_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_dc53312064fc_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dc53312064fc_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第十九条　利用地下水制冷制热的单位和个人应当遵守下列规定：
（一）利用后的地下水应当全部回灌至同一含水层，禁止直接排放；
（二）取水、回灌过程应当采取密闭措施，定期对水质进行监测，不得对地下水造成污染；
（三）取水井和回灌井必须同时建设，并分别安装计量设施。
分项义务 · 「利用地下水制冷制热的单位和个人应当遵守下列规定：」
-/
def check_dc53312064fc_19 := review .obligation 3
theorem rule_dc53312064fc_19 (xs : List Item) :
    check_dc53312064fc_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dc53312064fc_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dc53312064fc_19 (List.replicate 3 .yes) = .clear := by decide
example : check_dc53312064fc_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_dc53312064fc_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第二条　本市行政区域内的火灾预防、火灾扑救和应急救援等工作，适用本条例。
地域和事项 · 「本市行政区域内的火灾预防、火灾扑救和应急救援等工作，适用本条例。」
-/
def domain_7e20130375a1_2 : Domain := ⟨"山东省", "淄博市", "的火灾预防、火灾扑救和应急救援等工作", false⟩
def check_7e20130375a1_2 := route domain_7e20130375a1_2
theorem rule_7e20130375a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e20130375a1_2 p c fact other = .included ↔ territory domain_7e20130375a1_2 p c ∧
    fact domain_7e20130375a1_2.subject = .yes ∧ (domain_7e20130375a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e20130375a1_2 p c fact other
example : check_7e20130375a1_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_7e20130375a1_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e20130375a1_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第二条　本市行政区域内烟草专卖品的生产、经营、储存、运输及其管理，适用本办法。
地域和事项 · 「本市行政区域内烟草专卖品的生产、经营、储存、运输及其管理，适用本办法。」
-/
def domain_15b5ac0d291c_2 : Domain := ⟨"山东省", "淄博市", "烟草专卖品的生产、经营、储存、运输及其管理", false⟩
def check_15b5ac0d291c_2 := route domain_15b5ac0d291c_2
theorem rule_15b5ac0d291c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_15b5ac0d291c_2 p c fact other = .included ↔ territory domain_15b5ac0d291c_2 p c ∧
    fact domain_15b5ac0d291c_2.subject = .yes ∧ (domain_15b5ac0d291c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_15b5ac0d291c_2 p c fact other
example : check_15b5ac0d291c_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_15b5ac0d291c_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_15b5ac0d291c_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第十三条　禁止下列行为：
（一）伪造、涂改、倒卖、出租、出借或者以其他形式转让烟草专卖许可证；
（二）经营、储存、运输无专卖标识（有合法证明的储存、运输除外）或者假冒专卖标识的卷烟、雪茄烟；
（三）非法收购、销售烟丝、烟叶、复烤烟叶；
（四）经营、储存、运输走私卷烟、雪茄烟或者假冒伪劣烟草制品；
（五）为非法经营烟草制品活动提供储存、运输等便利条件；
（六）其他违反法律、法规的行为。
分项禁止 · 「禁止下列行为：」
-/
def check_15b5ac0d291c_13 := review .prohibition 6
theorem rule_15b5ac0d291c_13 (xs : List Item) :
    check_15b5ac0d291c_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_15b5ac0d291c_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_15b5ac0d291c_13 (List.replicate 6 .no) = .clear := by decide
example : check_15b5ac0d291c_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_15b5ac0d291c_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第十九条　瓶装液化石油气经营企业应当遵守下列规定：
（一）只能充装自有产权气瓶，并对气瓶进行建档登记；
（二）充装的气瓶、燃气质量及充装量应当符合安全技术标准规范的要求；
（三）做好气瓶充装前的检查，按安全操作规程进行充装，并做好充装记录；
（四）负责气瓶的维护、保养，并按照有关规定将气瓶送检验机构进行检验，经检验不合格的，应当予以报废销毁；
（五）对送气服务的人员和车辆进行管理，并承担相应责任。
市、区县人民政府应当采取措施，组织瓶装液化石油气经营企业回收燃气用户自有气瓶。
分项义务 · 「瓶装液化石油气经营企业应当遵守下列规定：」
-/
def check_01e3bef050d1_19 := review .obligation 5
theorem rule_01e3bef050d1_19 (xs : List Item) :
    check_01e3bef050d1_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_01e3bef050d1_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_01e3bef050d1_19 (List.replicate 5 .yes) = .clear := by decide
example : check_01e3bef050d1_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_01e3bef050d1_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第九条　新开发建设项目，建设单位应当按照规划要求配置物业服务用房，满足物业服务办公、安保、保洁、维修、仓储以及档案管理等需求。物业服务用房的配置应当符合下列规定：
（一）独立且相对集中配置，方便服务业主；
（二）地面以上成套装修房屋，具备水、电、暖、采光、通风等正常使用功能，预留通信、网络、安保预警等端口；
（三）建筑面积按照建设工程项目总建筑面积的千分之三至千分之五配置，计算面积低于一百平方米的按不低于一百平方米配置；
（四）与建设工程项目同步设计、同步施工、同步交付，其中建设工程项目分期开发建设的，建设单位应当在先期开发的区域按照不少于先期开发项目总建筑面积千分之三的比例配置物业服务用房。
物业服务用房的面积、位置应当在建设工程规划许可证附图、房屋买卖合同中载明。
分项义务 · 「物业服务用房的配置应当符合下列规定：」
-/
def check_a19fcb1ab656_9 := review .obligation 4
theorem rule_a19fcb1ab656_9 (xs : List Item) :
    check_a19fcb1ab656_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a19fcb1ab656_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_9 (List.replicate 4 .yes) = .clear := by decide
example : check_a19fcb1ab656_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_a19fcb1ab656_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第二十条　业主应当履行下列义务：
（一）遵守临时管理规约、管理规约和业主大会议事规则；
（二）遵守物业服务区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求；
（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；
（四）配合物业服务人实施物业服务；
（五）按照国家和省有关规定交纳专项维修资金；
（六）按时支付物业服务费；
（七）履行房屋使用安全责任；
（八）按照规定分类投放生活垃圾；
（九）法律、法规规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_a19fcb1ab656_20 := review .obligation 9
theorem rule_a19fcb1ab656_20 (xs : List Item) :
    check_a19fcb1ab656_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a19fcb1ab656_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_20 (List.replicate 9 .yes) = .clear := by decide
example : check_a19fcb1ab656_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_a19fcb1ab656_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第二十四条　筹备组履行下列职责：
（一）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（二）制定首次业主大会会议召开方案，明确时间、地点和内容；
（三）拟订管理规约、业主大会议事规则和业主委员会工作规则草案；
（四）制定业主委员会成员候选人产生办法，确定业主委员会成员候选人名单；
（五）提出业主委员会选举办法；
（六）完成召开首次业主大会会议的其他准备工作。
前款规定的业主大会议事规则，至少应当包括业主大会的议事方式、表决程序、议题提出以及确定方式、业主投票权确定办法，业主委员会的组成、任期、换届和成员的条件、罢免、增补，业主大会、业主委员会印章的管理和使用等事项，并不得违反法律、法规的强制性规定。
对本条第一款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业服务区域内显著位置公告，并通知全体业主。业主对公告内容有异议的，筹备组应当研究处理，并在首次业主大会会议召开前作出答复。
分项义务 · 「筹备组履行下列职责：」
-/
def check_a19fcb1ab656_24 := review .obligation 6
theorem rule_a19fcb1ab656_24 (xs : List Item) :
    check_a19fcb1ab656_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a19fcb1ab656_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_24 (List.replicate 6 .yes) = .clear := by decide
example : check_a19fcb1ab656_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_a19fcb1ab656_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十四条　业主委员会成员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）将业主共有财产借给他人或者设定担保等挪用、侵占业主共有财产；
（七）与物业服务人有可能影响其公正履行职务的经济往来或者利益交换；
（八）泄露业主信息；
（九）侵害业主合法权益的其他行为。
业主委员会成员有前款规定行为之一且情节严重的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格；业主大会未作出决定，也未授权业主委员会作出决定的，由街道办事处、镇人民政府督促业主委员会提请业主大会决定。
分项禁止 · 「业主委员会成员不得实施下列行为：」
-/
def check_a19fcb1ab656_34 := review .prohibition 9
theorem rule_a19fcb1ab656_34 (xs : List Item) :
    check_a19fcb1ab656_34 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_a19fcb1ab656_34 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_a19fcb1ab656_34 (List.replicate 9 .no) = .clear := by decide
example : check_a19fcb1ab656_34 (List.replicate 9 .unknown) = .pending := by decide
example : check_a19fcb1ab656_34 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第六十六条　物业服务区域内有下列情形之一的，可以应急使用专项维修资金：
（一）屋面、外墙防水严重损坏的；
（二）电梯故障需要立即维修的；
（三）消防设施故障需要立即维修的；
（四）建筑外立面装饰和公共构件严重松动、脱落的；
（五）玻璃幕墙炸裂的；
（六）排水管道爆裂的；
（七）地下车库雨水倒灌的；
（八）其他可能危及房屋安全和造成人身安全事故的情形。
前款规定的应急维修情形出现时，物业服务人或者相关业主应当立即报告业主委员会，经相关业主、业主委员会、物业服务人共同现场查验、确认后立即组织维修；未成立业主委员会的，报告居民委员会，经相关业主、物业服务人、居民委员会共同现场查验、确认后立即组织维修。
列举情形之一 · 「物业服务区域内有下列情形之一的，可以应急使用专项维修资金：」
-/
def check_a19fcb1ab656_66 := review .alternative 8
theorem rule_a19fcb1ab656_66 (xs : List Item) :
    check_a19fcb1ab656_66 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_a19fcb1ab656_66 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_a19fcb1ab656_66 (List.replicate 8 .no) = .clear := by decide
example : check_a19fcb1ab656_66 (List.replicate 8 .unknown) = .pending := by decide
example : check_a19fcb1ab656_66 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第七十一条　市城市管理部门履行下列职责：
（一）制定物业管理相关政策并组织实施；
（二）指导和监督区县城市管理部门开展物业管理工作；
（三）指导和监督专项维修资金的筹集、管理和使用；
（四）统筹、协调物业管理培训与宣传工作；
（五）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同和承接查验协议等示范文本和相关物业服务标准、服务质量评价办法；
（六）建立智慧物业管理、维修资金管理等信息系统；
（七）指导和监督行业协会制定和实施自律性规范；
（八）指导物业服务行业建立调解组织；
（九）指导和监督区县城市管理部门依法查处物业服务区域内违法行为；
（十）物业管理方面的其他监督管理职责。
分项义务 · 「市城市管理部门履行下列职责：」
-/
def check_a19fcb1ab656_71 := review .obligation 10
theorem rule_a19fcb1ab656_71 (xs : List Item) :
    check_a19fcb1ab656_71 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a19fcb1ab656_71 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_71 (List.replicate 10 .yes) = .clear := by decide
example : check_a19fcb1ab656_71 (List.replicate 10 .unknown) = .pending := by decide
example : check_a19fcb1ab656_71 (List.replicate 9 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第七十二条　区县城市管理部门履行下列职责：
（一）贯彻执行物业管理相关政策和制度；
（二）监督管理本行政区域内物业服务人；
（三）开展本行政区域内物业服务人信用评价工作；
（四）指导、监督本行政区域内专项维修资金的筹集、管理和使用；
（五）组织开展物业管理培训与宣传工作；
（六）指导街道办事处、镇人民政府开展物业管理相关工作；
（七）依法查处物业服务区域内违反规划许可搭建建筑物、构筑物，违法设置户外广告，占用和损坏绿地、擅自伐移树木，不按规定实施生活垃圾分类管理，以及餐饮服务业油烟污染、建筑施工超作业时限噪声污染等行为；
（八）落实物业管理方面的其他监督管理职责。
分项义务 · 「区县城市管理部门履行下列职责：」
-/
def check_a19fcb1ab656_72 := review .obligation 8
theorem rule_a19fcb1ab656_72 (xs : List Item) :
    check_a19fcb1ab656_72 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a19fcb1ab656_72 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_72 (List.replicate 8 .yes) = .clear := by decide
example : check_a19fcb1ab656_72 (List.replicate 8 .unknown) = .pending := by decide
example : check_a19fcb1ab656_72 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第七十三条　市、区县有关部门、单位在物业管理活动中履行下列职责：
（一）发展改革部门会同城市管理部门依法制定实行政府指导价的物业服务收费基准价及其浮动幅度，指导、管理和监督公共信用信息目录内物业服务信用信息工作，协调供电企业对供电设施设备的投资建设、维护、管理，拟订电动汽车充电设施发展规划和扶持政策；
（二）公安机关负责指导物业服务人制定内部治安保卫制度，落实治安防范措施，对监控安防、保安服务等实施监督检查，依法查处物业服务区域内影响公共安全和公共秩序的违法行为；
（三）司法行政部门负责指导物业管理矛盾纠纷的行政调解和人民调解工作；
（四）财政部门负责贯彻执行城镇老旧小区改造、物业管理、既有多层住宅加装电梯等财政政策；
（五）自然资源和规划部门负责在规划实施阶段落实物业服务用房、居民委员会用房、政务服务用房、养老服务用房、停车位、车辆充电设施、体育设施、快递服务设施以及其他配套建筑与设施设备的规划配置要求和标准，与城市管理部门实施不动产信息共享；
（六）住房城乡建设部门负责本行政区域内房屋使用安全管理的统筹、协调、监督、指导，督促建设单位、施工单位及时履行物业交付后保修范围和保修期内房屋以及相关设施设备的保修责任，指导城镇老旧小区改造和既有多层住宅加装电梯工作，协调供热、供气企业对其运营管理的专业经营设施设备进行维修、养护、更新；
（七）水利部门负责协调供水企业对其运营管理的供水设施设备进行维修、养护、更新；
（八）卫生健康部门负责物业服务区域内集中式供水、二次供水、现制现售饮用水等生活饮用水的卫生监督管理；
（九）市场监督管理部门负责对电梯、机械式立体停车等特种设备实施监督检查，依法查处物业服务区域内无照经营、物业服务人乱收费等价格违法行为；
（十）体育部门负责监督指导物业服务区域内配建体育设施的日常管理、维护等工作；
（十一）人防部门负责监督检查物业服务区域内人防工程的维护管理工作；
（十二）大数据部门负责将智慧物业建设纳入数字化相关规划；
（十三）消防救援机构依法实施消防安全综合监管，指导、监督物业服务人履行消防安全职责。
其他相关部门、单位按照各自职责做好物业监督管理的相关工作。
分项义务 · 「市、区县有关部门、单位在物业管理活动中履行下列职责：」
-/
def check_a19fcb1ab656_73 := review .obligation 13
theorem rule_a19fcb1ab656_73 (xs : List Item) :
    check_a19fcb1ab656_73 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_a19fcb1ab656_73 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_73 (List.replicate 13 .yes) = .clear := by decide
example : check_a19fcb1ab656_73 (List.replicate 13 .unknown) = .pending := by decide
example : check_a19fcb1ab656_73 (List.replicate 12 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第七十四条　街道办事处、镇人民政府应当将物业管理纳入本辖区基层治理体系和网格化管理，并在物业管理活动中履行下列职责：
（一）组织、指导业主大会成立和业主委员会选举、换届工作，监督业主大会和业主委员会依法履行职责；
（二）组织成立物业管理委员会，并监督其依法履行职责；
（三）指导、协调和督促物业服务人依法履行职责；
（四）指导、监督物业承接查验和物业服务用房、有关资料的交接工作；
（五）组织、指导做好物业服务人的服务质量评价工作；
（六）指导专项维修资金使用管理和续交工作；
（七）依法调解处理物业管理纠纷；
（八）指导、督促物业服务人落实生活垃圾分类投放管理责任人制度；
（九）法律、法规规定物业管理方面的其他职责。
分项义务 · 「街道办事处、镇人民政府应当将物业管理纳入本辖区基层治理体系和网格化管理，并在物业管理活动中履行下列职责：」
-/
def check_a19fcb1ab656_74 := review .obligation 9
theorem rule_a19fcb1ab656_74 (xs : List Item) :
    check_a19fcb1ab656_74 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a19fcb1ab656_74 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_74 (List.replicate 9 .yes) = .clear := by decide
example : check_a19fcb1ab656_74 (List.replicate 9 .unknown) = .pending := by decide
example : check_a19fcb1ab656_74 (List.replicate 8 .no) = .wrongCount := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第七十五条　居民委员会在街道办事处、镇人民政府的指导下履行下列职责：
（一）指导、监督业主委员会、物业服务人开展工作；
（二）参加物业承接查验工作；
（三）履行网格化管理职责，及时排查、化解物业管理纠纷；
（四）开展物业服务质量满意度测评，协助做好物业服务人的服务质量评价工作；
（五）协助街道办事处、镇人民政府开展物业管理其他相关工作。
分项义务 · 「居民委员会在街道办事处、镇人民政府的指导下履行下列职责：」
-/
def check_a19fcb1ab656_75 := review .obligation 5
theorem rule_a19fcb1ab656_75 (xs : List Item) :
    check_a19fcb1ab656_75 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a19fcb1ab656_75 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a19fcb1ab656_75 (List.replicate 5 .yes) = .clear := by decide
example : check_a19fcb1ab656_75 (List.replicate 5 .unknown) = .pending := by decide
example : check_a19fcb1ab656_75 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第九条　二次供水单位应当遵守下列规定：
（一）二次供水设施及其设计符合国家卫生规范；
（二）二次供水水质符合国家卫生标准和卫生规范；
（三）每半年至少进行一次水质检测，检测完成后两日内向用户公示检测结果，检测不合格的不得供水；
（四）加强储水设施的卫生防护，每半年至少对储水设施进行一次清洗消毒，清洗消毒后两日内向用户公示清洗、消毒情况；
（五）法律、法规和国家卫生标准、卫生规范的其他规定。
分项义务 · 「二次供水单位应当遵守下列规定：」
-/
def check_7b057df54041_9 := review .obligation 5
theorem rule_7b057df54041_9 (xs : List Item) :
    check_7b057df54041_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7b057df54041_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7b057df54041_9 (List.replicate 5 .yes) = .clear := by decide
example : check_7b057df54041_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_7b057df54041_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第十一条　现制现售饮用水设备选址、设计、安装应当符合下列要求：
（一）符合城市市容和环境卫生、物业管理的有关规定；
（二）设备不得在产生粉尘、有毒有害气体等污染源的安全防护距离范围内设置，与垃圾房（箱）、厕所、化粪池等可能对饮用水卫生造成直接或者潜在危害的设施直线距离在二十米以上；
（三）设备安装位置地面平整、固化，设备底部离地面十厘米以上，设备周围不得有积水；
（四）设备与生活饮用水管网连接处安装止回装置；
（五）设备净水出水口处安装安全防护装置，并保持正常使用；
（六）设备置于所在区域的视频监控范围内，或者自行安装视频监控设施。
分项义务 · 「现制现售饮用水设备选址、设计、安装应当符合下列要求：」
-/
def check_7b057df54041_11 := review .obligation 6
theorem rule_7b057df54041_11 (xs : List Item) :
    check_7b057df54041_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7b057df54041_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7b057df54041_11 (List.replicate 6 .yes) = .clear := by decide
example : check_7b057df54041_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_7b057df54041_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第十二条　现制现售饮用水经营者应当遵守下列规定：
（一）在居民生活区内安装、改造现制现售饮用水设备，应当征得业主委员会或者负有物业管理责任的单位同意；
（二）现制现售饮用水设备取用原水前，应当到供水企业办理用水开户手续，不得擅自在公共供水管网上接水或者擅自使用转供水；
（三）根据现制现售饮用水设备额定参数或者水质状况及时更换水处理材料，更换材料时应当邀请用户代表现场监督并在更换记录上签字，更换后应当放水冲洗，确保出水水质合格；
（四）每半年至少进行一次出水水质检测，检测不合格的不得供水；
（五）定期对现制现售饮用水设备进行检查，确保设备正常运行；
（六）设置尾水回收设备，制定尾水利用方案，对尾水进行回收利用，不得直接排放。
分项义务 · 「现制现售饮用水经营者应当遵守下列规定：」
-/
def check_7b057df54041_12 := review .obligation 6
theorem rule_7b057df54041_12 (xs : List Item) :
    check_7b057df54041_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7b057df54041_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7b057df54041_12 (List.replicate 6 .yes) = .clear := by decide
example : check_7b057df54041_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_7b057df54041_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第二十条　集中式供水单位、二次供水单位和现制现售饮用水经营者应当建立卫生管理档案。卫生管理档案应当由专人管理，至少保存四年。卫生管理档案应当包括下列内容：
（一）卫生管理机构设置和人员配备情况；
（二）制水工艺流程、卫生管理制度和饮用水污染事件应急预案；
（三）供水设施设备的更新、检修、保养、清洗、消毒记录；
（四）涉水产品、消毒产品等生产原（辅）料进货查验记录以及相关凭证；
（五）水质处理器（材料）使用、维护、更换等情况记录；
（六）从业人员健康检查和培训情况；
（七）水质检测记录和检测报告；
（八）其他需要存档的材料。
分项义务 · 「卫生管理档案应当包括下列内容：」
-/
def check_7b057df54041_20 := review .obligation 8
theorem rule_7b057df54041_20 (xs : List Item) :
    check_7b057df54041_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7b057df54041_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7b057df54041_20 (List.replicate 8 .yes) = .clear := by decide
example : check_7b057df54041_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_7b057df54041_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第二十二条　发生生活饮用水污染事件，导致或者可能导致传染病传播、流行或者对人体健康造成损害的，卫生健康主管部门应当采取下列措施：
（一）对集中式供水单位（分质供水除外），会同供水主管部门报同级人民政府批准后，责令其暂停供水；
（二）对分质供水单位、二次供水单位和现制现售饮用水经营者，可以直接责令其暂停供水；
（三）责令有关供水单位对可能涉及污染的供水设备、设施、管网等进行清洗、消毒；
（四）法律、法规规定的其他措施。
市、区县人民政府批准集中式供水单位停止供水的，应当启动供水保障预案，保障停水范围内居民基本生活用水。
分项义务 · 「发生生活饮用水污染事件，导致或者可能导致传染病传播、流行或者对人体健康造成损害的，卫生健康主管部门应当采取下列措施：」
-/
def check_7b057df54041_22 := review .obligation 4
theorem rule_7b057df54041_22 (xs : List Item) :
    check_7b057df54041_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b057df54041_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b057df54041_22 (List.replicate 4 .yes) = .clear := by decide
example : check_7b057df54041_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b057df54041_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第二十七条　市、区县人民政府有关部门在生活饮用水监督管理中应当履行下列职责：
（一）生态环境主管部门负责生活饮用水水源生态环境保护监督管理工作，定期对生活饮用水水源水质进行监测；
（二）住房城乡建设主管部门负责监督物业服务企业做好服务区域内现制现售饮用水经营等活动的管理工作，依法查处违反物业管理规定的相关行为；
（三）水利主管部门负责组织实施生活饮用水供水工程建设管理工作，指导供水企业做好生活饮用水生产经营工作，负责节约用水和水资源监测工作；
（四）应急管理主管部门依法指导协调卫生健康、水利、生态环境等部门做好生活饮用水污染事件应急管理工作；
（五）行政审批服务主管部门依法对从事生活饮用水和涉水产品生产经营的市场主体进行登记注册，依法办理生活饮用水卫生许可相关政务服务事项；
（六）市场监管主管部门依法查处现制现售经营者无照生产经营、虚假广告等违法行为；
（七）城市管理主管部门依法查处现制现售饮用水设备设置不符合城市市容和环境卫生规定的违法行为。
分项义务 · 「市、区县人民政府有关部门在生活饮用水监督管理中应当履行下列职责：」
-/
def check_7b057df54041_27 := review .obligation 7
theorem rule_7b057df54041_27 (xs : List Item) :
    check_7b057df54041_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7b057df54041_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7b057df54041_27 (List.replicate 7 .yes) = .clear := by decide
example : check_7b057df54041_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_7b057df54041_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文
第二条　本办法适用于本市行政区域内从事生猪屠宰经营的单位和个人。
地域和事项 · 「本办法适用于本市行政区域内从事生猪屠宰经营的单位和个人。」
-/
def domain_6c90f1998add_2 : Domain := ⟨"山东省", "淄博市", "从事生猪屠宰经营的单位和个人", false⟩
def check_6c90f1998add_2 := route domain_6c90f1998add_2
theorem rule_6c90f1998add_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c90f1998add_2 p c fact other = .included ↔ territory domain_6c90f1998add_2 p c ∧
    fact domain_6c90f1998add_2.subject = .yes ∧ (domain_6c90f1998add_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c90f1998add_2 p c fact other
example : check_6c90f1998add_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_6c90f1998add_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c90f1998add_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文
第五条　定点屠宰厂（场）应当具备下列条件：
（一）定点屠宰厂（场）选址应当符合全市设置规划、区(县)城乡规划和土地利用总体规划，远离医院、幼儿园、学校、敬老院、社会福利机构、居民集中住宅区以及畜禽养殖场等场所；
（二）有与屠宰规模相适应，水质符合国家规定标准的水源条件；
（三）有符合国家规定要求的待宰间、屠宰间、急宰间、病猪隔离间以及生猪屠宰设备和运载工具；
（四）有依法取得健康证明的屠宰技术人员；
（五）有经考核合格的专职或者兼职的肉品品质检验人员；
（六）有必要的冷藏设施、消毒药品和污染物处理设施及健全的卫生管理制度；
（七）有生猪和生猪产品无害化处理设施；
（八）有符合动物防疫法规定的防疫条件。
禁止在饮用水源保护区、自然保护区等法定保护区域内设置生猪定点屠宰厂(场)。
分项义务 · 「定点屠宰厂（场）应当具备下列条件：」
-/
def check_6c90f1998add_5 := review .obligation 8
theorem rule_6c90f1998add_5 (xs : List Item) :
    check_6c90f1998add_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6c90f1998add_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6c90f1998add_5 (List.replicate 8 .yes) = .clear := by decide
example : check_6c90f1998add_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_6c90f1998add_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第二条　本市行政区域内电梯的使用以及与使用安全相关的设计、生产(包括制造、安装、改造、修理)、维护保养、检验、检测、应急处置及其监督管理活动，适用本条例。
本条例所称电梯，指动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级(踏步)，进行升降或者平行运送人、货物的机电设备，包括载人(货)电梯、自动扶梯和自动人行道等，具体范围按照国家规定的特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的使用以及与使用安全相关的设计、生产(包括制造、安装、改造、修理)、维护保养、检验、检测、应急处置及其监督管理活动，适用本条例。」
-/
def domain_67190466cbb5_2 : Domain := ⟨"山东省", "淄博市", "电梯的使用以及与使用安全相关的设计、生产(包括制造、安装、改造、修理)、维护保养、检验、检测、应急处置及其监督管理活动", false⟩
def check_67190466cbb5_2 := route domain_67190466cbb5_2
theorem rule_67190466cbb5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67190466cbb5_2 p c fact other = .included ↔ territory domain_67190466cbb5_2 p c ∧
    fact domain_67190466cbb5_2.subject = .yes ∧ (domain_67190466cbb5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67190466cbb5_2 p c fact other
example : check_67190466cbb5_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_67190466cbb5_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67190466cbb5_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文
第二条　本市行政区域内矛盾纠纷预防、排查、化解以及保障监督等工作，适用本条例。
地域和事项 · 「本市行政区域内矛盾纠纷预防、排查、化解以及保障监督等工作，适用本条例。」
-/
def domain_20d9fd2edc59_2 : Domain := ⟨"山东省", "淄博市", "矛盾纠纷预防、排查、化解以及保障监督等工作", false⟩
def check_20d9fd2edc59_2 := route domain_20d9fd2edc59_2
theorem rule_20d9fd2edc59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20d9fd2edc59_2 p c fact other = .included ↔ territory domain_20d9fd2edc59_2 p c ∧
    fact domain_20d9fd2edc59_2.subject = .yes ∧ (domain_20d9fd2edc59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20d9fd2edc59_2 p c fact other
example : check_20d9fd2edc59_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_20d9fd2edc59_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20d9fd2edc59_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文
第二条　本市行政区域内禁止燃放烟花爆竹及其监督管理活动，适用本规定。
本规定所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹及其监督管理活动，适用本规定。」
-/
def domain_61b347cb2aa0_2 : Domain := ⟨"山东省", "淄博市", "禁止燃放烟花爆竹及其监督管理活动", false⟩
def check_61b347cb2aa0_2 := route domain_61b347cb2aa0_2
theorem rule_61b347cb2aa0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61b347cb2aa0_2 p c fact other = .included ↔ territory domain_61b347cb2aa0_2 p c ∧
    fact domain_61b347cb2aa0_2.subject = .yes ∧ (domain_61b347cb2aa0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61b347cb2aa0_2 p c fact other
example : check_61b347cb2aa0_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_61b347cb2aa0_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61b347cb2aa0_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文
第十九条　周村、淄川、博山、张店区人民政府在水库保护管理中应当履行下列职责：
（一）加强对本辖区水库水源、流域及水利工程设施的管理；
（二）做好本辖区突发性水污染事故的应急处置工作；
（三）宣传贯彻相关法律、法规；
（四）市人民政府规定的其他职责。
分项义务 · 「周村、淄川、博山、张店区人民政府在水库保护管理中应当履行下列职责：」
-/
def check_8036a5a74981_19 := review .obligation 4
theorem rule_8036a5a74981_19 (xs : List Item) :
    check_8036a5a74981_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8036a5a74981_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8036a5a74981_19 (List.replicate 4 .yes) = .clear := by decide
example : check_8036a5a74981_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_8036a5a74981_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文
第二十条　水行政管理部门在水库保护管理中应当履行下列职责：
（一）监督指导水库的保护和管理；
（二）协调配合有关部门和单位做好水库的保护和管理；
（三）设立保护管理标志；
（四）依法查处相关违法行为；
（五）宣传贯彻相关法律、法规；
（六）其他应当依法履行的职责。
分项义务 · 「水行政管理部门在水库保护管理中应当履行下列职责：」
-/
def check_8036a5a74981_20 := review .obligation 6
theorem rule_8036a5a74981_20 (xs : List Item) :
    check_8036a5a74981_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8036a5a74981_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8036a5a74981_20 (List.replicate 6 .yes) = .clear := by decide
example : check_8036a5a74981_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_8036a5a74981_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文
第二十一条　生态环境部门在水库保护管理中应当履行下列职责：
（一）编制水库水污染防治方案，并指导和监督实施；
（二）负责建设项目环境影响评价文件审批，并做好监督工作；
（三）依法实施水污染物排放许可制度，调查处理水污染纠纷和事故；
（四）依法查处水环境污染等违法行为；
（五）其他应当依法履行的职责。
分项义务 · 「生态环境部门在水库保护管理中应当履行下列职责：」
-/
def check_8036a5a74981_21 := review .obligation 5
theorem rule_8036a5a74981_21 (xs : List Item) :
    check_8036a5a74981_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8036a5a74981_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8036a5a74981_21 (List.replicate 5 .yes) = .clear := by decide
example : check_8036a5a74981_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_8036a5a74981_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第二条　本市行政区域内的院前医疗急救及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的院前医疗急救及其监督管理活动，适用本条例。」
-/
def domain_a3808cc90842_2 : Domain := ⟨"山东省", "淄博市", "的院前医疗急救及其监督管理活动", false⟩
def check_a3808cc90842_2 := route domain_a3808cc90842_2
theorem rule_a3808cc90842_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3808cc90842_2 p c fact other = .included ↔ territory domain_a3808cc90842_2 p c ∧
    fact domain_a3808cc90842_2.subject = .yes ∧ (domain_a3808cc90842_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3808cc90842_2 p c fact other
example : check_a3808cc90842_2 "山东省" "淄博市" (fun _ => .yes) .no = .included := by decide
example : check_a3808cc90842_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3808cc90842_2 "山东省" "淄博市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第十一条　 市医疗急救指挥机构应当履行下列职责：
（一）负责院前医疗急救的组织、指挥、调度和急救网络的管理；
（二）负责紧急医疗救援应急物资、装备的储备；
（三）制定院前医疗救援方案，定期组织应急演练；
（四）实行二十四小时值班制度，随时受理呼救；
（五）保障院前医疗急救指挥调度通讯系统及其设备的正常运行；
（六）负责院前医疗急救信息的登记、汇总、统计、保管和报告，并接受查询申请；
（七）组织开展医疗急救专业培训和社会培训、医疗急救知识科普宣传、急救医学新技术的研究和推广；
（八）负责监管和调配本市"120"急救车辆；
（九）参与突发事件的紧急医疗救援以及组织重大节日、庆典和大型会议、群众性活动的医疗急救保障工作；
（十）应当依法履行的其他职责。
分项义务 · 「市医疗急救指挥机构应当履行下列职责：」
-/
def check_a3808cc90842_11 := review .obligation 10
theorem rule_a3808cc90842_11 (xs : List Item) :
    check_a3808cc90842_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a3808cc90842_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a3808cc90842_11 (List.replicate 10 .yes) = .clear := by decide
example : check_a3808cc90842_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_a3808cc90842_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第十四条　"120"急救医院应当履行下列职责：
（一）服从市医疗急救指挥机构的管理、指挥、调度，完成院前医疗急救任务；
（二）建立专业化院前医疗急救队伍，实行二十四小时值班制度；
（三）做好院前医疗急救信息的登记、汇总、统计、保管和报告工作，并接受查询申请；
（四）按照有关规定配备"120"急救车辆以及医疗急救药品、器械、急救设备和急救医务人员等，并对其进行日常管理；
（五）定期开展急救知识、技能的培训及演练；
（六）采取措施，稳定院前医疗急救队伍；
（七）定期向市医疗急救指挥机构报告本院的医疗救治能力；
（八）法律、法规规定的其他职责。
"120"急救医院因不可抗力或者其他特殊原因不能持续提供院前医疗急救服务的，应当立即向市医疗急救指挥机构报告。
鼓励"120"急救医院开展急诊与重症监护一体化建设。
分项义务 · 「"120"急救医院应当履行下列职责：」
-/
def check_a3808cc90842_14 := review .obligation 8
theorem rule_a3808cc90842_14 (xs : List Item) :
    check_a3808cc90842_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a3808cc90842_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a3808cc90842_14 (List.replicate 8 .yes) = .clear := by decide
example : check_a3808cc90842_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_a3808cc90842_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第二十七条　 急危重症患者及其近亲属、监护人提出选择救治医疗机构的，急救人员应当告知其可能存在的风险，在患者或者其近亲属、监护人签字确认后，将其送往所选择的医疗机构，并立即向市医疗急救指挥机构报告。有下列情形之一的，急救人员可以拒绝其选择救治医疗机构的要求：
（一）发生突发事件需对患者进行分流救治的；
（二）法律、法规规定应当对患者进行隔离治疗的。
急救人员拒绝患者及其近亲属、监护人选择救治医疗机构要求的，应当向其说明理由，并如实记录。
在第二十六条第二款、本条第一款规定的情形下，市医疗急救指挥机构接到急救人员的报告后，应当及时通知相关医疗机构做好收治和院内抢救准备。
列举情形之一 · 「有下列情形之一的，急救人员可以拒绝其选择救治医疗机构的要求：」
-/
def check_a3808cc90842_27 := review .alternative 2
theorem rule_a3808cc90842_27 (xs : List Item) :
    check_a3808cc90842_27 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_a3808cc90842_27 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_a3808cc90842_27 (List.replicate 2 .no) = .clear := by decide
example : check_a3808cc90842_27 (List.replicate 2 .unknown) = .pending := by decide
example : check_a3808cc90842_27 (List.replicate 1 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
