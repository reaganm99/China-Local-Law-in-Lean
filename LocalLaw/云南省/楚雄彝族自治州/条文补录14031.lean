import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二十条（节选）　对投诉、举报的问题，相关部门应当及时调查处理。
限定方式与履行义务
-/
def check_d0d36481cb91_20 : Rule :=
  ⟨"对投诉、举报的问题", "相关部门", "及时", "调查处理", .duty⟩
theorem rule_d0d36481cb91_20 (e : Evidence) :
    review check_d0d36481cb91_20 e = outcome check_d0d36481cb91_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d36481cb91_20.context = .yes ∧ e.party check_d0d36481cb91_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d36481cb91_20.action = .yes ∧ qualification check_d0d36481cb91_20 e = .yes :=
  review_iff check_d0d36481cb91_20 e
example : tests check_d0d36481cb91_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三条（节选）　在元谋土林保护范围内活动或者从事保护管理、开发利用的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_bbf0491bf909_3 : Rule :=
  ⟨"在元谋土林保护范围内活动或者从事保护管理、开发利用的单位和个人", "在元谋土林保护范围内活动或者从事保护管理、开发利用的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_bbf0491bf909_3 (e : Evidence) :
    review check_bbf0491bf909_3 e = outcome check_bbf0491bf909_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_3.context = .yes ∧ e.party check_bbf0491bf909_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_3.action = .yes ∧ qualification check_bbf0491bf909_3 e = .yes :=
  review_iff check_bbf0491bf909_3 e
example : tests check_bbf0491bf909_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第四条（节选）　元谋土林的保护和管理应当坚持科学规划、统一管理、保护优先、合理利用的原则。
适用语境与履行义务
-/
def check_bbf0491bf909_4 : Rule :=
  ⟨"元谋土林的保护和管理", "元谋土林的保护和管理", "", "坚持科学规划、统一管理、保护优先、合理利用的原则", .duty⟩
theorem rule_bbf0491bf909_4 (e : Evidence) :
    review check_bbf0491bf909_4 e = outcome check_bbf0491bf909_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_4.context = .yes ∧ e.party check_bbf0491bf909_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_4.action = .yes ∧ qualification check_bbf0491bf909_4 e = .yes :=
  review_iff check_bbf0491bf909_4 e
example : tests check_bbf0491bf909_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第七条（节选）　元谋县人民政府应当制定元谋土林保护总体规划和开发利用规划，加大基础设施投入，完善公共设施建设，扶持、引导保护范围内的居民发展经济，增加收入。
适用语境与履行义务
-/
def check_bbf0491bf909_7 : Rule :=
  ⟨"元谋县人民政府", "元谋县人民政府", "", "制定元谋土林保护总体规划和开发利用规划，加大基础设施投入，完善公共设施建设，扶持、引导保护范围内的居民发展经济，增加收入", .duty⟩
theorem rule_bbf0491bf909_7 (e : Evidence) :
    review check_bbf0491bf909_7 e = outcome check_bbf0491bf909_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_7.context = .yes ∧ e.party check_bbf0491bf909_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_7.action = .yes ∧ qualification check_bbf0491bf909_7 e = .yes :=
  review_iff check_bbf0491bf909_7 e
example : tests check_bbf0491bf909_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十二条（节选）　宣传月期间，元谋县人民政府应当开展形式多样的宣传活动。
适用语境与履行义务
-/
def check_bbf0491bf909_12 : Rule :=
  ⟨"宣传月期间", "元谋县人民政府", "", "开展形式多样的宣传活动", .duty⟩
theorem rule_bbf0491bf909_12 (e : Evidence) :
    review check_bbf0491bf909_12 e = outcome check_bbf0491bf909_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_12.context = .yes ∧ e.party check_bbf0491bf909_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_12.action = .yes ∧ qualification check_bbf0491bf909_12 e = .yes :=
  review_iff check_bbf0491bf909_12 e
example : tests check_bbf0491bf909_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十三条（节选）　元谋土林保护总体规划编制应当与国民经济和社会发展规划相结合，并与土地利用、林业保护利用和发展、生态环境保护、旅游发展等规划相衔接。
适用语境与履行义务
-/
def check_bbf0491bf909_13 : Rule :=
  ⟨"元谋土林保护总体规划编制", "元谋土林保护总体规划编制", "", "与国民经济和社会发展规划相结合，并与土地利用、林业保护利用和发展、生态环境保护、旅游发展等规划相衔接", .duty⟩
