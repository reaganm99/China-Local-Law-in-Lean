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

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文
第二十八条　乐山大佛保护范围内的经营者不得从事下列行为：
（一）欺诈、误导消费者；
（二）在游人集散地、步游道等公共场所采取拉客揽客方式兜售商品或者提供服务；
（三）擅自搭棚、设摊、设点、占道或者扩大面积经营；
（四）拦截、追撵或者强登机动车；
（五）其他侵犯消费者权益或者扰乱经营秩序、交通秩序的行为。
市中区人民政府应当组织有关行政管理部门对乐山大佛保护范围内经营的商品和服务价格加强审核和监督管理，保护旅游者的合法权益。
分项禁止 · 「乐山大佛保护范围内的经营者不得从事下列行为：」
-/
def check_97f6520b1cbd_28 := review .prohibition 5
theorem rule_97f6520b1cbd_28 (xs : List Item) :
    check_97f6520b1cbd_28 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_97f6520b1cbd_28 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_97f6520b1cbd_28 (List.replicate 5 .no) = .clear := by decide
example : check_97f6520b1cbd_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_97f6520b1cbd_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第十条　三江岸线保护规划应当包括下列内容：
（一）明确岸线保护控制区、保护目标、用途管控措施，划定严格保护区、控制利用区，绘制分区保护示意图；
（二）对实施生态环境分区管控制度，建设生态屏障、生态廊道和生态网络，实施城乡环境综合整治，提升城市空间品质与活力，完善车行道、步行道、骑行道、驿站、观景平台等公共服务设施和基础设施，加强原生态自然山水格局和原真性地域人文资源保护，创造具有乐山乐水城市个性和时代气息的世界级休闲旅游景观环境，彰显乐山自然生态之美、多彩人文之韵提出具体要求；
（三）按照显山露水、宜散不宜聚、宜低不宜高的原则，提出城镇开发强度分区和容积率、密度等控制性指标，以及高度、立面、界面、色彩、天际线等空间形态控制要求，强化区域空间特色风貌塑造，明确有景观价值的制高点、山水轴线、视线通廊等，严格控制新建高层、高密度建筑；
（四）对乡村地区分类分区提出特色保护、风貌塑造和高度控制等空间形态管控要求，优化乡村山水、田园、村落等空间要素，发挥田野的生态、景观和间隔等功能，营造田园风光，保留具有本土特色和乡土气息的乡村风貌，打造绿色生态宜居的美丽乡村；
（五）其他应当纳入规划管控的内容。
分项义务 · 「三江岸线保护规划应当包括下列内容：」
-/
def check_c5a493458b75_10 := review .obligation 5
theorem rule_c5a493458b75_10 (xs : List Item) :
    check_c5a493458b75_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c5a493458b75_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c5a493458b75_10 (List.replicate 5 .yes) = .clear := by decide
example : check_c5a493458b75_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_c5a493458b75_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第十五条　地方性法规草案有下列情形之一，可以由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草：
（一）关系人民群众切身利益或者人民群众普遍关注的；
（二）经济社会发展急需的；
（三）涉及综合性的或者涉及部门多的；
（四）其他需要由市人民代表大会有关的专门委员会或者常务委员会工作机构组织起草的。
专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草。委托机构负责委托起草工作的组织、管理、监督和评估。
由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草的地方性法规草案，市人民政府有关部门应当主动参与，积极配合。
列举情形之一 · 「地方性法规草案有下列情形之一，可以由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草：」
-/
def check_30daabc5cd8f_15 := review .alternative 4
theorem rule_30daabc5cd8f_15 (xs : List Item) :
    check_30daabc5cd8f_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_30daabc5cd8f_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_30daabc5cd8f_15 (List.replicate 4 .no) = .clear := by decide
