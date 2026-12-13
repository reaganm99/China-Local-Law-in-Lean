import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第八条（节选）　村（居）民应当积极参加乡村清洁公益性活动。
适用语境与履行义务
-/
def check_15fd050bfd24_8 : Rule :=
  ⟨"村（居）民", "村（居）民", "", "积极参加乡村清洁公益性活动", .duty⟩
theorem rule_15fd050bfd24_8 (e : Evidence) :
    review check_15fd050bfd24_8 e = outcome check_15fd050bfd24_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_15fd050bfd24_8.context = .yes ∧ e.party check_15fd050bfd24_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15fd050bfd24_8.action = .yes ∧ qualification check_15fd050bfd24_8 e = .yes :=
  review_iff check_15fd050bfd24_8 e
example : tests check_15fd050bfd24_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第九条（节选）　自治州各级人民政府应当建立政府扶持、村集体经济组织投入、村（居）民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制。
适用语境与履行义务
-/
def check_15fd050bfd24_9 : Rule :=
  ⟨"自治州各级人民政府", "自治州各级人民政府", "", "建立政府扶持、村集体经济组织投入、村（居）民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制", .duty⟩
theorem rule_15fd050bfd24_9 (e : Evidence) :
    review check_15fd050bfd24_9 e = outcome check_15fd050bfd24_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_15fd050bfd24_9.context = .yes ∧ e.party check_15fd050bfd24_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15fd050bfd24_9.action = .yes ∧ qualification check_15fd050bfd24_9 e = .yes :=
  review_iff check_15fd050bfd24_9 e
example : tests check_15fd050bfd24_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十二条（节选）　县（市）人民政府应当建立农业废弃物回收制度，鼓励和支持有关单位和个人按照相关处置规定分类集中处理农业废弃物。
适用语境与履行义务
-/
def check_15fd050bfd24_22 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "建立农业废弃物回收制度，鼓励和支持有关单位和个人按照相关处置规定分类集中处理农业废弃物", .duty⟩
theorem rule_15fd050bfd24_22 (e : Evidence) :
    review check_15fd050bfd24_22 e = outcome check_15fd050bfd24_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_15fd050bfd24_22.context = .yes ∧ e.party check_15fd050bfd24_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15fd050bfd24_22.action = .yes ∧ qualification check_15fd050bfd24_22 e = .yes :=
  review_iff check_15fd050bfd24_22 e
example : tests check_15fd050bfd24_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第七条（节选）　自治州各级人民政府应当组织开展全民义务植树活动。
适用语境与履行义务
-/
def check_86d9aa2f4eb2_7 : Rule :=
  ⟨"自治州各级人民政府", "自治州各级人民政府", "", "组织开展全民义务植树活动", .duty⟩
theorem rule_86d9aa2f4eb2_7 (e : Evidence) :
    review check_86d9aa2f4eb2_7 e = outcome check_86d9aa2f4eb2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_86d9aa2f4eb2_7.context = .yes ∧ e.party check_86d9aa2f4eb2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86d9aa2f4eb2_7.action = .yes ∧ qualification check_86d9aa2f4eb2_7 e = .yes :=
  review_iff check_86d9aa2f4eb2_7 e
example : tests check_86d9aa2f4eb2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十三条（节选）　开展乡村绿化应当优先采用乡土植物良种壮苗，提倡乔、灌、藤、花、草多样化植物混交种植绿化模式。
适用语境与履行义务
-/
def check_86d9aa2f4eb2_13 : Rule :=
  ⟨"开展乡村绿化", "开展乡村绿化", "", "优先采用乡土植物良种壮苗，提倡乔、灌、藤、花、草多样化植物混交种植绿化模式", .duty⟩
theorem rule_86d9aa2f4eb2_13 (e : Evidence) :
    review check_86d9aa2f4eb2_13 e = outcome check_86d9aa2f4eb2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_86d9aa2f4eb2_13.context = .yes ∧ e.party check_86d9aa2f4eb2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86d9aa2f4eb2_13.action = .yes ∧ qualification check_86d9aa2f4eb2_13 e = .yes :=
  review_iff check_86d9aa2f4eb2_13 e
