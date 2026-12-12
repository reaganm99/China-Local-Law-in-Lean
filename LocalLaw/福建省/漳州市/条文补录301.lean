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

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文
第二条　本市行政区域内“漳州110”发展促进工作，适用本条例。
地域和事项 · 「本市行政区域内“漳州110”发展促进工作，适用本条例。」
-/
def domain_9710be20c4a0_2 : Domain := ⟨"福建省", "漳州市", "“漳州110”发展促进工作", false⟩
def check_9710be20c4a0_2 := route domain_9710be20c4a0_2
theorem rule_9710be20c4a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9710be20c4a0_2 p c fact other = .included ↔ territory domain_9710be20c4a0_2 p c ∧
    fact domain_9710be20c4a0_2.subject = .yes ∧ (domain_9710be20c4a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9710be20c4a0_2 p c fact other
example : check_9710be20c4a0_2 "福建省" "漳州市" (fun _ => .yes) .no = .included := by decide
example : check_9710be20c4a0_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9710be20c4a0_2 "福建省" "漳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文
第二条　在本市行政区域内从事农用地土壤污染防治及相关活动，适用本办法。
地域和事项 · 「在本市行政区域内从事农用地土壤污染防治及相关活动，适用本办法。」
-/
def domain_14f6752e9731_2 : Domain := ⟨"福建省", "漳州市", "从事农用地土壤污染防治及相关活动", false⟩
def check_14f6752e9731_2 := route domain_14f6752e9731_2
theorem rule_14f6752e9731_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14f6752e9731_2 p c fact other = .included ↔ territory domain_14f6752e9731_2 p c ∧
    fact domain_14f6752e9731_2.subject = .yes ∧ (domain_14f6752e9731_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14f6752e9731_2 p c fact other
example : check_14f6752e9731_2 "福建省" "漳州市" (fun _ => .yes) .no = .included := by decide
example : check_14f6752e9731_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14f6752e9731_2 "福建省" "漳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理。」
-/
def domain_63f46cd41419_2 : Domain := ⟨"福建省", "漳州市", "的大气污染防治及其监督管理", false⟩
def check_63f46cd41419_2 := route domain_63f46cd41419_2
theorem rule_63f46cd41419_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_63f46cd41419_2 p c fact other = .included ↔ territory domain_63f46cd41419_2 p c ∧
    fact domain_63f46cd41419_2.subject = .yes ∧ (domain_63f46cd41419_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_63f46cd41419_2 p c fact other
example : check_63f46cd41419_2 "福建省" "漳州市" (fun _ => .yes) .no = .included := by decide
example : check_63f46cd41419_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_63f46cd41419_2 "福建省" "漳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第十九条　建筑垃圾运输单位在运输过程中应当遵守下列规定：
（一）按照公安机关交通管理部门规定的时间和路线运输；
（二）运输至建筑垃圾消纳场或者核准处置地点；
（三）保持车辆整洁，密闭装载运输，不得违法超限超载，不得沿途遗撒、泄漏；
（四）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾运输单位在运输过程中应当遵守下列规定：」
-/
def check_06ea1a0f2454_19 := review .obligation 4
theorem rule_06ea1a0f2454_19 (xs : List Item) :
    check_06ea1a0f2454_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_06ea1a0f2454_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_06ea1a0f2454_19 (List.replicate 4 .yes) = .clear := by decide
example : check_06ea1a0f2454_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_06ea1a0f2454_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第二十二条　建筑垃圾消纳场应当遵守下列规定：
（一）按照规定消纳建筑垃圾，不得消纳工业垃圾、生活垃圾和其他有毒有害垃圾；
（二）符合环保相关规定，配备相应的摊铺、碾压、除尘、照明等机械和设备，规范建设排水、消防等设施；
（三）出入口道路进行硬化处理，安全有序消纳建筑垃圾，安装视频监控设备；
（四）离开建筑垃圾消纳场的车辆应当冲洗干净后方可驶离；
（五）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_06ea1a0f2454_22 := review .obligation 5
theorem rule_06ea1a0f2454_22 (xs : List Item) :
    check_06ea1a0f2454_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_06ea1a0f2454_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_06ea1a0f2454_22 (List.replicate 5 .yes) = .clear := by decide
example : check_06ea1a0f2454_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_06ea1a0f2454_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第十一条　以电子设备形式设置户外广告设施的，应当符合下列要求：
（一）不得超过国家标准光限值或者噪声分贝限值；
（二）亮度、颜色、闪烁方式、切换频率不得与交通信号灯、交通标志相同；
（三）不得在每日二十三时至次日七时开启，因重大节日、重要活动以及夜间经济需要，经所在地县（区）城市管理部门批准的除外；
（四）法律、法规规定的其他要求。
分项义务 · 「以电子设备形式设置户外广告设施的，应当符合下列要求：」
-/
def check_5385b59c8073_11 := review .obligation 4
theorem rule_5385b59c8073_11 (xs : List Item) :
    check_5385b59c8073_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5385b59c8073_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5385b59c8073_11 (List.replicate 4 .yes) = .clear := by decide
example : check_5385b59c8073_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_5385b59c8073_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文
第五条　市、县（区）人民政府确定的政务服务中心管理机构，负责统筹、协调、指导、监督和管理进驻本级政务服务中心运行的政务服务工作。具体履行下列职责：
（一）研究制定政务服务中心管理制度并组织实施；
（二）推行政务服务事项全流程网上办理、移动掌上办理、自助终端办理等线上办理渠道；
（三）建立政务服务现场监督、行政效能电子监察、办件抽查制度、"一号制"管理、第三方评估等多元化监督评价体系；
（四）畅通投诉举报渠道，受理有关政务服务的投诉举报并及时回复处理结果；
（五）承担政务服务中心窗口工作人员的日常管理、业务培训、评先评优、绩效考评、年度考核等工作；
（六）指导下级业务工作；
（七）完成本级人民政府交办的其他工作。
分项义务 · 「具体履行下列职责：」
-/
def check_04c9c217521d_5 := review .obligation 7
theorem rule_04c9c217521d_5 (xs : List Item) :
    check_04c9c217521d_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_04c9c217521d_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_04c9c217521d_5 (List.replicate 7 .yes) = .clear := by decide
example : check_04c9c217521d_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_04c9c217521d_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文
第十五条　养殖单位和个人从事海域养殖活动应当遵守下列规定：
（一）养殖范围、规模、密度等符合养殖水域滩涂规划的要求；
（二）按照规定建立养殖生产台账，如实填写并保存生产、用药和产品销售记录；
（三）按照有关标准使用渔药、饵料、饲料、添加剂等养殖投入品；
（四）不得使用对海洋生态环境造成污染的泡沫制品、塑料瓶以及其他不符合海洋生态环境保护要求的材料建造海域养殖设施；
（五）不得使用国家或者地方明令禁止的化学药品；
（六）不得向养殖区域倾倒生产生活垃圾，弃置废弃的养殖设施；
（七）不得在氮磷浓度严重超标的近岸海域新增或者扩大投饵、投肥、投饲海水养殖规模；
（八）对病死的养殖水生动物、植物及时进行无害化处理；
（九）法律法规规定的其他要求。
分项义务 · 「养殖单位和个人从事海域养殖活动应当遵守下列规定：」
-/
def check_d9b4be4ef8e4_15 := review .obligation 9
theorem rule_d9b4be4ef8e4_15 (xs : List Item) :
    check_d9b4be4ef8e4_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d9b4be4ef8e4_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d9b4be4ef8e4_15 (List.replicate 9 .yes) = .clear := by decide
example : check_d9b4be4ef8e4_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_d9b4be4ef8e4_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文
第十八条　海绵城市设施运行维护责任人应当履行下列职责：
（一）按照设计要求、竣工资料、运行状况等建立海绵城市设施维护管理制度和操作规程；
（二）配备相应的人员开展日常巡查、维护；
（三）对损坏或者无法发挥正常功能的海绵城市设施及时予以修复；
（四）在易发生内涝的路段和存在安全隐患的海绵城市设施区域，设置设施标识和安全警示标识；
（五）台风、暴雨等特殊天气来临前后对设施和标识进行专门巡查，及时进行维护；
（六）法律法规规定的其他职责。
分项义务 · 「海绵城市设施运行维护责任人应当履行下列职责：」
-/
def check_643663e2c9d1_18 := review .obligation 6
theorem rule_643663e2c9d1_18 (xs : List Item) :
    check_643663e2c9d1_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_643663e2c9d1_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_643663e2c9d1_18 (List.replicate 6 .yes) = .clear := by decide
example : check_643663e2c9d1_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_643663e2c9d1_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文
第二十四条　生活垃圾经营性处置单位应当遵守下列规定：
（一）按照规定的时间和要求接收并分类处置生活垃圾；
（二）严格按照各项工程技术规范、操作规程和污染控制标准处置生活垃圾，及时处理处置过程中产生的废水、废气、废渣等；
（三）按照规定建立管理台账，计量每日收运、进出场站和处置的生活垃圾，并将相关统计数据和报表报送生活垃圾监督管理部门；
（四）处置设施应当严格按照国家相关规定运行和管理，年度检修计划报送生活垃圾监督管理部门备案；
（五）制定生活垃圾处置应急预案，并报送生活垃圾监督管理部门备案；
（六）国家、省和本市的其他有关规定。
处置单位发现交付的生活垃圾不符合分类要求的，应当要求收集、运输单位改正；拒不改正的，有权拒绝接收，并向所在地的县级生活垃圾监督管理部门报告。
分项义务 · 「生活垃圾经营性处置单位应当遵守下列规定：」
-/
def check_cbaa54626751_24 := review .obligation 6
theorem rule_cbaa54626751_24 (xs : List Item) :
    check_cbaa54626751_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cbaa54626751_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cbaa54626751_24 (List.replicate 6 .yes) = .clear := by decide
example : check_cbaa54626751_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_cbaa54626751_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第八条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量或者改变排放污染物种类的建设项目；
（二）非抚育性、更新性采伐和破坏水源涵养林、水土保持林以及与水源保护相关的植被；
（三）从事可能严重影响水量或者水质的矿产勘查、开采活动；
（四）使用剧毒、高残留农药；
（五）使用含磷洗涤剂，滥用化肥；
（六）擅自排放、倾倒工业、生活污水和垃圾；
（七）法律、法规规定在饮用水水源准保护区内的其他禁止行为。
饮用水水源准保护区实行工业废水、生活污水和固体废物集中处置。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_2b80cc9487a2_8 := review .prohibition 7
theorem rule_2b80cc9487a2_8 (xs : List Item) :
    check_2b80cc9487a2_8 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_2b80cc9487a2_8 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_2b80cc9487a2_8 (List.replicate 7 .no) = .clear := by decide
example : check_2b80cc9487a2_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b80cc9487a2_8 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第九条　在饮用水水源二级保护区内，除第八条规定的禁止行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（四）堆放、存贮可能造成水体污染的固体废物或者其他污染物；
（五）开采矿产或者非疏浚性采砂；
（六）种植会引起土壤退化、污染地表水的速生树种；
（七）新建造陵园、墓地；
（八）使用农药；
（九）从事网箱养殖、旅游等活动未按照规定采取防止水体污染的有效措施；
（十）丢弃病害畜禽尸体和养殖废弃物；
（十一）法律、法规规定在饮用水水源二级保护区内的其他禁止行为。
在饮用水水源二级保护区内，已经建成的排放污染物的建设项目，由市、县级人民政府依法责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除第八条规定的禁止行为外，还禁止下列行为：」
-/
def check_2b80cc9487a2_9 := review .prohibition 11
theorem rule_2b80cc9487a2_9 (xs : List Item) :
    check_2b80cc9487a2_9 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_2b80cc9487a2_9 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_2b80cc9487a2_9 (List.replicate 11 .no) = .clear := by decide
example : check_2b80cc9487a2_9 (List.replicate 11 .unknown) = .pending := by decide
example : check_2b80cc9487a2_9 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第十条　在饮用水水源一级保护区内，除第八、九条规定的禁止行为外，还禁止下列行为：
（一）从事网箱养殖、餐饮、旅游、游泳、垂钓、放生、露营、野炊或者其他可能污染水体的活动；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（三）停靠与保护水源无关的船舶；
（四）法律、法规规定在饮用水水源一级保护区内的其他禁止行为。
在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由市、县级人民政府依法责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除第八、九条规定的禁止行为外，还禁止下列行为：」
-/
def check_2b80cc9487a2_10 := review .prohibition 4
theorem rule_2b80cc9487a2_10 (xs : List Item) :
    check_2b80cc9487a2_10 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_2b80cc9487a2_10 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_2b80cc9487a2_10 (List.replicate 4 .no) = .clear := by decide
example : check_2b80cc9487a2_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_2b80cc9487a2_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第十一条　在饮用水水源保护范围内，禁止下列行为：
（一）清洗装贮过油类或者有毒有害物品的容器和车辆；
（二）使用剧毒、高残留农药；
（三）掩埋病死或者死因不明的动物尸体；
（四）新设排污口；
（五）建设畜禽养殖场、养殖区域；
（六）堆放、存贮固体废物或者其他污染物；
（七）法律、法规规定的其他可能污染水体的行为。
饮用水取水点所在地村（居）民委员会发现违反前款规定的行为的，应当要求行为人立即停止违法行为，消除危害，同时向市、县级人民政府水行政主管部门报告。市、县级人民政府水行政主管部门接到报告后应当及时依法处理。
分项禁止 · 「在饮用水水源保护范围内，禁止下列行为：」
-/
def check_2b80cc9487a2_11 := review .prohibition 7
theorem rule_2b80cc9487a2_11 (xs : List Item) :
    check_2b80cc9487a2_11 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_2b80cc9487a2_11 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_2b80cc9487a2_11 (List.replicate 7 .no) = .clear := by decide
example : check_2b80cc9487a2_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b80cc9487a2_11 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
