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

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第十六条　经依法批准的控制性详细规划不得擅自修改。
有下列情形之一的，组织编制单位可以依照法定程序进行修改：
（一）因总体规划发生变化，对城镇布局和功能产生重大影响的；
（二）因城市设计、规划管理单元的控制性详细规划发生变化，需要对具体地块控制性详细规划修改的；
（三）因实施涉及公共利益的市级以上重大工程建设需要修改的；
（四）基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件的；
（五）经组织编制单位组织论证，认为确需修改的。
修改控制性详细规划不得改变城市总体规划、镇总体规划等上位规划确定的强制性内容。已经编制规划管理单元的控制性详细规划的，修改具体地块控制性详细规划指标时，应当在规划管理单元内进行综合平衡。
列举情形之一 · 「有下列情形之一的，组织编制单位可以依照法定程序进行修改：」
-/
def check_751fefcb07a5_16 := review .alternative 5
theorem rule_751fefcb07a5_16 (xs : List Item) :
    check_751fefcb07a5_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_751fefcb07a5_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_751fefcb07a5_16 (List.replicate 5 .no) = .clear := by decide
example : check_751fefcb07a5_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_751fefcb07a5_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第十七条　组织编制单位修改控制性详细规划，在报原审批机关审批前，应当履行下列程序：
（一）组织编制单位对控制性详细规划修改的必要性和可行性进行论证；
（二）在本地的主要媒体、现场公示或者采取其他形式征求规划地段内利害关系人的意见，必要时组织听证；
（三）提出修改控制性详细规划的建议，并向原审批机关提出专题报告，经原审批机关批复同意后，方可组织编制修改方案；
（四）修改后按照法定程序审查报批。报批材料中附具论证和公示相关材料、规划地段内利害关系人意见和处理结果。
分项义务 · 「组织编制单位修改控制性详细规划，在报原审批机关审批前，应当履行下列程序：」
-/
def check_751fefcb07a5_17 := review .obligation 4
theorem rule_751fefcb07a5_17 (xs : List Item) :
    check_751fefcb07a5_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_751fefcb07a5_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_751fefcb07a5_17 (List.replicate 4 .yes) = .clear := by decide
example : check_751fefcb07a5_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_751fefcb07a5_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文
第十六条　建筑垃圾运输单位应当遵守下列规定：
（一）不得超出核准范围承运建筑垃圾；
（二）保持车辆整洁、密闭运输，车辆不得带泥上路行驶，不得沿途泄漏、遗撒；
（三）按照规定的时间、路线行驶；
（四）运输至取得建筑垃圾处理相关核准的消纳场；
（五）运输车辆统一外观标识，安装并规范使用行驶记录仪、卫星定位系统等电子装置；
（六）法律、法规规定的其他要求。
建筑垃圾运输的时间、路线，由环境卫生主管部门会同生态环境、公安、交通运输等部门共同确定；运输时间、路线的确定，应当不影响道路交通安全，避开上下班、上学放学等道路交通流量高峰期。
分项义务 · 「建筑垃圾运输单位应当遵守下列规定：」
-/
def check_8a509f1694d2_16 := review .obligation 6
theorem rule_8a509f1694d2_16 (xs : List Item) :
    check_8a509f1694d2_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8a509f1694d2_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8a509f1694d2_16 (List.replicate 6 .yes) = .clear := by decide
example : check_8a509f1694d2_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_8a509f1694d2_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文
第二十四条　建筑垃圾消纳场应当遵守下列规定：
（一）不得受纳工业固体废物、生活垃圾和危险废物；
（二）不得擅自关闭建筑垃圾消纳场；
（三）分区作业，采取围挡、覆盖、喷淋、硬化出入口道路、清洗设备等降尘措施；
（四）配备摊铺、碾压、照明、排水、消防等设施；
（五）制定防止建筑垃圾崩滑的工程技术措施、环境卫生和安全管理制度，安排专人进行现场管理；
（六）对进入消纳场的运输车辆、消纳建筑垃圾的种类及数量等情况进行记录，并于当月月末汇总数据报告环境卫生主管部门；
（七）达到原设计容量或者因其他原因无法继续受纳建筑垃圾的，应当在停止受纳三个月前报告所在地县（市、区）环境卫生主管部门，并在停止受纳后按照封场计划实施封场；
（八）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_8a509f1694d2_24 := review .obligation 8
theorem rule_8a509f1694d2_24 (xs : List Item) :
    check_8a509f1694d2_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8a509f1694d2_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8a509f1694d2_24 (List.replicate 8 .yes) = .clear := by decide