example : tests check_86d9aa2f4eb2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第五条（节选）　综合行政执法、农业农村等部门应当将履行职责过程中形成的与养犬管理相关的信息及时录入信息系统，实现信息共享。
适用语境与履行义务
-/
def check_a0f84fdbd3e2_5 : Rule :=
  ⟨"综合行政执法、农业农村等部门", "综合行政执法、农业农村等部门", "", "将履行职责过程中形成的与养犬管理相关的信息及时录入信息系统，实现信息共享", .duty⟩
theorem rule_a0f84fdbd3e2_5 (e : Evidence) :
    review check_a0f84fdbd3e2_5 e = outcome check_a0f84fdbd3e2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f84fdbd3e2_5.context = .yes ∧ e.party check_a0f84fdbd3e2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f84fdbd3e2_5.action = .yes ∧ qualification check_a0f84fdbd3e2_5 e = .yes :=
  review_iff check_a0f84fdbd3e2_5 e
example : tests check_a0f84fdbd3e2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第三条（节选）　网格化服务管理应当坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。
适用语境与履行义务
-/
def check_689f1197be44_3 : Rule :=
  ⟨"网格化服务管理", "网格化服务管理", "", "坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则", .duty⟩
theorem rule_689f1197be44_3 (e : Evidence) :
    review check_689f1197be44_3 e = outcome check_689f1197be44_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_689f1197be44_3.context = .yes ∧ e.party check_689f1197be44_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689f1197be44_3.action = .yes ∧ qualification check_689f1197be44_3 e = .yes :=
  review_iff check_689f1197be44_3 e
example : tests check_689f1197be44_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十四条（节选）　县（市）、乡镇（街道）可以按照规定统一招聘专职网格员。
适用语境与选择办理
-/
def check_689f1197be44_14 : Rule :=
  ⟨"县（市）、乡镇（街道）", "县（市）、乡镇（街道）", "", "按照规定统一招聘专职网格员", .choice⟩
theorem rule_689f1197be44_14 (e : Evidence) :
    review check_689f1197be44_14 e = outcome check_689f1197be44_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_689f1197be44_14.context = .yes ∧ e.party check_689f1197be44_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689f1197be44_14.action = .yes ∧ qualification check_689f1197be44_14 e = .yes :=
  review_iff check_689f1197be44_14 e
example : tests check_689f1197be44_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十八条（节选）　自治州、县（市）网格化工作机构应当会同有关部门和单位编制网格服务管理事项清单，报经批准后向社会公布。
适用语境与履行义务
-/
def check_689f1197be44_18 : Rule :=
  ⟨"自治州、县（市）网格化工作机构", "自治州、县（市）网格化工作机构", "", "会同有关部门和单位编制网格服务管理事项清单，报经批准后向社会公布", .duty⟩
theorem rule_689f1197be44_18 (e : Evidence) :
    review check_689f1197be44_18 e = outcome check_689f1197be44_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_689f1197be44_18.context = .yes ∧ e.party check_689f1197be44_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689f1197be44_18.action = .yes ∧ qualification check_689f1197be44_18 e = .yes :=
  review_iff check_689f1197be44_18 e
example : tests check_689f1197be44_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十一条（节选）　网格化工作机构在工作中发现或者接到下级网格化工作机构、网格员上报的网格服务管理事项时，应当根据事项的内容和职责分工，及时解决或分派至网格化联动部门处理。
适用语境与履行义务
-/
def check_689f1197be44_21 : Rule :=
  ⟨"网格化工作机构在工作中发现或者接到下级网格化工作机构、网格员上报的网格服务管理事项时", "网格化工作机构在工作中发现或者接到下级网格化工作机构、网格员上报的网格服务管理事项时", "", "根据事项的内容和职责分工，及时解决或分派至网格化联动部门处理", .duty⟩
theorem rule_689f1197be44_21 (e : Evidence) :
    review check_689f1197be44_21 e = outcome check_689f1197be44_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_689f1197be44_21.context = .yes ∧ e.party check_689f1197be44_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689f1197be44_21.action = .yes ∧ qualification check_689f1197be44_21 e = .yes :=
  review_iff check_689f1197be44_21 e
example : tests check_689f1197be44_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第六条（节选）　企业事业单位、社会组织和个人应当积极参与文明行为促进工作。
适用语境与履行义务
-/
def check_26adc26992a1_6 : Rule :=
  ⟨"企业事业单位、社会组织和个人", "企业事业单位、社会组织和个人", "", "积极参与文明行为促进工作", .duty⟩
