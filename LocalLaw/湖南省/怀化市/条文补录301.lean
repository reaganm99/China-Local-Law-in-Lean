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

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文
第十五条　核心保护区的保护应当遵守下列规定：
（一）坚持整体保护和原址保护的原则，保持传统村落传统格局、历史风貌、空间尺度、自然景观，保持传统村落历史信息的真实性、完整性和延续性；
（二）对传统建筑原则上参照文物保护单位的相关要求进行修缮，进行保护性维修和功能利用时不得改建或者拆除，对与传统风貌不协调的建筑应当进行整治和重新装饰，维修的建筑不得超过原有建筑高度，并应当严格控制造型与色彩；
（三）符合本条例第十四条第三项、第四项条件拆除重建的，应当在原址按照原建设规模进行；
（四）新建、改建、扩建、重建，修缮房屋和配套设施，设置标识、广告等，应当符合规划要求，不得破坏整体风貌。
分项义务 · 「核心保护区的保护应当遵守下列规定：」
-/
def check_d9d0476b263e_15 := review .obligation 4
theorem rule_d9d0476b263e_15 (xs : List Item) :
    check_d9d0476b263e_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d9d0476b263e_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d9d0476b263e_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d9d0476b263e_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d9d0476b263e_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文
第十六条　建设控制区的保护应当遵守下列规定：
（一）对与核心保护区风貌不协调的现有建筑，可以进行改造；
（二）新建、改建、扩建、重建和修缮房屋应当符合规划要求，保证建筑形式、体量、风格、色彩与传统村落整体风格协调一致，保证传统村落核心保护区轮廓线和视线走廊不受影响；
（三）做好自然生态环境控制，为核心保护区提供良好的保护屏障和景观背景。
分项义务 · 「建设控制区的保护应当遵守下列规定：」
-/
def check_d9d0476b263e_16 := review .obligation 3
theorem rule_d9d0476b263e_16 (xs : List Item) :
    check_d9d0476b263e_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d9d0476b263e_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d9d0476b263e_16 (List.replicate 3 .yes) = .clear := by decide
