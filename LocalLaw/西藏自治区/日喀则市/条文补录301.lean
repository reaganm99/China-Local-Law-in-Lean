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

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文
第二十条　执法检查结束后，执法检查组应当向主任会议报告执法检查情况。
执法检查报告应当包括下列内容：
（一）执法检查工作的基本情况；
（二）对所检查法律、法规或者相关法律制度实施情况的评价；
（三）法律、法规或者相关法律制度实施中存在的主要问题及其原因分析；
（四）改进执法工作的建议；
（五）有关修改完善法律、法规的建议；
（六）其他意见和建议。
分项义务 · 「执法检查报告应当包括下列内容：」
-/
def check_a497df2b440f_20 := review .obligation 6
theorem rule_a497df2b440f_20 (xs : List Item) :
    check_a497df2b440f_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a497df2b440f_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a497df2b440f_20 (List.replicate 6 .yes) = .clear := by decide
example : check_a497df2b440f_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_a497df2b440f_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文
第十条　城市公园的设施维护、景观管理、环境卫生应当符合下列要求：
（一）建（构）筑物以及各类设施设备符合技术规范和标准，功能完好、正常使用；
（二）广告牌、展示牌、宣传栏等标识标牌保持整齐完好、内容清晰，并与城市公园的风貌相协调；
（三）古树名木、具有文化价值的建（构）筑物和历史遗迹遗存、具有科学价值的自然遗迹保护完好；
（四）保持景观水体清洁，水面无漂浮物，水质符合景观用水标准；
（五）保持环境卫生整洁，符合环境卫生质量标准，实行垃圾分类管理，无暴露垃圾、污物等。
分项义务 · 「城市公园的设施维护、景观管理、环境卫生应当符合下列要求：」
-/
def check_59fb2faa2dd2_10 := review .obligation 5
theorem rule_59fb2faa2dd2_10 (xs : List Item) :
    check_59fb2faa2dd2_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_59fb2faa2dd2_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_59fb2faa2dd2_10 (List.replicate 5 .yes) = .clear := by decide
example : check_59fb2faa2dd2_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_59fb2faa2dd2_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文
第十一条　城市公园的安全管理应当符合下列要求：
（一）建立健全安全生产责任制，做好隐患排查治理，提高安全管理水平；
（二）制定突发事件应急预案，定期开展演练，做好应急处置；
（三）消防、照明、广播等设施设备，水电、燃气、通信等管线按照景观要求和相关安全规范合理设置，定期进行检测、维护；
（四）危险区域设置安全警示标识，并采取防护措施；
（五）健身、游乐等设施符合有关技术规范和安全标准，公示安全须知，并做好维护保养；
（六）消防通道、无障碍通道保持完好、通畅。
分项义务 · 「城市公园的安全管理应当符合下列要求：」
-/
def check_59fb2faa2dd2_11 := review .obligation 6
theorem rule_59fb2faa2dd2_11 (xs : List Item) :
    check_59fb2faa2dd2_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_59fb2faa2dd2_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_59fb2faa2dd2_11 (List.replicate 6 .yes) = .clear := by decide
example : check_59fb2faa2dd2_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_59fb2faa2dd2_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第十条　城市道路及其附属设施应当符合下列规定：
（一）保持城市道路路面和人行道平整，保持道缘石、无障碍设施完好；
（二）保持桥梁、街道、人行道、人行天桥、人行地下通道畅通、整洁、完好；
（三）保持城市道路和桥梁上设置的隔离墩、隔音板、防护栏、防护墙、给排水、井盖等设施整洁、完好。
分项义务 · 「城市道路及其附属设施应当符合下列规定：」
-/
def check_1dd3474418d0_10 := review .obligation 3
theorem rule_1dd3474418d0_10 (xs : List Item) :
    check_1dd3474418d0_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1dd3474418d0_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1dd3474418d0_10 (List.replicate 3 .yes) = .clear := by decide
example : check_1dd3474418d0_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_1dd3474418d0_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第十六条　公共排水设施应当符合下列要求：
（一）井（沟）盖规范、完好；
（二）泵站完好，运行正常，定期维护，及时修复；
（三）管网完整，污水、雨后积水排放通畅。
分项义务 · 「公共排水设施应当符合下列要求：」
-/
def check_1dd3474418d0_16 := review .obligation 3
theorem rule_1dd3474418d0_16 (xs : List Item) :
    check_1dd3474418d0_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1dd3474418d0_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1dd3474418d0_16 (List.replicate 3 .yes) = .clear := by decide