theorem rule_26adc26992a1_6 (e : Evidence) :
    review check_26adc26992a1_6 e = outcome check_26adc26992a1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_6.context = .yes ∧ e.party check_26adc26992a1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_6.action = .yes ∧ qualification check_26adc26992a1_6 e = .yes :=
  review_iff check_26adc26992a1_6 e
example : tests check_26adc26992a1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第八条（节选）　公民应当增强国家观念，铸牢中华民族共同体意识，传承和弘扬爱国主义精神，贯彻总体国家安全观，维护国家统一和民族团结，维护国家荣誉和利益，维护国旗、国歌、国徽尊严。
适用语境与履行义务
-/
def check_26adc26992a1_8 : Rule :=
  ⟨"公民", "公民", "", "增强国家观念，铸牢中华民族共同体意识，传承和弘扬爱国主义精神，贯彻总体国家安全观，维护国家统一和民族团结，维护国家荣誉和利益，维护国旗、国歌、国徽尊严", .duty⟩
theorem rule_26adc26992a1_8 (e : Evidence) :
    review check_26adc26992a1_8 e = outcome check_26adc26992a1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_8.context = .yes ∧ e.party check_26adc26992a1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_8.action = .yes ∧ qualification check_26adc26992a1_8 e = .yes :=
  review_iff check_26adc26992a1_8 e
example : tests check_26adc26992a1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十一条（节选）　志愿者和志愿服务组织开展志愿服务活动时，有关单位应当提供必要的便利。
适用语境与履行义务
-/
def check_26adc26992a1_11 : Rule :=
  ⟨"志愿者和志愿服务组织开展志愿服务活动时", "有关单位", "", "提供必要的便利", .duty⟩
theorem rule_26adc26992a1_11 (e : Evidence) :
    review check_26adc26992a1_11 e = outcome check_26adc26992a1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_11.context = .yes ∧ e.party check_26adc26992a1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_11.action = .yes ∧ qualification check_26adc26992a1_11 e = .yes :=
  review_iff check_26adc26992a1_11 e
example : tests check_26adc26992a1_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十六条（节选）　自治州各级人民政府应当对道德模范、见义勇为人员等文明行为先进人物给予礼遇和困难帮扶。
适用语境与履行义务
-/
def check_26adc26992a1_16 : Rule :=
  ⟨"自治州各级人民政府", "自治州各级人民政府", "", "对道德模范、见义勇为人员等文明行为先进人物给予礼遇和困难帮扶", .duty⟩
theorem rule_26adc26992a1_16 (e : Evidence) :
    review check_26adc26992a1_16 e = outcome check_26adc26992a1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_16.context = .yes ∧ e.party check_26adc26992a1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_16.action = .yes ∧ qualification check_26adc26992a1_16 e = .yes :=
  review_iff check_26adc26992a1_16 e
example : tests check_26adc26992a1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十九条（节选）　承担文明行为促进工作职责的有关单位，可以通过购买服务等方式向社会招募志愿者和文明劝导员，协助做好文明行为宣传、引导和不文明行为制止、纠正等工作。
适用语境与选择办理
-/
def check_26adc26992a1_19 : Rule :=
  ⟨"承担文明行为促进工作职责的有关单位", "承担文明行为促进工作职责的有关单位", "", "通过购买服务等方式向社会招募志愿者和文明劝导员，协助做好文明行为宣传、引导和不文明行为制止、纠正等工作", .choice⟩
theorem rule_26adc26992a1_19 (e : Evidence) :
    review check_26adc26992a1_19 e = outcome check_26adc26992a1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_19.context = .yes ∧ e.party check_26adc26992a1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_19.action = .yes ∧ qualification check_26adc26992a1_19 e = .yes :=
  review_iff check_26adc26992a1_19 e