example : check_8a509f1694d2_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_8a509f1694d2_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文
第十二条　在城市饲养犬只应当遵守下列规定：
（一）不在物业管理区域内饲养列入禁养名录的犬只，不虐待、遗弃犬只；
（二）携犬出户由完全民事行为能力人使用不超过一米五的束犬链（绳）牵引；
（三）不携带犬只进入学校、医院、博物馆、商场、饭店等公共场所或者乘坐公共交通工具，导盲犬、扶助犬等特种犬只除外；
（四）携带犬只乘坐电梯或者上下楼梯，主动避让他人；
（五）携犬人即时清理犬只在公共区域排泄的粪便。
分项义务 · 「在城市饲养犬只应当遵守下列规定：」
-/
def check_f5baf8e9b95c_12 := review .obligation 5
theorem rule_f5baf8e9b95c_12 (xs : List Item) :
    check_f5baf8e9b95c_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f5baf8e9b95c_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f5baf8e9b95c_12 (List.replicate 5 .yes) = .clear := by decide
example : check_f5baf8e9b95c_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_f5baf8e9b95c_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文
第二十一条　机动车排放检验机构应当遵守下列规定：
（一）在工作场所的显著位置，公示检验程序、检验结果、检验视频、检验方法、排放限值标准、收费标准、监督投诉电话等有关事项；
（二）使用经依法检定合格的排放检验设备；
（三）与生态环境主管部门联网，并实时上传完整的检验数据、电子检验报告、视频监控数据及其他管理数据、资料，检验数据和检验报告应当真实、准确；
（四）法律、法规规定的其他事项。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_52e7d72d2274_21 := review .obligation 4
theorem rule_52e7d72d2274_21 (xs : List Item) :
    check_52e7d72d2274_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_52e7d72d2274_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_52e7d72d2274_21 (List.replicate 4 .yes) = .clear := by decide
example : check_52e7d72d2274_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_52e7d72d2274_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文
第八条　电动车停放充电场所应当符合下列要求：
（一）按照电动车停放容量设计，设置的充电设施符合消防安全规范和标准，并与实际充电需求相匹配；
（二）配备消防设施、器材和监控设备；
（三）与其他建筑、疏散通道、安全出口保持有效的安全距离；确需毗邻其他建筑、疏散通道、安全出口或者设置在建筑内的，应当符合消防安全要求；
（四）不得占用消防车道和消防车登高操作场地；
（五）设置于室内的电动车停放充电场所采用防火分隔措施；
（六）充电设施具备充满或者故障自动断电、过载保护、短路保护、漏电保护、充电故障报警等功能；
（七）国家、省其他有关技术标准和要求。
分项义务 · 「电动车停放充电场所应当符合下列要求：」
-/
def check_683f9d47e9aa_8 := review .obligation 7
theorem rule_683f9d47e9aa_8 (xs : List Item) :
    check_683f9d47e9aa_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_683f9d47e9aa_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_683f9d47e9aa_8 (List.replicate 7 .yes) = .clear := by decide