example : check_30daabc5cd8f_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_30daabc5cd8f_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第十九条　市容环境卫生实行责任区制度，责任区按照《四川省城乡环境综合治理条例》的规定划定。市容环境卫生责任区管理应当符合下列要求：
（一）责任区域、责任单位、责任人明确；
（二）责任区内容貌秩序规范，环境卫生整洁，环卫设施完好，无乱搭乱建、乱牵乱挂、乱摆乱卖、乱涂乱画等行为；
（三）责任区内无散放宠物和家禽、家畜，无暴露垃圾、粪便、污水，无污迹，无杂物；
（四）责任区内的车辆停放有序。
分项义务 · 「市容环境卫生责任区管理应当符合下列要求：」
-/
def check_2aaf9b5d74ea_19 := review .obligation 4
theorem rule_2aaf9b5d74ea_19 (xs : List Item) :
    check_2aaf9b5d74ea_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2aaf9b5d74ea_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2aaf9b5d74ea_19 (List.replicate 4 .yes) = .clear := by decide
example : check_2aaf9b5d74ea_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_2aaf9b5d74ea_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第二十九条　噪声污染防治应当符合下列要求：
（一）经依法批准的歌舞、游艺等文化娱乐场所从事经营活动时，其噪声排放不超过规定的噪声排放标准；
（二）禁止使用高音广播喇叭或者采用其他超出规定标准噪声的方法招揽顾客、宣传商品或者进行流动性商业宣传；
（三）在商业经营活动中使用空调器、排风扇、冷却塔等可能产生社会生活噪声污染的设备、设施的，其噪声排放不超过规定的噪声排放标准；
（四）禁止任何单位、个人在机关、医院、学校、住宅等噪声敏感建筑物集中区域内使用高音广播喇叭，但紧急情况以及市、县（市、区）人民政府规定的其他特殊情形除外；
（五）使用家用电器、乐器或者进行其他家庭场所活动时，应当控制音量或者采取其他有效措施，避免对周围居民造成干扰；
（六）十二时至十四时、十九时至次日八时禁止在已竣工交付使用的住宅楼、商铺、办公楼等建筑物内使用电钻、电锯、电刨、冲击钻等产生噪声污染的工具进行装修作业；
（七）十二时至十四时、二十二时至次日六时禁止在噪声敏感建筑物集中区域内从事产生噪声污染的建筑施工作业，但抢修、抢险作业和因生产工艺上要求或特殊需要必须连续作业的除外；
（八）高考、中考等特殊期间，不得违反规定进行可能产生噪声影响的活动；
（九）法律法规规定的防治噪声污染的其他要求。
分项义务 · 「噪声污染防治应当符合下列要求：」
-/
def check_2aaf9b5d74ea_29 := review .obligation 9
theorem rule_2aaf9b5d74ea_29 (xs : List Item) :
    check_2aaf9b5d74ea_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2aaf9b5d74ea_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2aaf9b5d74ea_29 (List.replicate 9 .yes) = .clear := by decide
example : check_2aaf9b5d74ea_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_2aaf9b5d74ea_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第三十条　在不影响城市交通、环境卫生和居民生活的前提下，县（市、区）人民政府、街道办事处、乡（镇）人民政府以及公共场所管理者可以确定开展广场舞等户外健身、娱乐活动的场所、时段。
组织开展广场舞等户外健身、娱乐活动应当符合下列要求：
（一）按照规定的场所、时段开展活动；
（二）保持活动场所及其周边环境卫生整洁；
（三）使用音响器材的，应当控制音量，不得干扰周围生活环境；
（四）法律法规规定的其他要求。
分项义务 · 「组织开展广场舞等户外健身、娱乐活动应当符合下列要求：」
-/
def check_2aaf9b5d74ea_30 := review .obligation 4
theorem rule_2aaf9b5d74ea_30 (xs : List Item) :
    check_2aaf9b5d74ea_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2aaf9b5d74ea_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2aaf9b5d74ea_30 (List.replicate 4 .yes) = .clear := by decide