example : tests check_26adc26992a1_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十条（节选）　报刊、广播、电视、网络等公共媒体和各类宣传栏应当将文明行为促进工作纳入公益宣传内容，定期刊播文明行为公益广告，传播文明行为先进事迹，对不文明行为依法实施舆论监督。
适用语境与履行义务
-/
def check_26adc26992a1_20 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体和各类宣传栏", "报刊、广播、电视、网络等公共媒体和各类宣传栏", "", "将文明行为促进工作纳入公益宣传内容，定期刊播文明行为公益广告，传播文明行为先进事迹，对不文明行为依法实施舆论监督", .duty⟩
theorem rule_26adc26992a1_20 (e : Evidence) :
    review check_26adc26992a1_20 e = outcome check_26adc26992a1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_20.context = .yes ∧ e.party check_26adc26992a1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_20.action = .yes ∧ qualification check_26adc26992a1_20 e = .yes :=
  review_iff check_26adc26992a1_20 e
example : tests check_26adc26992a1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十二条（节选）　各级精神文明建设工作机构应当根据各自职能职责，结合文明行为促进工作实际，制定不文明行为重点治理清单并向社会公布。
适用语境与履行义务
-/
def check_26adc26992a1_22 : Rule :=
  ⟨"各级精神文明建设工作机构", "各级精神文明建设工作机构", "", "根据各自职能职责，结合文明行为促进工作实际，制定不文明行为重点治理清单并向社会公布", .duty⟩
theorem rule_26adc26992a1_22 (e : Evidence) :
    review check_26adc26992a1_22 e = outcome check_26adc26992a1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_26adc26992a1_22.context = .yes ∧ e.party check_26adc26992a1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26adc26992a1_22.action = .yes ∧ qualification check_26adc26992a1_22 e = .yes :=
  review_iff check_26adc26992a1_22 e
example : tests check_26adc26992a1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第四条（节选）　自治州、县（市）人民政府应当加强本行政区域内法治乡村建设工作，将其纳入法治建设总体规划，所需经费列入同级财政预算，研究解决法治乡村建设中的重大问题，统筹推进相关工作。
适用语境与履行义务
-/
def check_cbceb2a9c5d9_4 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强本行政区域内法治乡村建设工作，将其纳入法治建设总体规划，所需经费列入同级财政预算，研究解决法治乡村建设中的重大问题，统筹推进相关工作", .duty⟩
theorem rule_cbceb2a9c5d9_4 (e : Evidence) :
    review check_cbceb2a9c5d9_4 e = outcome check_cbceb2a9c5d9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbceb2a9c5d9_4.context = .yes ∧ e.party check_cbceb2a9c5d9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbceb2a9c5d9_4.action = .yes ∧ qualification check_cbceb2a9c5d9_4 e = .yes :=
  review_iff check_cbceb2a9c5d9_4 e
example : tests check_cbceb2a9c5d9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十条（节选）　制定或者修订村规民约应当经村民会议决定。
适用语境与履行义务
-/
def check_cbceb2a9c5d9_10 : Rule :=
  ⟨"制定或者修订村规民约", "制定或者修订村规民约", "", "经村民会议决定", .duty⟩
theorem rule_cbceb2a9c5d9_10 (e : Evidence) :
    review check_cbceb2a9c5d9_10 e = outcome check_cbceb2a9c5d9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbceb2a9c5d9_10.context = .yes ∧ e.party check_cbceb2a9c5d9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbceb2a9c5d9_10.action = .yes ∧ qualification check_cbceb2a9c5d9_10 e = .yes :=
  review_iff check_cbceb2a9c5d9_10 e
example : tests check_cbceb2a9c5d9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十条（节选）　自治州各级人民政府及有关部门应当落实国家机关“谁执法谁普法”、“谁管理谁普法”、“谁服务谁普法”的普法责任制，结合工作职能和特点，通过以案释法、案例剖析、主题宣讲等方式，宣传与乡村生产生活密切相关的法律、法规。
适用语境与履行义务
-/
def check_cbceb2a9c5d9_20 : Rule :=
  ⟨"自治州各级人民政府及有关部门", "自治州各级人民政府及有关部门", "", "落实国家机关“谁执法谁普法”、“谁管理谁普法”、“谁服务谁普法”的普法责任制，结合工作职能和特点，通过以案释法、案例剖析、主题宣讲等方式，宣传与乡村生产生活密切相关的法律、法规", .duty⟩