theorem rule_bbf0491bf909_13 (e : Evidence) :
    review check_bbf0491bf909_13 e = outcome check_bbf0491bf909_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_13.context = .yes ∧ e.party check_bbf0491bf909_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_13.action = .yes ∧ qualification check_bbf0491bf909_13 e = .yes :=
  review_iff check_bbf0491bf909_13 e
example : tests check_bbf0491bf909_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十四条（节选）　元谋县人民政府在编制元谋土林保护总体规划时，应当为保护区周边群众从事民俗展示、民族文体娱乐、商业服务等活动预留必要场所。
适用语境与履行义务
-/
def check_bbf0491bf909_14 : Rule :=
  ⟨"元谋县人民政府在编制元谋土林保护总体规划时", "元谋县人民政府在编制元谋土林保护总体规划时", "", "为保护区周边群众从事民俗展示、民族文体娱乐、商业服务等活动预留必要场所", .duty⟩
theorem rule_bbf0491bf909_14 (e : Evidence) :
    review check_bbf0491bf909_14 e = outcome check_bbf0491bf909_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_14.context = .yes ∧ e.party check_bbf0491bf909_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_14.action = .yes ∧ qualification check_bbf0491bf909_14 e = .yes :=
  review_iff check_bbf0491bf909_14 e
example : tests check_bbf0491bf909_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十七条（节选）　二级保护区可以按照经批准的规划铺设电缆、建设必要的人行步道、旅游栈道、休憩设施、标识标牌、旅游公厕、简易服务点等设施。
适用语境与选择办理
-/
def check_bbf0491bf909_17 : Rule :=
  ⟨"二级保护区", "二级保护区", "", "按照经批准的规划铺设电缆、建设必要的人行步道、旅游栈道、休憩设施、标识标牌、旅游公厕、简易服务点等设施", .choice⟩
theorem rule_bbf0491bf909_17 (e : Evidence) :
    review check_bbf0491bf909_17 e = outcome check_bbf0491bf909_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_17.context = .yes ∧ e.party check_bbf0491bf909_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_17.action = .yes ∧ qualification check_bbf0491bf909_17 e = .yes :=
  review_iff check_bbf0491bf909_17 e
example : tests check_bbf0491bf909_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十三条（节选）　土林管理机构在制止和查处违法行为时，可以依法查封现场，扣押施工设备、工具、建筑材料。
适用语境与选择办理
-/
def check_bbf0491bf909_23 : Rule :=
  ⟨"土林管理机构在制止和查处违法行为时", "土林管理机构在制止和查处违法行为时", "", "依法查封现场，扣押施工设备、工具、建筑材料", .choice⟩
theorem rule_bbf0491bf909_23 (e : Evidence) :
    review check_bbf0491bf909_23 e = outcome check_bbf0491bf909_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_23.context = .yes ∧ e.party check_bbf0491bf909_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_23.action = .yes ∧ qualification check_bbf0491bf909_23 e = .yes :=
  review_iff check_bbf0491bf909_23 e
example : tests check_bbf0491bf909_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第五条（节选）　民族乡、民族聚居区的城乡特色风貌应当体现聚居民族特色。
适用语境与履行义务
-/
def check_0425870c453e_5 : Rule :=
  ⟨"民族乡、民族聚居区的城乡特色风貌", "民族乡、民族聚居区的城乡特色风貌", "", "体现聚居民族特色", .duty⟩
theorem rule_0425870c453e_5 (e : Evidence) :
    review check_0425870c453e_5 e = outcome check_0425870c453e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0425870c453e_5.context = .yes ∧ e.party check_0425870c453e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0425870c453e_5.action = .yes ∧ qualification check_0425870c453e_5 e = .yes :=
  review_iff check_0425870c453e_5 e
example : tests check_0425870c453e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二条（节选）　州城乡规划区范围内的规划、建设、管理活动应当遵守本条例。
适用语境与履行义务
-/
def check_64ed5c446ae3_2 : Rule :=
  ⟨"州城乡规划区范围内的规划、建设、管理活动", "州城乡规划区范围内的规划、建设、管理活动", "", "遵守本条例", .duty⟩