example : check_683f9d47e9aa_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_683f9d47e9aa_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文
第九条　电动车停放充电场所及充电设施管理人，应当履行下列职责：
（一）制定完善电动车停放、充电消防安全管理制度，全面落实消防安全管理主体责任，建立健全应急预案，定期开展应急演练；
（二）加强电动车停放、充电消防安全日常巡查、检查，及时劝阻和制止违反消防法律、法规规定的停放、充电行为，对充电设施、消防设施和器材进行维护、管理，确保符合消防安全要求；
（三）加强相关法律、法规以及消防安全知识宣传，在电动车停放充电场所设置提示牌，提示牌内容包括电动车停放、充电禁止行为、火灾隐患和火灾应急处置措施、主管部门和违法行为投诉举报方式等，引导电动车所有人、使用人规范停车、安全充电；
（四）其他需要依法履行的消防安全管理责任。
分项义务 · 「电动车停放充电场所及充电设施管理人，应当履行下列职责：」
-/
def check_683f9d47e9aa_9 := review .obligation 4
theorem rule_683f9d47e9aa_9 (xs : List Item) :
    check_683f9d47e9aa_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_683f9d47e9aa_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_683f9d47e9aa_9 (List.replicate 4 .yes) = .clear := by decide
example : check_683f9d47e9aa_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_683f9d47e9aa_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文
第十二条　单位和个人不得实施下列行为：
（一）在建筑物公共门厅、共用走道、楼梯间、安全出口停放电动车、存放电动车蓄电池或者为电动车、电动车蓄电池充电；
（二）在未落实防火分隔、监护等防范措施的地下车库或者地下室、半地下室以及建筑架空层内停放电动车、存放电动车蓄电池或者为电动车、电动车蓄电池充电；
（三）从建筑物内乱拉电线和插座为建筑物外的电动车及其蓄电池充电；
（四）携带电动车或者电动车蓄电池进入电梯轿厢及其他进楼入户行为；
（五）在消防车道及消防车登高操作场地等区域停放电动车，妨碍消防车通行和灭火救援；
（六）在电动车停放充电场所及其临近区域放置、使用易燃易爆危险品；
（七）生产、销售、使用不符合有关国家标准、行业标准的电动车及其蓄电池、充电器；
（八）改变电动车及其蓄电池、充电器出厂安全状态的拼装、加装、改装行为；
（九）损坏、挪用或者擅自拆除、停用电动车停放充电场所及充电设施配套的消防设施、器材；
（十）其他违反消防法律、法规规定的电动车停放、充电行为。
分项禁止 · 「单位和个人不得实施下列行为：」
-/
def check_683f9d47e9aa_12 := review .prohibition 10
theorem rule_683f9d47e9aa_12 (xs : List Item) :
    check_683f9d47e9aa_12 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_683f9d47e9aa_12 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_683f9d47e9aa_12 (List.replicate 10 .no) = .clear := by decide