theorem rule_cbceb2a9c5d9_20 (e : Evidence) :
    review check_cbceb2a9c5d9_20 e = outcome check_cbceb2a9c5d9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbceb2a9c5d9_20.context = .yes ∧ e.party check_cbceb2a9c5d9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbceb2a9c5d9_20.action = .yes ∧ qualification check_cbceb2a9c5d9_20 e = .yes :=
  review_iff check_cbceb2a9c5d9_20 e
example : tests check_cbceb2a9c5d9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十八条（节选）　自治州各级人民政府应当建立健全社会矛盾纠纷多元化解工作保障机制，采取“以案定补”、“以奖定补”等方式，坚持“谁调解，补助谁”的原则，为参与调解人员解决必需的交通、通讯、误餐等费用。
适用语境与履行义务
-/
def check_cbceb2a9c5d9_28 : Rule :=
  ⟨"自治州各级人民政府", "自治州各级人民政府", "", "建立健全社会矛盾纠纷多元化解工作保障机制，采取“以案定补”、“以奖定补”等方式，坚持“谁调解，补助谁”的原则，为参与调解人员解决必需的交通、通讯、误餐等费用", .duty⟩
theorem rule_cbceb2a9c5d9_28 (e : Evidence) :
    review check_cbceb2a9c5d9_28 e = outcome check_cbceb2a9c5d9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbceb2a9c5d9_28.context = .yes ∧ e.party check_cbceb2a9c5d9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbceb2a9c5d9_28.action = .yes ∧ qualification check_cbceb2a9c5d9_28 e = .yes :=
  review_iff check_cbceb2a9c5d9_28 e
example : tests check_cbceb2a9c5d9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三十二条（节选）　人民法院应当积极参与诉源治理，发挥人民法庭的作用，推进乡村诉讼服务站、法官联络点建设，对人民调解委员会调解民间纠纷进行业务指导。
适用语境与履行义务
-/
def check_cbceb2a9c5d9_32 : Rule :=
  ⟨"人民法院", "人民法院", "", "积极参与诉源治理，发挥人民法庭的作用，推进乡村诉讼服务站、法官联络点建设，对人民调解委员会调解民间纠纷进行业务指导", .duty⟩
theorem rule_cbceb2a9c5d9_32 (e : Evidence) :
    review check_cbceb2a9c5d9_32 e = outcome check_cbceb2a9c5d9_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbceb2a9c5d9_32.context = .yes ∧ e.party check_cbceb2a9c5d9_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbceb2a9c5d9_32.action = .yes ∧ qualification check_cbceb2a9c5d9_32 e = .yes :=
  review_iff check_cbceb2a9c5d9_32 e
example : tests check_cbceb2a9c5d9_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第二条（节选）　从事城中田园的规划、建设、管理、保护、生产、利用、监督检查以及其他活动，应当遵守本条例。
适用语境与履行义务
-/
def check_75ff19f9805e_2 : Rule :=
  ⟨"从事城中田园的规划、建设、管理、保护、生产、利用、监督检查以及其他活动", "从事城中田园的规划、建设、管理、保护、生产、利用、监督检查以及其他活动", "", "遵守本条例", .duty⟩
theorem rule_75ff19f9805e_2 (e : Evidence) :
    review check_75ff19f9805e_2 e = outcome check_75ff19f9805e_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_75ff19f9805e_2.context = .yes ∧ e.party check_75ff19f9805e_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75ff19f9805e_2.action = .yes ∧ qualification check_75ff19f9805e_2 e = .yes :=
  review_iff check_75ff19f9805e_2 e
example : tests check_75ff19f9805e_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第七条（节选）　自治州人民政府应当建立城中田园保护监督检查考核机制。
适用语境与履行义务
-/
def check_75ff19f9805e_7 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "建立城中田园保护监督检查考核机制", .duty⟩
theorem rule_75ff19f9805e_7 (e : Evidence) :
    review check_75ff19f9805e_7 e = outcome check_75ff19f9805e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_75ff19f9805e_7.context = .yes ∧ e.party check_75ff19f9805e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75ff19f9805e_7.action = .yes ∧ qualification check_75ff19f9805e_7 e = .yes :=
  review_iff check_75ff19f9805e_7 e