theorem rule_64ed5c446ae3_2 (e : Evidence) :
    review check_64ed5c446ae3_2 e = outcome check_64ed5c446ae3_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_2.context = .yes ∧ e.party check_64ed5c446ae3_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_2.action = .yes ∧ qualification check_64ed5c446ae3_2 e = .yes :=
  review_iff check_64ed5c446ae3_2 e
example : tests check_64ed5c446ae3_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三条（节选）　城乡规划、建设、管理应当坚持以人为本、城乡统筹、产城融合、规划引领、建管并重、公众参与、社会监督的原则。
适用语境与履行义务
-/
def check_64ed5c446ae3_3 : Rule :=
  ⟨"城乡规划、建设、管理", "城乡规划、建设、管理", "", "坚持以人为本、城乡统筹、产城融合、规划引领、建管并重、公众参与、社会监督的原则", .duty⟩
theorem rule_64ed5c446ae3_3 (e : Evidence) :
    review check_64ed5c446ae3_3 e = outcome check_64ed5c446ae3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_3.context = .yes ∧ e.party check_64ed5c446ae3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_3.action = .yes ∧ qualification check_64ed5c446ae3_3 e = .yes :=
  review_iff check_64ed5c446ae3_3 e
example : tests check_64ed5c446ae3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第八条（节选）　州、县（市）人民政府应当统筹城乡空间、规模、产业结构和生产、生活、生态布局，加强地上、地下空间开发管制，划定禁建区、限建区、适建区和建设用地红线、水体蓝线、绿地绿线、市政公用设施黄线、历史文化保护紫线。
适用语境与履行义务
-/
def check_64ed5c446ae3_8 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "统筹城乡空间、规模、产业结构和生产、生活、生态布局，加强地上、地下空间开发管制，划定禁建区、限建区、适建区和建设用地红线、水体蓝线、绿地绿线、市政公用设施黄线、历史文化保护紫线", .duty⟩
theorem rule_64ed5c446ae3_8 (e : Evidence) :
    review check_64ed5c446ae3_8 e = outcome check_64ed5c446ae3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_8.context = .yes ∧ e.party check_64ed5c446ae3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_8.action = .yes ∧ qualification check_64ed5c446ae3_8 e = .yes :=
  review_iff check_64ed5c446ae3_8 e
example : tests check_64ed5c446ae3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第九条（节选）　州域城镇体系规划、县（市）域总体规划、乡（镇）总体规划和村规划的编制应当依据国民经济和社会发展规划，并与土地利用、生态环境保护、林业保护利用和发展等规划相衔接。
适用语境与履行义务
-/
def check_64ed5c446ae3_9 : Rule :=
  ⟨"州域城镇体系规划、县（市）域总体规划、乡（镇）总体规划和村规划的编制", "州域城镇体系规划、县（市）域总体规划、乡（镇）总体规划和村规划的编制", "", "依据国民经济和社会发展规划，并与土地利用、生态环境保护、林业保护利用和发展等规划相衔接", .duty⟩
theorem rule_64ed5c446ae3_9 (e : Evidence) :
    review check_64ed5c446ae3_9 e = outcome check_64ed5c446ae3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_9.context = .yes ∧ e.party check_64ed5c446ae3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_9.action = .yes ∧ qualification check_64ed5c446ae3_9 e = .yes :=
  review_iff check_64ed5c446ae3_9 e
example : tests check_64ed5c446ae3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十一条（节选）　村庄规划应当合理布局、集约用地，突出美丽宜居、产村融合、民族文化和民族特色。
适用语境与履行义务
-/
def check_64ed5c446ae3_11 : Rule :=
  ⟨"村庄规划", "村庄规划", "", "合理布局、集约用地，突出美丽宜居、产村融合、民族文化和民族特色", .duty⟩
theorem rule_64ed5c446ae3_11 (e : Evidence) :
    review check_64ed5c446ae3_11 e = outcome check_64ed5c446ae3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_11.context = .yes ∧ e.party check_64ed5c446ae3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_11.action = .yes ∧ qualification check_64ed5c446ae3_11 e = .yes :=
  review_iff check_64ed5c446ae3_11 e