example : check_683f9d47e9aa_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_683f9d47e9aa_12 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文
第二条　本条例适用于本市行政区域内科技创新促进及其相关活动。
本条例所称科技创新，是指从事科学研究、技术创新和科技创新成果转化推广应用的活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新促进及其相关活动。」
-/
def domain_feeca2d03bf8_2 : Domain := ⟨"河南省", "许昌市", "科技创新促进及其相关活动", false⟩
def check_feeca2d03bf8_2 := route domain_feeca2d03bf8_2
theorem rule_feeca2d03bf8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_feeca2d03bf8_2 p c fact other = .included ↔ territory domain_feeca2d03bf8_2 p c ∧
    fact domain_feeca2d03bf8_2.subject = .yes ∧ (domain_feeca2d03bf8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_feeca2d03bf8_2 p c fact other
example : check_feeca2d03bf8_2 "河南省" "许昌市" (fun _ => .yes) .no = .included := by decide
example : check_feeca2d03bf8_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_feeca2d03bf8_2 "河南省" "许昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文
第二十六条　贾鲁河流域保护管理区域内禁止下列行为：
（一）倾倒、抛撒、堆放建筑垃圾、生活垃圾、工业固体废物或者其他固体废物，排放污染物；
（二）猎捕鸟类等野生动物，擅自引进、释放或者丢弃外来物种；
（三）在禁止区域游泳、垂钓；
（四）擅自堆放物料、搭建建（构）筑物；
（五）擅自取土、取水、排水；
（六）损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明设施等；
（七）在河道堤防堤肩、堤坡开垦或者种植农作物、放牧等危害水利工程安全的活动；
（八）在河道内种植阻碍行洪的林木和高秆作物；
（九）法律、法规禁止的其他行为。
前款第三项中的禁止游泳、垂钓的区域，由贾鲁河流域县级水行政主管部门依法划定、公布并设置相应警示标志。
分项禁止 · 「贾鲁河流域保护管理区域内禁止下列行为：」
-/
def check_603d82e533de_26 := review .prohibition 9
theorem rule_603d82e533de_26 (xs : List Item) :
    check_603d82e533de_26 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_603d82e533de_26 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_603d82e533de_26 (List.replicate 9 .no) = .clear := by decide
example : check_603d82e533de_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_603d82e533de_26 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文
第二条　本市行政区域内集中供热的规划建设、经营使用、设施保护、应急保障以及监督管理活动，适用本条例。
本条例所称集中供热，是指利用热源产生的蒸汽、热水，通过市政供热管网向热用户有偿提供生活用热的行为。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内集中供热的规划建设、经营使用、设施保护、应急保障以及监督管理活动，适用本条例。」
-/
def domain_c1de39ad20a4_2 : Domain := ⟨"河南省", "许昌市", "集中供热的规划建设、经营使用、设施保护、应急保障以及监督管理活动", false⟩
def check_c1de39ad20a4_2 := route domain_c1de39ad20a4_2
theorem rule_c1de39ad20a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1de39ad20a4_2 p c fact other = .included ↔ territory domain_c1de39ad20a4_2 p c ∧
    fact domain_c1de39ad20a4_2.subject = .yes ∧ (domain_c1de39ad20a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1de39ad20a4_2 p c fact other
example : check_c1de39ad20a4_2 "河南省" "许昌市" (fun _ => .yes) .no = .included := by decide
example : check_c1de39ad20a4_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1de39ad20a4_2 "河南省" "许昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第十五条　餐厨垃圾产生者应当遵守下列规定：
（一）将餐厨垃圾交由餐厨垃圾收集、运输、处理企业进行收集、运输、处理；
（二）对餐厨垃圾进行单独收集、密闭存放，并将其投放至指定的接收地点；
（三）使用餐厨垃圾收集、运输、处理企业提供的餐厨垃圾专用收集容器，并保持其完好、密闭、整洁；
（四）餐厨垃圾产生量发生较大变化时，提前通知餐厨垃圾收集、运输、处理企业；
（五）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_00fb21695229_15 := review .obligation 5
theorem rule_00fb21695229_15 (xs : List Item) :
    check_00fb21695229_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_00fb21695229_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_00fb21695229_15 (List.replicate 5 .yes) = .clear := by decide
example : check_00fb21695229_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_00fb21695229_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第十七条　餐厨垃圾收集、运输、处理企业在处理环节，应当遵守下列规定：
（一）配备餐厨垃圾处理设施、设备和计量系统，保证其运行良好；
（二）按照国家有关规定和技术标准，对餐厨垃圾采用资源化利用和无害化方式处理；
（三）建立功能完善的信息化管理平台，实现餐厨垃圾接收、计量、处理及核算的全流程透明化管理；
（四）餐厨垃圾存放、处理过程中排放的废气、废水、废渣等废弃物符合生态环境保护要求，防止二次污染；
（五）生产的资源化利用产品符合相关质量标准要求，并将产品去向记入台账；
（六）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾收集、运输、处理企业在处理环节，应当遵守下列规定：」
-/
def check_00fb21695229_17 := review .obligation 6
theorem rule_00fb21695229_17 (xs : List Item) :
    check_00fb21695229_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_00fb21695229_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_00fb21695229_17 (List.replicate 6 .yes) = .clear := by decide
example : check_00fb21695229_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_00fb21695229_17 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