example : check_1dd3474418d0_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_1dd3474418d0_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第二十二条　城市管线管理，应当符合下列要求：
（一）新建各类管线应入地敷设，按照设计施工规范不能入地或者现场不具备入地条件的，按照规划要求规范设置；
（二）对已有架空管线，权属单位应制定改造计划，逐步将架空管线、楼体附着管线改造入地或者采取隐蔽设置；
（三）管线出现脱落、断裂、倾斜等问题时，及时养护维修，废弃的及时撤除。
禁止擅自在城市道路、公共场所上空及住宅、楼宇之间设置架空管线。
分项义务 · 「城市管线管理，应当符合下列要求：」
-/
def check_1dd3474418d0_22 := review .obligation 3
theorem rule_1dd3474418d0_22 (xs : List Item) :
    check_1dd3474418d0_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1dd3474418d0_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1dd3474418d0_22 (List.replicate 3 .yes) = .clear := by decide
example : check_1dd3474418d0_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_1dd3474418d0_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第二十七条　市、县（区）人民政府根据需要，可以划定早市、夜市、临时农副产品市场等临时设摊经营区。
在临时设摊经营区域内从事经营活动，应当符合下列要求：
（一）按照规定的时间、地点、区域范围经营；
（二）按照规定配备经营和卫生设施，保持整洁完好、摆放有序；
（三）按照规定处理废物和污水，保持干净整洁；
（四）使用电、燃气等清洁能源；
（五）法律法规规定的其他要求。
分项义务 · 「在临时设摊经营区域内从事经营活动，应当符合下列要求：」
-/
def check_1dd3474418d0_27 := review .obligation 5
theorem rule_1dd3474418d0_27 (xs : List Item) :
    check_1dd3474418d0_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1dd3474418d0_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1dd3474418d0_27 (List.replicate 5 .yes) = .clear := by decide
example : check_1dd3474418d0_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_1dd3474418d0_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第三十四条　城市绿化应当符合下列要求：
（一）设计、建设、管理、养护符合相关规范；
（二）注重景观、生态、游憩、文化、防灾等功能，兼顾城市区域功能和生物多样性；
（三）绿地、绿化隔离带布局合理，与周边环境相协调；
（四）兼顾道路、管线安全使用和树木的正常生长，与地上地下的管线及其他设施保持国家标准规定的安全间距；
（五）法律法规规定的其他要求。
分项义务 · 「城市绿化应当符合下列要求：」
-/
def check_1dd3474418d0_34 := review .obligation 5
theorem rule_1dd3474418d0_34 (xs : List Item) :
    check_1dd3474418d0_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1dd3474418d0_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1dd3474418d0_34 (List.replicate 5 .yes) = .clear := by decide
example : check_1dd3474418d0_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_1dd3474418d0_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第四十二条　任何单位和个人不得实施下列行为：
（一）在市、县（区）人民政府禁止的区域和时段内燃放烟花爆竹；
（二）在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地；
（三）在城市建成区、人口集中区域和医院、学校、幼儿园、养老院等其他需要特殊保护的区域及其周边露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质，焚烧垃圾、电子废物、油毡、废油渣、沥青、橡胶、塑料、皮革以及其他可能产生有毒有害烟尘和恶臭气体的物质。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_1dd3474418d0_42 := review .prohibition 3
theorem rule_1dd3474418d0_42 (xs : List Item) :
    check_1dd3474418d0_42 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_1dd3474418d0_42 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_1dd3474418d0_42 (List.replicate 3 .no) = .clear := by decide