example : tests check_75ff19f9805e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第八条（节选）　自治州、芒市人民政府应当将城中田园保护纳入国民经济和社会发展规划，所需经费列入同级财政预算。
适用语境与履行义务
-/
def check_75ff19f9805e_8 : Rule :=
  ⟨"自治州、芒市人民政府", "自治州、芒市人民政府", "", "将城中田园保护纳入国民经济和社会发展规划，所需经费列入同级财政预算", .duty⟩
theorem rule_75ff19f9805e_8 (e : Evidence) :
    review check_75ff19f9805e_8 e = outcome check_75ff19f9805e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_75ff19f9805e_8.context = .yes ∧ e.party check_75ff19f9805e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75ff19f9805e_8.action = .yes ∧ qualification check_75ff19f9805e_8 e = .yes :=
  review_iff check_75ff19f9805e_8 e
example : tests check_75ff19f9805e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十五条（节选）　保护区内可以依据规划开展农耕文化、农业科普、田园风光、自然景观等体验活动。
适用语境与选择办理
-/
def check_75ff19f9805e_15 : Rule :=
  ⟨"保护区内", "保护区内", "", "依据规划开展农耕文化、农业科普、田园风光、自然景观等体验活动", .choice⟩
theorem rule_75ff19f9805e_15 (e : Evidence) :
    review check_75ff19f9805e_15 e = outcome check_75ff19f9805e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_75ff19f9805e_15.context = .yes ∧ e.party check_75ff19f9805e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75ff19f9805e_15.action = .yes ∧ qualification check_75ff19f9805e_15 e = .yes :=
  review_iff check_75ff19f9805e_15 e
example : tests check_75ff19f9805e_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十五条（节选）　自治州、县（市）人民政府及其相关行政主管部门应当统筹规划、整合资源，组织引导各类经营主体科学合理利用野生鸟类资源，开展生态观鸟旅游活动，发展观鸟特色经济。
适用语境与履行义务
-/
def check_5ae52315fb27_15 : Rule :=
  ⟨"自治州、县（市）人民政府及其相关行政主管部门", "自治州、县（市）人民政府及其相关行政主管部门", "", "统筹规划、整合资源，组织引导各类经营主体科学合理利用野生鸟类资源，开展生态观鸟旅游活动，发展观鸟特色经济", .duty⟩
theorem rule_5ae52315fb27_15 (e : Evidence) :
    review check_5ae52315fb27_15 e = outcome check_5ae52315fb27_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ae52315fb27_15.context = .yes ∧ e.party check_5ae52315fb27_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ae52315fb27_15.action = .yes ∧ qualification check_5ae52315fb27_15 e = .yes :=
  review_iff check_5ae52315fb27_15 e
example : tests check_5ae52315fb27_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第四条（节选）　涉及非物质文化遗产有关的管理、开发、利用、经营等活动，应当尊重非物质文化遗产的形式和内涵，注重其真实性、整体性和传承性，增强民族文化认同，体现中华民族共同体意识。
适用语境与履行义务
-/
def check_1e943acc02a0_4 : Rule :=
  ⟨"涉及非物质文化遗产有关的管理、开发、利用、经营等活动", "涉及非物质文化遗产有关的管理、开发、利用、经营等活动", "", "尊重非物质文化遗产的形式和内涵，注重其真实性、整体性和传承性，增强民族文化认同，体现中华民族共同体意识", .duty⟩
theorem rule_1e943acc02a0_4 (e : Evidence) :
    review check_1e943acc02a0_4 e = outcome check_1e943acc02a0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_4.context = .yes ∧ e.party check_1e943acc02a0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_4.action = .yes ∧ qualification check_1e943acc02a0_4 e = .yes :=
  review_iff check_1e943acc02a0_4 e
example : tests check_1e943acc02a0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第五条（节选）　自治州、县（市）人民政府应当将非物质文化遗产保护工作纳入国民经济和社会发展规划，所需经费列入同级财政预算。
适用语境与履行义务
-/
def check_1e943acc02a0_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将非物质文化遗产保护工作纳入国民经济和社会发展规划，所需经费列入同级财政预算", .duty⟩
theorem rule_1e943acc02a0_5 (e : Evidence) :
    review check_1e943acc02a0_5 e = outcome check_1e943acc02a0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_5.context = .yes ∧ e.party check_1e943acc02a0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_5.action = .yes ∧ qualification check_1e943acc02a0_5 e = .yes :=
  review_iff check_1e943acc02a0_5 e