example : check_d9d0476b263e_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_d9d0476b263e_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第一条　本规定适用于本市行政区域内住宅物业以及与住宅在同一物业服务区域的其他物业的管理和服务活动。
地域和事项 · 「本规定适用于本市行政区域内住宅物业以及与住宅在同一物业服务区域的其他物业的管理和服务活动。」
-/
def domain_6ec543ecdfa1_1 : Domain := ⟨"湖南省", "怀化市", "住宅物业以及与住宅在同一物业服务区域的其他物业的管理和服务活动", false⟩
def check_6ec543ecdfa1_1 := route domain_6ec543ecdfa1_1
theorem rule_6ec543ecdfa1_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ec543ecdfa1_1 p c fact other = .included ↔ territory domain_6ec543ecdfa1_1 p c ∧
    fact domain_6ec543ecdfa1_1.subject = .yes ∧ (domain_6ec543ecdfa1_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ec543ecdfa1_1 p c fact other
example : check_6ec543ecdfa1_1 "湖南省" "怀化市" (fun _ => .yes) .no = .included := by decide
example : check_6ec543ecdfa1_1 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ec543ecdfa1_1 "湖南省" "怀化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文
第十二条　有下列情形之一的，市、县（市、区）人民政府可以根据实际情况进行补贴、补助或者奖励：
（一）快递物流园区的建设和发展；
（二）经营快递业务的企业和电子商务经营者的发展；
（三）冷链快递和跨境电商的发展；
（四）农村寄递物流体系建设和快递行业融合发展；
（五）快递业与电子商务、旅游、工业、农业等其他产业的协同融合发展；
（六）快递业绿色化、标准化和智能化发展；
（七）其他需要补贴、补助或者奖励的情形。
市、县（市、区）人民政府制定资金补贴、补助或者奖励的具体办法时，应当纳入财政预算，做到专款专用。
列举情形之一 · 「有下列情形之一的，市、县（市、区）人民政府可以根据实际情况进行补贴、补助或者奖励：」
-/
def check_9aa399e23cf7_12 := review .alternative 7
theorem rule_9aa399e23cf7_12 (xs : List Item) :
    check_9aa399e23cf7_12 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_9aa399e23cf7_12 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_9aa399e23cf7_12 (List.replicate 7 .no) = .clear := by decide
example : check_9aa399e23cf7_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_9aa399e23cf7_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第十条　城市公园规划建设应当符合下列要求：
（一）结合历史人文、民族特色、自然资源保护以及市民多样化需求，规划建设专类公园；
（二）规划新建五公顷以上居住区必须预留百分之五以上面积的土地实施城市公园建设；
（三）旧城区改造应当结合城乡统筹建设、城乡环境整治、改造规模和周边公园布局情况，按照市民出行五百米见公园绿地的要求规划建设社区公园、游园，并配备相应设施；
（四）合理设置与城市道路、公园规模等相配套的停车场、公交车停靠站点，并保障公园内交通微循环与城市绿道绿廊等慢行交通系统有效衔接。
分项义务 · 「城市公园规划建设应当符合下列要求：」
-/
def check_946653ca0774_10 := review .obligation 4
theorem rule_946653ca0774_10 (xs : List Item) :
    check_946653ca0774_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_946653ca0774_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_946653ca0774_10 (List.replicate 4 .yes) = .clear := by decide
example : check_946653ca0774_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_946653ca0774_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第十三条　新建、改建、扩建城市公园的，建设单位应当组织编制规划设计方案。
规划设计方案应当符合下列要求：
（一）符合批准的城市公园专项规划；
（二）符合公园设计规范和有关技术标准；
（三）符合周围环境、自然条件；
（四）符合生态环境保护和设施配套要求。
分项义务 · 「规划设计方案应当符合下列要求：」
-/
def check_946653ca0774_13 := review .obligation 4
theorem rule_946653ca0774_13 (xs : List Item) :
    check_946653ca0774_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_946653ca0774_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_946653ca0774_13 (List.replicate 4 .yes) = .clear := by decide
example : check_946653ca0774_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_946653ca0774_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第十七条　公园管理单位应当履行下列职责：
（一）建立健全城市公园管理制度；
（二）负责安全管理、卫生保洁、园林绿化、动植物保护、游览秩序维护；
（三）管理维护城市公园内的设施和景观；
（四）管理和规范城市公园内游憩、健身、文化娱乐及商业配套服务等活动；
（五）建立健全城市公园档案，并予以妥善保存；
（六）制止城市公园内违反法律法规和管理制度的行为，引导社会组织和个人参与城市公园管理服务活动；
（七）制定突发事件应急预案；
（八）法律法规规定的其他职责。
分项义务 · 「公园管理单位应当履行下列职责：」
-/
def check_946653ca0774_17 := review .obligation 8
theorem rule_946653ca0774_17 (xs : List Item) :
    check_946653ca0774_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_946653ca0774_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_946653ca0774_17 (List.replicate 8 .yes) = .clear := by decide
example : check_946653ca0774_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_946653ca0774_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第十八条　城市公园的设施维护、景观管理和卫生保洁应当符合下列要求：
（一）建筑物、构筑物以及各类设施、标识标牌外观完好，符合技术规范，损毁、缺失的设施得到及时修复或者更换；
（二）古树名木及其后备资源、文物古迹、历史建筑保护完好；
（三）植被品种适应生长、形态美观、养护精细；
（四）湖泊、水池等景观水体清洁，水质符合国家有关景观水域的地表水环境质量标准；
（五）环境整洁，符合国家卫生城市标准。
分项义务 · 「城市公园的设施维护、景观管理和卫生保洁应当符合下列要求：」
-/
def check_946653ca0774_18 := review .obligation 5
theorem rule_946653ca0774_18 (xs : List Item) :
    check_946653ca0774_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_946653ca0774_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_946653ca0774_18 (List.replicate 5 .yes) = .clear := by decide
example : check_946653ca0774_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_946653ca0774_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第十九条　城市公园的安全管理应当符合下列要求：
（一）设施定期维护保养，确保安全运行；
（二）危险区域应当有安全警示标识和防护措施，健身、游乐等设施应当有安全警示标识；
（三）定期组织突发事件应急演练，发生突发事件时，按照应急预案采取应急措施，并立即向有关行政主管部门报告；
（四）保障无障碍设施完好、通畅；
（五）科学合理设置视频监控、照明和广播等设施；
（六）做好防火、防汛、防雷等各项安全生产工作，及时排查、处理各类安全隐患。
分项义务 · 「城市公园的安全管理应当符合下列要求：」
-/
def check_946653ca0774_19 := review .obligation 6
theorem rule_946653ca0774_19 (xs : List Item) :
    check_946653ca0774_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_946653ca0774_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_946653ca0774_19 (List.replicate 6 .yes) = .clear := by decide
example : check_946653ca0774_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_946653ca0774_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的区域。」
-/
def domain_4aadcdb051c4_2 : Domain := ⟨"湖南省", "怀化市", "城市建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的区域", false⟩
def check_4aadcdb051c4_2 := route domain_4aadcdb051c4_2
theorem rule_4aadcdb051c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4aadcdb051c4_2 p c fact other = .included ↔ territory domain_4aadcdb051c4_2 p c ∧
    fact domain_4aadcdb051c4_2.subject = .yes ∧ (domain_4aadcdb051c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4aadcdb051c4_2 p c fact other
example : check_4aadcdb051c4_2 "湖南省" "怀化市" (fun _ => .yes) .no = .included := by decide
example : check_4aadcdb051c4_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4aadcdb051c4_2 "湖南省" "怀化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第十一条　市容环境卫生责任人应当履行下列责任：
（一）保持市容整洁；
（二）保持环境卫生清洁；
（三）按照规定设置环境卫生设施，保持完好、整洁；
（四）法律、法规、规章规定的其他市容环境卫生工作。
分项义务 · 「市容环境卫生责任人应当履行下列责任：」
-/
def check_4aadcdb051c4_11 := review .obligation 4
theorem rule_4aadcdb051c4_11 (xs : List Item) :
    check_4aadcdb051c4_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4aadcdb051c4_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4aadcdb051c4_11 (List.replicate 4 .yes) = .clear := by decide
example : check_4aadcdb051c4_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_4aadcdb051c4_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第九条　物业服务企业负责物业服务区域内的扬尘污染防治工作，应当遵守下列规定：
（一）参照本条例第十四条第二款规定进行绿化作业；
（二）参照本条例第十五条第一款规定进行清扫保洁作业；
（三）采取事前告知或者签订协议等有效措施督促业主落实装饰装修扬尘污染防治措施；
（四）不得允许未采取装袋运输措施的砂石等易产生扬尘污染的材料进入物业服务区域；
（五）落实地下停车场、露天停车泊位扬尘污染防治措施，对易产生扬尘污染的裸露地面及时采取水泥、沥青硬化等防尘措施；
（六）对未落实扬尘污染防治的装饰装修活动，书面通知业主立即整改；拒不整改的，二十四小时内提交城市管理主管部门处理。
分项义务 · 「物业服务企业负责物业服务区域内的扬尘污染防治工作，应当遵守下列规定：」
-/
def check_0abd37a36a3b_9 := review .obligation 6
theorem rule_0abd37a36a3b_9 (xs : List Item) :
    check_0abd37a36a3b_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0abd37a36a3b_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_9 (List.replicate 6 .yes) = .clear := by decide
example : check_0abd37a36a3b_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_0abd37a36a3b_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十一条　房屋建筑和拆除工程施工除符合本条例第十条的规定外，还应当符合下列要求：
（一）施工脚手架外侧设置符合标准的密闭式防尘安全网，在保证安全的前提下拆除时采取洒水、喷雾等措施；
（二）易产生扬尘污染的材料采取有效覆盖措施，粉末状材料密封存放；
（三）易产生扬尘污染的机械作业采取局部覆盖、喷淋等措施；
（四）建筑垃圾、工程渣土在二十四小时内清运，不能及时清运的，采取覆盖密闭式防尘网（布）等措施。
分项义务 · 「房屋建筑和拆除工程施工除符合本条例第十条的规定外，还应当符合下列要求：」
-/
def check_0abd37a36a3b_11 := review .obligation 4
theorem rule_0abd37a36a3b_11 (xs : List Item) :
    check_0abd37a36a3b_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0abd37a36a3b_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_11 (List.replicate 4 .yes) = .clear := by decide
example : check_0abd37a36a3b_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_0abd37a36a3b_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十二条　市政基础设施、城市道路、地下管线等工程施工除符合本条例第十条的规定外，还应当符合下列要求：
（一）实施路面切割、挖掘、破碎、清扫等作业时，采取洒水、喷雾等措施；
（二）采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖或者洒水等措施；
（三）对机动车辆通行的临时道路实施硬化、洒水和清扫；
（四）下水道的清疏污泥即清即运，不得在道路上堆积。
路面严重破损的，交通运输主管部门、公安机关交通管理部门应当采取限制载重车辆通行或者限制机动车辆通行速度等防尘措施，道路管理单位应当及时修复破损路面。
分项义务 · 「市政基础设施、城市道路、地下管线等工程施工除符合本条例第十条的规定外，还应当符合下列要求：」
-/
def check_0abd37a36a3b_12 := review .obligation 4
theorem rule_0abd37a36a3b_12 (xs : List Item) :
    check_0abd37a36a3b_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0abd37a36a3b_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_12 (List.replicate 4 .yes) = .clear := by decide
example : check_0abd37a36a3b_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_0abd37a36a3b_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十三条　装饰装修施工应当符合下列要求：
（一）砂石等易产生扬尘污染的材料和垃圾采取装袋运输、覆盖存放措施，运输途中不得泄漏、撒落；
（二）墙体拆改、开槽切割等易产生扬尘污染的施工采取关闭门窗、喷淋、局部覆盖等措施；
（三）不得占用道路搅拌砂浆、加工建材或者堆放垃圾，不得高空抛撒垃圾；
（四）城市道路两侧的建（构）筑物外观装修设置硬质围挡或者密闭式防尘网。
分项义务 · 「装饰装修施工应当符合下列要求：」
-/
def check_0abd37a36a3b_13 := review .obligation 4
theorem rule_0abd37a36a3b_13 (xs : List Item) :
    check_0abd37a36a3b_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0abd37a36a3b_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_13 (List.replicate 4 .yes) = .clear := by decide
example : check_0abd37a36a3b_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_0abd37a36a3b_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十四条　公园、广场等大规模的园林绿化工程施工，应当采取本条例第十条规定的扬尘污染防治措施。
实施城市道路绿化作业应当符合下列要求：
（一）除零星绿化外，施工工地周围按照规范要求设置硬质围挡；
（二）施工过程中易产生扬尘环节实行湿法作业；
（三）绿化作业土壤不得直接倾倒在道路上，弃土及时清运，不能及时清运的，采取覆盖、洒水等有效措施；
（四）栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等有效措施；
（五）道路中心隔离带、分车带、路边绿化及日常维护时，回填土边缘低于路缘石五厘米以上；
（六）绿化带、行道树下的裸露土地进行覆盖或者绿化。
分项义务 · 「实施城市道路绿化作业应当符合下列要求：」
-/
def check_0abd37a36a3b_14 := review .obligation 6
theorem rule_0abd37a36a3b_14 (xs : List Item) :
    check_0abd37a36a3b_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0abd37a36a3b_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_14 (List.replicate 6 .yes) = .clear := by decide
example : check_0abd37a36a3b_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_0abd37a36a3b_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十五条　实施城市道路保洁作业时，应当符合下列要求：
（一）城市主次道路实行清洁动力机械化清扫，其他道路逐步推广清洁动力机械化清扫；
（二）易产生扬尘污染的人工清扫，采取洒水、喷雾等有效抑尘措施；
（三）采用水冲式清扫的，同时清理道路冲洗后两侧的泥土、泥浆及垃圾。
旅游景区、广场、公园、停车场、车站、市场、洗车场等露天公共场所，经营管理单位应当依照前款规定进行清扫保洁。
分项义务 · 「实施城市道路保洁作业时，应当符合下列要求：」
-/
def check_0abd37a36a3b_15 := review .obligation 3
theorem rule_0abd37a36a3b_15 (xs : List Item) :
    check_0abd37a36a3b_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0abd37a36a3b_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_15 (List.replicate 3 .yes) = .clear := by decide
example : check_0abd37a36a3b_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_0abd37a36a3b_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十七条　煤炭、垃圾、渣土、砂石、土方、灰浆、泥浆、商品混凝土、预拌砂浆等散装、流体物料的运输，应当符合下列要求：
（一）运输垃圾、渣土、土方、灰浆、泥浆、商品混凝土、预拌砂浆采用全密闭化车辆，保证车厢密闭完整，运输煤炭、砂石等其他散装物料的车辆采取覆盖等防止物料遗撒的措施，运输途中不得泄漏、撒落；
（二）运输车辆在除泥、冲洗干净后方可驶出装卸场所；
（三）运输车辆倾倒物料后，继续采取覆盖或者密闭等措施，行驶途中不得泄漏、撒落。
散装物料需要在城镇公共场所装卸作业的，应当装袋运输和装卸，不得泄漏、撒落。
分项义务 · 「煤炭、垃圾、渣土、砂石、土方、灰浆、泥浆、商品混凝土、预拌砂浆等散装、流体物料的运输，应当符合下列要求：」
-/
def check_0abd37a36a3b_17 := review .obligation 3
theorem rule_0abd37a36a3b_17 (xs : List Item) :
    check_0abd37a36a3b_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0abd37a36a3b_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_17 (List.replicate 3 .yes) = .clear := by decide
example : check_0abd37a36a3b_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_0abd37a36a3b_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第十九条　商品混凝土和预拌砂浆生产应当符合下列要求：
（一）建立扬尘污染防治管理制度，落实专人负责扬尘污染防治工作；
（二）粉料仓上料口采用密闭性良好的接口装置，加强对粉料仓收尘装置的维护保养，切实发挥收尘作用；
（三）搅拌站出入口及场区地面硬化，出口处设置车辆冲洗设施，并且有专人负责清扫洒水、保洁，保证车辆轮胎干净。
分项义务 · 「商品混凝土和预拌砂浆生产应当符合下列要求：」
-/
def check_0abd37a36a3b_19 := review .obligation 3
theorem rule_0abd37a36a3b_19 (xs : List Item) :
    check_0abd37a36a3b_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0abd37a36a3b_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_19 (List.replicate 3 .yes) = .clear := by decide
example : check_0abd37a36a3b_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_0abd37a36a3b_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第二十条　工业物料、工业固体废弃物等易产生扬尘污染物料的堆放，应当符合下列要求：
（一）划分物料堆放区域和道路的界限，硬化场坪、路面，场区和道路推行清洁动力机械化清扫、冲洗等作业方式，保持整洁；
（二）物料密闭贮存；不能密闭的，设置高于堆放物高度百分之十以上的严密围挡，覆盖密闭式防尘网（布）；
（三）物料需要频繁装卸作业的，在密闭车间进行；堆场露天装卸作业的，采取喷淋、洒水等措施；
（四）采用密闭输送设备作业的，在装卸处采取吸尘、喷淋等措施；
（五）废弃物料及时处置，临时堆放的，采取设置高于堆放物高度百分之十以上的严密围挡或者有效覆盖等措施；
（六）工业固体废弃物的大型堆放场所，采取喷淋、覆盖密闭式防尘网（布）、喷洒抑尘剂等有效措施。
分项义务 · 「工业物料、工业固体废弃物等易产生扬尘污染物料的堆放，应当符合下列要求：」
-/
def check_0abd37a36a3b_20 := review .obligation 6
theorem rule_0abd37a36a3b_20 (xs : List Item) :
    check_0abd37a36a3b_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0abd37a36a3b_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0abd37a36a3b_20 (List.replicate 6 .yes) = .clear := by decide
example : check_0abd37a36a3b_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_0abd37a36a3b_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_14cdf8b422bc_2 : Domain := ⟨"湖南省", "怀化市", "的文明行为促进工作", false⟩
def check_14cdf8b422bc_2 := route domain_14cdf8b422bc_2
theorem rule_14cdf8b422bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14cdf8b422bc_2 p c fact other = .included ↔ territory domain_14cdf8b422bc_2 p c ∧
    fact domain_14cdf8b422bc_2.subject = .yes ∧ (domain_14cdf8b422bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14cdf8b422bc_2 p c fact other
example : check_14cdf8b422bc_2 "湖南省" "怀化市" (fun _ => .yes) .no = .included := by decide
example : check_14cdf8b422bc_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14cdf8b422bc_2 "湖南省" "怀化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文
第十二条　在校园文明方面，应当遵守下列文明行为规范：
（一）学校坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成；
（二）教师遵守职业道德规范，不歧视、体罚、侮辱学生；
（三）学生遵守学生守则，尊敬师长，友爱互助，不得欺凌同学，不得沉迷网络游戏；
（四）家长和社会关心支持教育，关爱师生，不得扰乱教育教学秩序和危害师生人身安全；
（五）其他校园文明行为。
分项义务 · 「在校园文明方面，应当遵守下列文明行为规范：」
-/
def check_14cdf8b422bc_12 := review .obligation 5
theorem rule_14cdf8b422bc_12 (xs : List Item) :
    check_14cdf8b422bc_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_14cdf8b422bc_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_14cdf8b422bc_12 (List.replicate 5 .yes) = .clear := by decide
example : check_14cdf8b422bc_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_14cdf8b422bc_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文
第十四条　在文明旅游方面，应当遵守下列行为规范：
（一）遵守景区、景点管理制度，服从工作人员引导和管理；
（二）爱护文物古迹、自然人文景观、旅游设施；
（三）尊重当地民族传统、风俗习惯；
（四）诚信经营，不得欺客宰客；
（五）其他旅游文明行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列行为规范：」
-/
def check_14cdf8b422bc_14 := review .obligation 5
theorem rule_14cdf8b422bc_14 (xs : List Item) :
    check_14cdf8b422bc_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_14cdf8b422bc_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_14cdf8b422bc_14 (List.replicate 5 .yes) = .clear := by decide
example : check_14cdf8b422bc_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_14cdf8b422bc_14 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