example : check_1dd3474418d0_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_1dd3474418d0_42 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文
第二条　本市行政区域内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护与保护，向城镇排水设施排水与污水处理，以及城镇内涝防治，适用本条例。
本条例所称城镇排水与污水处理，是指对城镇的生产经营废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放行为。
本条例所称城镇排水与污水处理设施，包括公共排水与污水处理设施和自建排水与污水处理设施。公共排水与污水处理设施是指政府投资建设的提供公共服务的排水与污水处理设施，包括排水管网（管道）、调蓄池、泵站、闸门、检查井、具有排水功能的沟渠、雨水收集设施、污水处理厂及其他附属设施等。自建排水与污水处理设施是指产权所有者自行建设的排水与污水处理设施，包括出户管、化粪池、隔油池、沉淀池、检查井、排水管网（管道）、污水处理站及其他附属设施等。
地域和事项 · 「本市行政区域内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护与保护，向城镇排水设施排水与污水处理，以及城镇内涝防治，适用本条例。」
-/
def domain_923ae85274b8_2 : Domain := ⟨"西藏自治区", "日喀则市", "城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护与保护，向城镇排水设施排水与污水处理，以及城镇内涝防治", false⟩
def check_923ae85274b8_2 := route domain_923ae85274b8_2
theorem rule_923ae85274b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_923ae85274b8_2 p c fact other = .included ↔ territory domain_923ae85274b8_2 p c ∧
    fact domain_923ae85274b8_2.subject = .yes ∧ (domain_923ae85274b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_923ae85274b8_2 p c fact other
example : check_923ae85274b8_2 "西藏自治区" "日喀则市" (fun _ => .yes) .no = .included := by decide
example : check_923ae85274b8_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_923ae85274b8_2 "西藏自治区" "日喀则市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文
第二条　本市行政区域内的文明行为促进工作及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_70d7f58dc077_2 : Domain := ⟨"西藏自治区", "日喀则市", "的文明行为促进工作及其相关活动", false⟩
def check_70d7f58dc077_2 := route domain_70d7f58dc077_2
theorem rule_70d7f58dc077_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70d7f58dc077_2 p c fact other = .included ↔ territory domain_70d7f58dc077_2 p c ∧
    fact domain_70d7f58dc077_2.subject = .yes ∧ (domain_70d7f58dc077_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70d7f58dc077_2 p c fact other
example : check_70d7f58dc077_2 "西藏自治区" "日喀则市" (fun _ => .yes) .no = .included := by decide
example : check_70d7f58dc077_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70d7f58dc077_2 "西藏自治区" "日喀则市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文
第五条　市、县（区）精神文明建设委员会统筹协调、组织推进本行政区域内的文明行为促进工作。
市、县（区）精神文明建设委员会工作机构负责本行政区域内文明行为促进的具体工作，应当履行下列职责：
（一）指导协调、监督检查和评估考核文明行为促进工作；
（二）将文明行为促进工作纳入群众性精神文明创建活动和年度目标责任考核；
（三）分析掌握本行政区域文明行为促进工作情况，总结推广文明行为促进工作先进经验，评选表彰文明行为促进工作先进典型；
（四）开展社会主义核心价值观教育、爱国主义教育、民族团结进步教育、反分裂斗争教育、新旧西藏对比教育和马克思主义国家观、历史观、民族观、文化观、宗教观教育以及唯物论、无神论教育；
（五）组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动；
（六）其他依法应当履行的职责。
分项义务 · 「市、县（区）精神文明建设委员会工作机构负责本行政区域内文明行为促进的具体工作，应当履行下列职责：」
-/
def check_70d7f58dc077_5 := review .obligation 6
theorem rule_70d7f58dc077_5 (xs : List Item) :
    check_70d7f58dc077_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_70d7f58dc077_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_70d7f58dc077_5 (List.replicate 6 .yes) = .clear := by decide
example : check_70d7f58dc077_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_70d7f58dc077_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第十二条　河道采砂规划应当包括下列内容：
（一）河道演变分析，可利用砂石总量及补给分析；
（二）可采区、禁采区，可采期、禁采期；
（三）采砂控制总量、年度控制总量和控制开采范围与高程；
（四）采砂作业方式，采砂作业设备及控制数量；
（五）堆砂场、筛砂场的地点、范围、控制数量及布局；
（六）弃料堆放地点、处理方式、现场清理和恢复要求；
（七）采砂影响分析评价；
（八）规划实施与管理；
（九）法律法规规定的其他内容。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_014df20eb905_12 := review .obligation 9
theorem rule_014df20eb905_12 (xs : List Item) :
    check_014df20eb905_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_014df20eb905_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_014df20eb905_12 (List.replicate 9 .yes) = .clear := by decide
example : check_014df20eb905_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_014df20eb905_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第十七条　河道采砂实施方案应当包括下列内容：
（一）采区基本情况；
（二）许可方式、期限；
（三）采区现场监管方案；
（四）采区砂石开采范围、开采高程和开采总量；
（五）采砂作业方式、采砂作业设备以及运砂路线；
（六）临时堆砂场、卸砂点控制数量和布局，存放时限和清理要求；
（七）弃料处理和现场清理、平整措施；
（八）河道清理、修复方案；
（九）采砂影响分析、评价及处理措施；
（十）其他需要明确的事项。
分项义务 · 「河道采砂实施方案应当包括下列内容：」
-/
def check_014df20eb905_17 := review .obligation 10
theorem rule_014df20eb905_17 (xs : List Item) :
    check_014df20eb905_17 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_014df20eb905_17 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_014df20eb905_17 (List.replicate 10 .yes) = .clear := by decide
example : check_014df20eb905_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_014df20eb905_17 (List.replicate 9 .no) = .wrongCount := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文
第七条　市房地产行政主管部门履行下列职责：
（一）制定并组织实施物业管理相关政策措施；
（二）指导县（区）房地产行政主管部门依法开展物业管理活动的监督管理工作；
（三）指导、监督专项维修资金的筹集、管理和使用；
（四）建立业主委员会委员培训制度；
（五）制定临时管理规约、业主大会议事规则、物业服务合同等示范文本；
（六）建立物业管理信用信息系统；
（七）指导行业协会制定并实施自律性规范；
（八）法律法规规定的其他职责。
分项义务 · 「市房地产行政主管部门履行下列职责：」
-/
def check_b6f896f333dd_7 := review .obligation 8
theorem rule_b6f896f333dd_7 (xs : List Item) :
    check_b6f896f333dd_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b6f896f333dd_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b6f896f333dd_7 (List.replicate 8 .yes) = .clear := by decide
example : check_b6f896f333dd_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_b6f896f333dd_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文
第八条　县（区）房地产行政主管部门履行下列职责：
（一）依法确定、调整物业服务区域；
（二）指导、监督业主大会和业主委员会依法履行职责；
（三）监督专项维修资金的使用；
（四）组织对辖区内业主委员会委员开展培训；
（五）指导街道办事处（乡镇人民政府）依法开展物业管理相关工作；
（六）法律法规规定的其他职责。
分项义务 · 「县（区）房地产行政主管部门履行下列职责：」
-/
def check_b6f896f333dd_8 := review .obligation 6
theorem rule_b6f896f333dd_8 (xs : List Item) :
    check_b6f896f333dd_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b6f896f333dd_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b6f896f333dd_8 (List.replicate 6 .yes) = .clear := by decide
example : check_b6f896f333dd_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_b6f896f333dd_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文
第十条　街道办事处（乡镇人民政府）履行下列职责：
（一）组织、协调、指导本辖区内业主大会的成立和业主委员会的选举换届，并办理相关备案手续；
（二）指导、监督业主大会、业主委员会依法履行职责，有权撤销其作出的违反法律法规的决定；
（三）指导、监督辖区内物业管理项目的移交和接管，指导、协调物业服务人依法履行义务，调处物业管理纠纷，统筹协调、监督管理辖区内物业管理活动；
（四）法律法规规定的其他职责。
居民委员会在街道办事处（乡镇人民政府）的指导下开展具体工作。
分项义务 · 「街道办事处（乡镇人民政府）履行下列职责：」
-/
def check_b6f896f333dd_10 := review .obligation 4
theorem rule_b6f896f333dd_10 (xs : List Item) :
    check_b6f896f333dd_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b6f896f333dd_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b6f896f333dd_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b6f896f333dd_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b6f896f333dd_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文
第三十二条　业主、物业使用人、物业服务人等不得实施下列行为：
（一）擅自拆改建筑物主体、承重结构；
（二）擅自利用共用部位、共用设施设备进行经营；
（三）违法搭建建筑物、构筑物、障碍物或者擅自挖掘地下空间；
（四）在建筑内的公共门厅、疏散通道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电；
（五）擅自拆改共用供水、排水、再生水等管线；
（六）从建筑物中抛掷物品；
（七）制造噪声干扰他人正常生活；
（八）侵占绿地、毁坏绿化植物和绿化设施；
（九）通过设置地锁、石墩、栅栏等障碍物和乱堆乱放杂物等方式，占用、堵塞、封闭消防通道、疏散通道等共用部位，或者损坏消防设施等共用设施设备；
（十）法律法规禁止的其他行为。
分项禁止 · 「业主、物业使用人、物业服务人等不得实施下列行为：」
-/
def check_b6f896f333dd_32 := review .prohibition 10
theorem rule_b6f896f333dd_32 (xs : List Item) :
    check_b6f896f333dd_32 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_b6f896f333dd_32 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_b6f896f333dd_32 (List.replicate 10 .no) = .clear := by decide
example : check_b6f896f333dd_32 (List.replicate 10 .unknown) = .pending := by decide
example : check_b6f896f333dd_32 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第二十条　犬只登记应当载明下列内容：
（一）养犬人的姓名或者名称、住（地）址、身份证明、联系方式；
（二）犬只品种和性别，出生或者购买、领养时间，主要体貌特征和照片；
（三）犬只免疫、驱虫情况；
（四）犬只登记号码，养犬登记证、犬只身份标识牌发放时间以及换发、补发等情况；
（五）养犬登记、变更、注销等情况；
（六）其他需要载明的内容。
分项义务 · 「犬只登记应当载明下列内容：」
-/
def check_9595ac088bfd_20 := review .obligation 6
theorem rule_9595ac088bfd_20 (xs : List Item) :
    check_9595ac088bfd_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9595ac088bfd_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9595ac088bfd_20 (List.replicate 6 .yes) = .clear := by decide
example : check_9595ac088bfd_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_9595ac088bfd_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第三十五条　捕捉流浪犬，公安机关可以委托专业捕犬队。
专业捕犬队应当遵守下列规定：
（一）到公安机关登记备案；
（二）捕捉行为符合公安机关规定要求；
（三）送至指定的场所收容；
（四）严禁遗弃；
（五）禁止将捕捉的流浪犬用于经营等其他用途；
（六）其他法定要求。
分项义务 · 「专业捕犬队应当遵守下列规定：」
-/
def check_9595ac088bfd_35 := review .obligation 6
theorem rule_9595ac088bfd_35 (xs : List Item) :
    check_9595ac088bfd_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9595ac088bfd_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9595ac088bfd_35 (List.replicate 6 .yes) = .clear := by decide
example : check_9595ac088bfd_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_9595ac088bfd_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第十三条　市、县（区）人民政府可以从本级非物质文化遗产代表性项目名录中向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
推荐时应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状和价值；
（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；
（四）有助于说明项目的视听资料等材料。
分项义务 · 「推荐时应当提交下列材料：」
-/
def check_42c965811658_13 := review .obligation 4
theorem rule_42c965811658_13 (xs : List Item) :
    check_42c965811658_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_42c965811658_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_42c965811658_13 (List.replicate 4 .yes) = .clear := by decide
example : check_42c965811658_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_42c965811658_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第二十三条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传；
（五）其他与非物质文化遗产保护、保存相关的义务。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_42c965811658_23 := review .obligation 5
theorem rule_42c965811658_23 (xs : List Item) :
    check_42c965811658_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_42c965811658_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_42c965811658_23 (List.replicate 5 .yes) = .clear := by decide
example : check_42c965811658_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_42c965811658_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第二十五条　非物质文化遗产代表性项目保护单位应当履行下列义务：
（一）收集该项目的实物、资料，并登记、整理、建档；
（二）为该项目的传承及相关活动提供必要条件；
（三）保护与该项目相关的场所；
（四）推荐代表性传承人；
（五）开展该项目的宣传展示活动；
（六）向负责该项目具体保护工作的所在市、县（区）文化主管部门报告项目保护实施情况，并接受其监督检查；
（七）其他与非物质文化遗产保护、保存相关的义务。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列义务：」
-/
def check_42c965811658_25 := review .obligation 7
theorem rule_42c965811658_25 (xs : List Item) :
    check_42c965811658_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_42c965811658_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_42c965811658_25 (List.replicate 7 .yes) = .clear := by decide
example : check_42c965811658_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_42c965811658_25 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