example : tests check_1e943acc02a0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十一条（节选）　自治州、县（市）人民政府应当对没有传承人、客观存续条件已经消失或基本消失的非物质文化遗产代表性项目，通过开展调查、建立档案、记录保存等方式，实行记忆性保护。
适用语境与履行义务
-/
def check_1e943acc02a0_11 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对没有传承人、客观存续条件已经消失或基本消失的非物质文化遗产代表性项目，通过开展调查、建立档案、记录保存等方式，实行记忆性保护", .duty⟩
theorem rule_1e943acc02a0_11 (e : Evidence) :
    review check_1e943acc02a0_11 e = outcome check_1e943acc02a0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_11.context = .yes ∧ e.party check_1e943acc02a0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_11.action = .yes ∧ qualification check_1e943acc02a0_11 e = .yes :=
  review_iff check_1e943acc02a0_11 e
example : tests check_1e943acc02a0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十五条（节选）　自治州、县（市）人民政府应当对非物质文化遗产资源集中、历史文化积淀丰厚、存续状态良好，具有重要价值和鲜明特色的传统文化形态的乡（镇）、街道、村（居）民委员会或者其他特定区域，设立民族传统文化生态保护区，实行整体性保护。
适用语境与履行义务
-/
def check_1e943acc02a0_15 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对非物质文化遗产资源集中、历史文化积淀丰厚、存续状态良好，具有重要价值和鲜明特色的传统文化形态的乡（镇）、街道、村（居）民委员会或者其他特定区域，设立民族传统文化生态保护区，实行整体性保护", .duty⟩
theorem rule_1e943acc02a0_15 (e : Evidence) :
    review check_1e943acc02a0_15 e = outcome check_1e943acc02a0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_15.context = .yes ∧ e.party check_1e943acc02a0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_15.action = .yes ∧ qualification check_1e943acc02a0_15 e = .yes :=
  review_iff check_1e943acc02a0_15 e
example : tests check_1e943acc02a0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十八条（节选）　自治州、县（市）人民政府应当公布本级非物质文化遗产代表性项目并明确保护责任单位，认定非物质文化遗产代表性传承人，组织制定非物质文化遗产代表性项目保护规划。
适用语境与履行义务
-/
def check_1e943acc02a0_18 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "公布本级非物质文化遗产代表性项目并明确保护责任单位，认定非物质文化遗产代表性传承人，组织制定非物质文化遗产代表性项目保护规划", .duty⟩
theorem rule_1e943acc02a0_18 (e : Evidence) :
    review check_1e943acc02a0_18 e = outcome check_1e943acc02a0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_18.context = .yes ∧ e.party check_1e943acc02a0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_18.action = .yes ∧ qualification check_1e943acc02a0_18 e = .yes :=
  review_iff check_1e943acc02a0_18 e
example : tests check_1e943acc02a0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当履行非物质文化遗产代表性项目和代表性传承人的保护和管理职责。
适用语境与履行义务
-/
def check_1e943acc02a0_27 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "履行非物质文化遗产代表性项目和代表性传承人的保护和管理职责", .duty⟩
theorem rule_1e943acc02a0_27 (e : Evidence) :
    review check_1e943acc02a0_27 e = outcome check_1e943acc02a0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_27.context = .yes ∧ e.party check_1e943acc02a0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_27.action = .yes ∧ qualification check_1e943acc02a0_27 e = .yes :=
  review_iff check_1e943acc02a0_27 e
example : tests check_1e943acc02a0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当设立非物质文化遗产保护专项资金，用于非物质文化遗产的保护、发展和利用。
适用语境与履行义务
-/
def check_1e943acc02a0_29 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "设立非物质文化遗产保护专项资金，用于非物质文化遗产的保护、发展和利用", .duty⟩
theorem rule_1e943acc02a0_29 (e : Evidence) :
    review check_1e943acc02a0_29 e = outcome check_1e943acc02a0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_29.context = .yes ∧ e.party check_1e943acc02a0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_29.action = .yes ∧ qualification check_1e943acc02a0_29 e = .yes :=
  review_iff check_1e943acc02a0_29 e
example : tests check_1e943acc02a0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