example : tests check_64ed5c446ae3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十三条（节选）　编制城镇总体规划、控制性详细规划以及道路交通、园林绿化、给排水等专项规划时，应当按照海绵城市建设技术规范，削减雨水径流，提高城镇内涝防治能力。
适用语境与履行义务
-/
def check_64ed5c446ae3_13 : Rule :=
  ⟨"编制城镇总体规划、控制性详细规划以及道路交通、园林绿化、给排水等专项规划时", "编制城镇总体规划、控制性详细规划以及道路交通、园林绿化、给排水等专项规划时", "", "按照海绵城市建设技术规范，削减雨水径流，提高城镇内涝防治能力", .duty⟩
theorem rule_64ed5c446ae3_13 (e : Evidence) :
    review check_64ed5c446ae3_13 e = outcome check_64ed5c446ae3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_13.context = .yes ∧ e.party check_64ed5c446ae3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_13.action = .yes ∧ qualification check_64ed5c446ae3_13 e = .yes :=
  review_iff check_64ed5c446ae3_13 e
example : tests check_64ed5c446ae3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十一条（节选）　新建、扩建、改建的城镇道路交付使用后5年内、大修的城镇道路竣工后3年内不得挖掘。
适用语境与禁止行为
-/
def check_64ed5c446ae3_21 : Rule :=
  ⟨"新建、扩建、改建的城镇道路交付使用后5年内、大修的城镇道路竣工后3年内", "新建、扩建、改建的城镇道路交付使用后5年内、大修的城镇道路竣工后3年内", "", "挖掘", .ban⟩
theorem rule_64ed5c446ae3_21 (e : Evidence) :
    review check_64ed5c446ae3_21 e = outcome check_64ed5c446ae3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_21.context = .yes ∧ e.party check_64ed5c446ae3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_21.action = .yes ∧ qualification check_64ed5c446ae3_21 e = .yes :=
  review_iff check_64ed5c446ae3_21 e
example : tests check_64ed5c446ae3_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十五条（节选）　城镇建筑垃圾的处置和运输应当向县（市）城市管理综合执法机构办理核准手续，并按指定路线清运到指定地点。
适用语境与履行义务
-/
def check_64ed5c446ae3_35 : Rule :=
  ⟨"城镇建筑垃圾的处置和运输", "城镇建筑垃圾的处置和运输", "", "向县（市）城市管理综合执法机构办理核准手续，并按指定路线清运到指定地点", .duty⟩
theorem rule_64ed5c446ae3_35 (e : Evidence) :
    review check_64ed5c446ae3_35 e = outcome check_64ed5c446ae3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_35.context = .yes ∧ e.party check_64ed5c446ae3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_35.action = .yes ∧ qualification check_64ed5c446ae3_35 e = .yes :=
  review_iff check_64ed5c446ae3_35 e
example : tests check_64ed5c446ae3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第四条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律和他律相结合、奖励与惩戒相结合的原则。
适用语境与履行义务
-/
def check_5982e5ac7c04_4 : Rule :=
  ⟨"文明行为促进工作", "文明行为促进工作", "", "坚持法治与德治相结合、倡导与治理相结合、自律和他律相结合、奖励与惩戒相结合的原则", .duty⟩
theorem rule_5982e5ac7c04_4 (e : Evidence) :
    review check_5982e5ac7c04_4 e = outcome check_5982e5ac7c04_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5982e5ac7c04_4.context = .yes ∧ e.party check_5982e5ac7c04_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5982e5ac7c04_4.action = .yes ∧ qualification check_5982e5ac7c04_4 e = .yes :=
  review_iff check_5982e5ac7c04_4 e
example : tests check_5982e5ac7c04_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十条（节选）　公民应当自觉践行社会主义核心价值观，维护社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗及其他文明行为规范。
适用语境与履行义务
-/
def check_5982e5ac7c04_10 : Rule :=
  ⟨"公民", "公民", "", "自觉践行社会主义核心价值观，维护社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗及其他文明行为规范", .duty⟩
theorem rule_5982e5ac7c04_10 (e : Evidence) :
    review check_5982e5ac7c04_10 e = outcome check_5982e5ac7c04_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5982e5ac7c04_10.context = .yes ∧ e.party check_5982e5ac7c04_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5982e5ac7c04_10.action = .yes ∧ qualification check_5982e5ac7c04_10 e = .yes :=
  review_iff check_5982e5ac7c04_10 e
example : tests check_5982e5ac7c04_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