example : check_2aaf9b5d74ea_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_2aaf9b5d74ea_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律法规，符合社会主义道德要求，维护公序良俗，尊重他人合法权利，体现社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_c7e8ba34d264_2 : Domain := ⟨"四川省", "乐山市", "的文明行为促进工作", false⟩
def check_c7e8ba34d264_2 := route domain_c7e8ba34d264_2
theorem rule_c7e8ba34d264_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c7e8ba34d264_2 p c fact other = .included ↔ territory domain_c7e8ba34d264_2 p c ∧
    fact domain_c7e8ba34d264_2.subject = .yes ∧ (domain_c7e8ba34d264_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c7e8ba34d264_2 p c fact other
example : check_c7e8ba34d264_2 "四川省" "乐山市" (fun _ => .yes) .no = .included := by decide
example : check_c7e8ba34d264_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c7e8ba34d264_2 "四川省" "乐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文
第二条　本市行政区域内海绵城市的规划建设、运行维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划建设、运行维护和监督管理等活动，适用本条例。」
-/
def domain_0388459e1c40_2 : Domain := ⟨"四川省", "乐山市", "海绵城市的规划建设、运行维护和监督管理等活动", false⟩
def check_0388459e1c40_2 := route domain_0388459e1c40_2
theorem rule_0388459e1c40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0388459e1c40_2 p c fact other = .included ↔ territory domain_0388459e1c40_2 p c ∧
    fact domain_0388459e1c40_2.subject = .yes ∧ (domain_0388459e1c40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0388459e1c40_2 p c fact other
example : check_0388459e1c40_2 "四川省" "乐山市" (fun _ => .yes) .no = .included := by decide
example : check_0388459e1c40_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0388459e1c40_2 "四川省" "乐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文
第十七条　集中式饮用水水源二级保护区内，除遵守本条例第十六条规定外，禁止下列行为：
（一）使用农药；
（二）新建、改建、扩建排放污染物的建设项目；
（三）从事经营性取土和采石（砂）等活动；
（四）围水造田；
（五）修建墓地；
（六）丢弃及掩埋动物尸体；
（七）从事网箱养殖、施肥养鱼等污染饮用水水体的活动；
（八）法律、法规禁止的其他行为。
集中式饮用水水源二级保护区内从事旅游活动的，应当按照规定采取措施，防止污染饮用水水体。
集中式饮用水水源二级保护区内禁止铺设输送污水、油类、有毒有害物质的管道，但本条例第十四条第二款规定的收集污水并外输的管道除外。
集中式饮用水水源二级保护区内的道路、桥梁、码头及其他可能威胁饮用水水源安全的设施或者装置，应当设置独立的污染物收集、排放和处理系统及隔离设施。
分项禁止 · 「集中式饮用水水源二级保护区内，除遵守本条例第十六条规定外，禁止下列行为：」
-/
def check_ee8a81935659_17 := review .prohibition 8
theorem rule_ee8a81935659_17 (xs : List Item) :
    check_ee8a81935659_17 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_ee8a81935659_17 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_ee8a81935659_17 (List.replicate 8 .no) = .clear := by decide
example : check_ee8a81935659_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_ee8a81935659_17 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文
第三十二条　峨眉山保护范围内的经营者不得从事下列行为：
（一）欺诈、误导消费者；
（二）在游人集散地、步游道等公共场所采取拉客揽客方式兜售商品或者提供服务；
（三）擅自搭棚、设摊、设点、占道或者扩大面积经营；
（四）拦截、追撵或者强登机动车；
（五）其他侵犯消费者权益或者扰乱经营秩序、交通秩序的行为。
峨眉山市人民政府应当组织有关行政管理部门对峨眉山保护范围内经营的商品和服务价格加强审核和监督管理，保护旅游者的合法权益。
分项禁止 · 「峨眉山保护范围内的经营者不得从事下列行为：」
-/
def check_6ddf28d3f5e0_32 := review .prohibition 5
theorem rule_6ddf28d3f5e0_32 (xs : List Item) :
    check_6ddf28d3f5e0_32 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_6ddf28d3f5e0_32 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_6ddf28d3f5e0_32 (List.replicate 5 .no) = .clear := by decide
example : check_6ddf28d3f5e0_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ddf28d3f5e0_32 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
