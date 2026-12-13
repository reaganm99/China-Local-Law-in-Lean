import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第九条（节选）　省、市、县人民政府及其有关部门应当支持塞罕坝森林草原防火科学技术研究与运用,推广先进监测手段、防火灭火技术和设施设备,提高塞罕坝森林草原防火和扑救能力。
适用语境与履行义务
-/
def check_53829ec33b70_9 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", "省、市、县人民政府及其有关部门", "", "支持塞罕坝森林草原防火科学技术研究与运用,推广先进监测手段、防火灭火技术和设施设备,提高塞罕坝森林草原防火和扑救能力", .duty⟩
theorem rule_53829ec33b70_9 (e : Evidence) :
    review check_53829ec33b70_9 e = outcome check_53829ec33b70_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_9.context = .yes ∧ e.party check_53829ec33b70_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_9.action = .yes ∧ qualification check_53829ec33b70_9 e = .yes :=
  review_iff check_53829ec33b70_9 e
example : tests check_53829ec33b70_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第五条（节选）　经国务院批准由宗教事务部门管理的寺庙，应当加强文物保护工作，并接受文物行政部门的业务指导和监督。
适用语境与履行义务
-/
def check_110a8015eabd_5 : Rule :=
  ⟨"经国务院批准由宗教事务部门管理的寺庙", "经国务院批准由宗教事务部门管理的寺庙", "", "加强文物保护工作，并接受文物行政部门的业务指导和监督", .duty⟩
theorem rule_110a8015eabd_5 (e : Evidence) :
    review check_110a8015eabd_5 e = outcome check_110a8015eabd_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_110a8015eabd_5.context = .yes ∧ e.party check_110a8015eabd_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_110a8015eabd_5.action = .yes ∧ qualification check_110a8015eabd_5 e = .yes :=
  review_iff check_110a8015eabd_5 e
example : tests check_110a8015eabd_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十六条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长由乡镇人民代表大会选举产生，任期与本届人民代表大会任期相同，在任期内一般不得变动。
适用语境与禁止行为
-/
def check_adb475454362_16 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长由乡镇人民代表大会选举产生，任期与本届人民代表大会任期相同", "在任期内一般", "", "变动", .ban⟩
theorem rule_adb475454362_16 (e : Evidence) :
    review check_adb475454362_16 e = outcome check_adb475454362_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_adb475454362_16.context = .yes ∧ e.party check_adb475454362_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adb475454362_16.action = .yes ∧ qualification check_adb475454362_16 e = .yes :=
  review_iff check_adb475454362_16 e
example : tests check_adb475454362_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第二十二条（节选）　建立健全投诉和举报机制，任何单位和个人对建筑市场活动中的违法违规行为，有权进行劝阻、投诉和举报。
适用语境与行使权利
-/
def check_3689c9359565_22 : Rule :=
  ⟨"建立健全投诉和举报机制，任何单位和个人对建筑市场活动中的违法违规行为", "建立健全投诉和举报机制，任何单位和个人对建筑市场活动中的违法违规行为", "", "进行劝阻、投诉和举报", .right⟩
theorem rule_3689c9359565_22 (e : Evidence) :
    review check_3689c9359565_22 e = outcome check_3689c9359565_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3689c9359565_22.context = .yes ∧ e.party check_3689c9359565_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3689c9359565_22.action = .yes ∧ qualification check_3689c9359565_22 e = .yes :=
  review_iff check_3689c9359565_22 e
example : tests check_3689c9359565_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十八条（节选）　补建的面积不得少于被拆除工程的面积。
适用语境与禁止行为
-/
def check_a0f76a8a81c4_18 : Rule :=
  ⟨"补建的面积", "补建的面积", "", "少于被拆除工程的面积", .ban⟩
theorem rule_a0f76a8a81c4_18 (e : Evidence) :
    review check_a0f76a8a81c4_18 e = outcome check_a0f76a8a81c4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f76a8a81c4_18.context = .yes ∧ e.party check_a0f76a8a81c4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f76a8a81c4_18.action = .yes ∧ qualification check_a0f76a8a81c4_18 e = .yes :=
  review_iff check_a0f76a8a81c4_18 e
example : tests check_a0f76a8a81c4_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十三条（节选）　新闻媒体有权对价格行为进行舆论监督，披露价格违法行为。
适用语境与行使权利
-/
def check_5c978e7381f0_23 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "对价格行为进行舆论监督，披露价格违法行为", .right⟩
theorem rule_5c978e7381f0_23 (e : Evidence) :
    review check_5c978e7381f0_23 e = outcome check_5c978e7381f0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c978e7381f0_23.context = .yes ∧ e.party check_5c978e7381f0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c978e7381f0_23.action = .yes ∧ qualification check_5c978e7381f0_23 e = .yes :=
  review_iff check_5c978e7381f0_23 e
example : tests check_5c978e7381f0_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十六条（节选）　关键信息基础设施的运营者采购网络产品和服务，可能影响国家安全的，应当依法进行国家安全审查。
限定方式与履行义务
-/
def check_c9b994ca9f88_46 : Rule :=
  ⟨"关键信息基础设施的运营者采购网络产品和服务，可能影响国家安全的", "关键信息基础设施的运营者采购网络产品和服务，可能影响国家安全的", "依法", "进行国家安全审查", .duty⟩
theorem rule_c9b994ca9f88_46 (e : Evidence) :
    review check_c9b994ca9f88_46 e = outcome check_c9b994ca9f88_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b994ca9f88_46.context = .yes ∧ e.party check_c9b994ca9f88_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b994ca9f88_46.action = .yes ∧ qualification check_c9b994ca9f88_46 e = .yes :=
  review_iff check_c9b994ca9f88_46 e
example : tests check_c9b994ca9f88_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十三条（节选）　物业服务人应当予以配合。
适用语境与履行义务
-/
def check_91cccdceef71_23 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "予以配合", .duty⟩
theorem rule_91cccdceef71_23 (e : Evidence) :
    review check_91cccdceef71_23 e = outcome check_91cccdceef71_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cccdceef71_23.context = .yes ∧ e.party check_91cccdceef71_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cccdceef71_23.action = .yes ∧ qualification check_91cccdceef71_23 e = .yes :=
  review_iff check_91cccdceef71_23 e
example : tests check_91cccdceef71_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府及其有关部门应当给予资金补贴，支持建立和完善厨余垃圾收运体系，对厨余垃圾进行分类存放、专业收集、密闭运输、统一处置。
适用语境与履行义务
-/
def check_7403c2f65118_30 : Rule :=
  ⟨"设区的市、县（市、区）人民政府及其有关部门", "设区的市、县（市、区）人民政府及其有关部门", "", "给予资金补贴，支持建立和完善厨余垃圾收运体系，对厨余垃圾进行分类存放、专业收集、密闭运输、统一处置", .duty⟩
theorem rule_7403c2f65118_30 (e : Evidence) :
    review check_7403c2f65118_30 e = outcome check_7403c2f65118_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7403c2f65118_30.context = .yes ∧ e.party check_7403c2f65118_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7403c2f65118_30.action = .yes ∧ qualification check_7403c2f65118_30 e = .yes :=
  review_iff check_7403c2f65118_30 e
example : tests check_7403c2f65118_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第四十一条（节选）　鼓励乡村、社区的自治公约规定国土保护和治理自律内容，对违反规定者可以提出劝告和批评。
适用语境与选择办理
-/
def check_205d0eab00a0_41 : Rule :=
  ⟨"鼓励乡村、社区的自治公约规定国土保护和治理自律内容", "对违反规定者", "", "提出劝告和批评", .choice⟩
theorem rule_205d0eab00a0_41 (e : Evidence) :
    review check_205d0eab00a0_41 e = outcome check_205d0eab00a0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_205d0eab00a0_41.context = .yes ∧ e.party check_205d0eab00a0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_205d0eab00a0_41.action = .yes ∧ qualification check_205d0eab00a0_41 e = .yes :=
  review_iff check_205d0eab00a0_41 e
example : tests check_205d0eab00a0_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十八条（节选）　在城市排污管网未覆盖的乡（镇）、饮用水水源保护区、湿地和自然保护区周边，县级以上人民政府应当有计划地组织建设乡（镇）污水处理站和分散式污水净化设施，防止污染地下水。
适用语境与履行义务
-/
def check_128de23a49b2_28 : Rule :=
  ⟨"在城市排污管网未覆盖的乡（镇）、饮用水水源保护区、湿地和自然保护区周边", "县级以上人民政府", "", "有计划地组织建设乡（镇）污水处理站和分散式污水净化设施，防止污染地下水", .duty⟩
theorem rule_128de23a49b2_28 (e : Evidence) :
    review check_128de23a49b2_28 e = outcome check_128de23a49b2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_128de23a49b2_28.context = .yes ∧ e.party check_128de23a49b2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_128de23a49b2_28.action = .yes ∧ qualification check_128de23a49b2_28 e = .yes :=
  review_iff check_128de23a49b2_28 e
example : tests check_128de23a49b2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第十三条（节选）　省人民政府及其有关部门制定规划应当以大运河现有和历史上最近使用的主河道为基础，根据遗产资源分布，合理划分大运河文化带的核心区、拓展区和辐射区。
适用语境与履行义务
-/
def check_c9a2d7f9d701_13 : Rule :=
  ⟨"省人民政府及其有关部门制定规划", "省人民政府及其有关部门制定规划", "", "以大运河现有和历史上最近使用的主河道为基础，根据遗产资源分布，合理划分大运河文化带的核心区、拓展区和辐射区", .duty⟩
theorem rule_c9a2d7f9d701_13 (e : Evidence) :
    review check_c9a2d7f9d701_13 e = outcome check_c9a2d7f9d701_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9a2d7f9d701_13.context = .yes ∧ e.party check_c9a2d7f9d701_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9a2d7f9d701_13.action = .yes ∧ qualification check_c9a2d7f9d701_13 e = .yes :=
  review_iff check_c9a2d7f9d701_13 e
example : tests check_c9a2d7f9d701_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第十二条（节选）　县（市、区）以上综治机构应当公开申报见义勇为行为的联系方式。
限定方式与履行义务
-/
def check_98777e5c8912_12 : Rule :=
  ⟨"县（市、区）以上综治机构", "县（市、区）以上综治机构", "公开", "申报见义勇为行为的联系方式", .duty⟩
theorem rule_98777e5c8912_12 (e : Evidence) :
    review check_98777e5c8912_12 e = outcome check_98777e5c8912_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_98777e5c8912_12.context = .yes ∧ e.party check_98777e5c8912_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98777e5c8912_12.action = .yes ∧ qualification check_98777e5c8912_12 e = .yes :=
  review_iff check_98777e5c8912_12 e
example : tests check_98777e5c8912_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十一条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当采取措施预防和制止针对女职工的性骚扰。
适用语境与履行义务
-/
def check_efb3addc320f_21 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", "国家机关、社会团体、企业事业单位和其他组织", "", "采取措施预防和制止针对女职工的性骚扰", .duty⟩
theorem rule_efb3addc320f_21 (e : Evidence) :
    review check_efb3addc320f_21 e = outcome check_efb3addc320f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_efb3addc320f_21.context = .yes ∧ e.party check_efb3addc320f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efb3addc320f_21.action = .yes ∧ qualification check_efb3addc320f_21 e = .yes :=
  review_iff check_efb3addc320f_21 e
example : tests check_efb3addc320f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十四条（节选）　离婚后妇女需要办理户籍迁移手续的，男方应当予以配合。
适用语境与履行义务
-/
def check_efb3addc320f_44 : Rule :=
  ⟨"离婚后妇女需要办理户籍迁移手续的", "男方", "", "予以配合", .duty⟩
theorem rule_efb3addc320f_44 (e : Evidence) :
    review check_efb3addc320f_44 e = outcome check_efb3addc320f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_efb3addc320f_44.context = .yes ∧ e.party check_efb3addc320f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efb3addc320f_44.action = .yes ∧ qualification check_efb3addc320f_44 e = .yes :=
  review_iff check_efb3addc320f_44 e
example : tests check_efb3addc320f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_16c5d607e5bb_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险", .duty⟩
theorem rule_16c5d607e5bb_3 (e : Evidence) :
    review check_16c5d607e5bb_3 e = outcome check_16c5d607e5bb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_3.context = .yes ∧ e.party check_16c5d607e5bb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_3.action = .yes ∧ qualification check_16c5d607e5bb_3 e = .yes :=
  review_iff check_16c5d607e5bb_3 e
example : tests check_16c5d607e5bb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_ba99343dfed8_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_ba99343dfed8_3 (e : Evidence) :
    review check_ba99343dfed8_3 e = outcome check_ba99343dfed8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba99343dfed8_3.context = .yes ∧ e.party check_ba99343dfed8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba99343dfed8_3.action = .yes ∧ qualification check_ba99343dfed8_3 e = .yes :=
  review_iff check_ba99343dfed8_3 e
example : tests check_ba99343dfed8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十九条（节选）　代表建议、批评和意见应当实事求是，一事一议，明确具体，注重反映实际情况和问题，做到有情况、有分析，提出改进工作、完善政策的具体意见，以及解决问题的可行性措施。
适用语境与履行义务
-/
def check_ba99343dfed8_19 : Rule :=
  ⟨"代表建议、批评和意见", "代表建议、批评和意见", "", "实事求是，一事一议，明确具体，注重反映实际情况和问题，做到有情况、有分析，提出改进工作、完善政策的具体意见，以及解决问题的可行性措施", .duty⟩
theorem rule_ba99343dfed8_19 (e : Evidence) :
    review check_ba99343dfed8_19 e = outcome check_ba99343dfed8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba99343dfed8_19.context = .yes ∧ e.party check_ba99343dfed8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba99343dfed8_19.action = .yes ∧ qualification check_ba99343dfed8_19 e = .yes :=
  review_iff check_ba99343dfed8_19 e
example : tests check_ba99343dfed8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十二条（节选）　县级以上的各级人民代表大会常务委员会设立代表工作委员会作为常务委员会的工作机构，县级人民代表大会常务委员会可以在街道设立工作机构，乡镇的人民代表大会主席团设办公室，明确工作人员，协助主席、副主席工作，为代表执行代表职务提供服务和保障。
适用语境与选择办理
-/
def check_ba99343dfed8_32 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会设立代表工作委员会作为常务委员会的工作机构", "县级人民代表大会常务委员会", "", "在街道设立工作机构，乡镇的人民代表大会主席团设办公室，明确工作人员，协助主席、副主席工作，为代表执行代表职务提供服务和保障", .choice⟩
theorem rule_ba99343dfed8_32 (e : Evidence) :
    review check_ba99343dfed8_32 e = outcome check_ba99343dfed8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba99343dfed8_32.context = .yes ∧ e.party check_ba99343dfed8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba99343dfed8_32.action = .yes ∧ qualification check_ba99343dfed8_32 e = .yes :=
  review_iff check_ba99343dfed8_32 e
example : tests check_ba99343dfed8_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第六条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_a2f8cfbacd3c_6 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_a2f8cfbacd3c_6 (e : Evidence) :
    review check_a2f8cfbacd3c_6 e = outcome check_a2f8cfbacd3c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2f8cfbacd3c_6.context = .yes ∧ e.party check_a2f8cfbacd3c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2f8cfbacd3c_6.action = .yes ∧ qualification check_a2f8cfbacd3c_6 e = .yes :=
  review_iff check_a2f8cfbacd3c_6 e
example : tests check_a2f8cfbacd3c_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十四条（节选）　居民委员会成员可以兼任下属的委员会的成员。
适用语境与选择办理
-/
def check_a2f8cfbacd3c_14 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属的委员会的成员", .choice⟩
theorem rule_a2f8cfbacd3c_14 (e : Evidence) :
    review check_a2f8cfbacd3c_14 e = outcome check_a2f8cfbacd3c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2f8cfbacd3c_14.context = .yes ∧ e.party check_a2f8cfbacd3c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2f8cfbacd3c_14.action = .yes ∧ qualification check_a2f8cfbacd3c_14 e = .yes :=
  review_iff check_a2f8cfbacd3c_14 e
example : tests check_a2f8cfbacd3c_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十五条（节选）　对工会提出的意见，应当及时研究，给予答复。
适用语境与履行义务
-/
def check_a3679e52960b_25 : Rule :=
  ⟨"对工会提出的意见", "对工会提出的意见", "", "及时研究，给予答复", .duty⟩
theorem rule_a3679e52960b_25 (e : Evidence) :
    review check_a3679e52960b_25 e = outcome check_a3679e52960b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3679e52960b_25.context = .yes ∧ e.party check_a3679e52960b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3679e52960b_25.action = .yes ∧ qualification check_a3679e52960b_25 e = .yes :=
  review_iff check_a3679e52960b_25 e
example : tests check_a3679e52960b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十三条（节选）　每年应当从当地教育费附加中安排百分之一点五作为福利基金，并拓宽其他筹集渠道，多方筹集基金。
适用语境与履行义务
-/
def check_63b1c111e238_33 : Rule :=
  ⟨"每年", "每年", "", "从当地教育费附加中安排百分之一点五作为福利基金，并拓宽其他筹集渠道，多方筹集基金", .duty⟩
theorem rule_63b1c111e238_33 (e : Evidence) :
    review check_63b1c111e238_33 e = outcome check_63b1c111e238_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b1c111e238_33.context = .yes ∧ e.party check_63b1c111e238_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b1c111e238_33.action = .yes ∧ qualification check_63b1c111e238_33 e = .yes :=
  review_iff check_63b1c111e238_33 e
example : tests check_63b1c111e238_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第八条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_63a381afcc3f_8 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_63a381afcc3f_8 (e : Evidence) :
    review check_63a381afcc3f_8 e = outcome check_63a381afcc3f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_63a381afcc3f_8.context = .yes ∧ e.party check_63a381afcc3f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63a381afcc3f_8.action = .yes ∧ qualification check_63a381afcc3f_8 e = .yes :=
  review_iff check_63a381afcc3f_8 e
example : tests check_63a381afcc3f_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第十条（节选）　对暂未建立工会的用人单位，可以由县级以上地方总工会、产业（行业）工会、区域性基层工会联合会在用人单位聘请职工担任工会劳动法律监督员。
适用语境与选择办理
-/
def check_2d720dfe8d41_10 : Rule :=
  ⟨"对暂未建立工会的用人单位", "对暂未建立工会的用人单位", "", "由县级以上地方总工会、产业（行业）工会、区域性基层工会联合会在用人单位聘请职工担任工会劳动法律监督员", .choice⟩
theorem rule_2d720dfe8d41_10 (e : Evidence) :
    review check_2d720dfe8d41_10 e = outcome check_2d720dfe8d41_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d720dfe8d41_10.context = .yes ∧ e.party check_2d720dfe8d41_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d720dfe8d41_10.action = .yes ∧ qualification check_2d720dfe8d41_10 e = .yes :=
  review_iff check_2d720dfe8d41_10 e
example : tests check_2d720dfe8d41_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第二十八条（节选）　新闻媒体应当宣传与工会劳动法律监督相关的法律法规及其实施情况，加强对用人单位违反劳动法律法规、侵犯职工合法权益行为的舆论监督。
适用语境与履行义务
-/
def check_2d720dfe8d41_28 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "宣传与工会劳动法律监督相关的法律法规及其实施情况，加强对用人单位违反劳动法律法规、侵犯职工合法权益行为的舆论监督", .duty⟩
theorem rule_2d720dfe8d41_28 (e : Evidence) :
    review check_2d720dfe8d41_28 e = outcome check_2d720dfe8d41_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d720dfe8d41_28.context = .yes ∧ e.party check_2d720dfe8d41_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d720dfe8d41_28.action = .yes ∧ qualification check_2d720dfe8d41_28 e = .yes :=
  review_iff check_2d720dfe8d41_28 e
example : tests check_2d720dfe8d41_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十九条（节选）　人民检察院审查起诉、第二审人民法院决定不开庭审理的，应当充分听取辩护律师的意见。
适用语境与履行义务
-/
def check_bc4e25ffa328_19 : Rule :=
  ⟨"人民检察院审查起诉、第二审人民法院决定不开庭审理的", "人民检察院审查起诉、第二审人民法院决定不开庭审理的", "", "充分听取辩护律师的意见", .duty⟩
theorem rule_bc4e25ffa328_19 (e : Evidence) :
    review check_bc4e25ffa328_19 e = outcome check_bc4e25ffa328_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc4e25ffa328_19.context = .yes ∧ e.party check_bc4e25ffa328_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc4e25ffa328_19.action = .yes ∧ qualification check_bc4e25ffa328_19 e = .yes :=
  review_iff check_bc4e25ffa328_19 e
example : tests check_bc4e25ffa328_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十条（节选）　机动车、非道路移动机械及其发动机不得超过标准排放大气污染物。
适用语境与禁止行为
-/
def check_a72f1bb9e6b2_20 : Rule :=
  ⟨"机动车、非道路移动机械及其发动机", "机动车、非道路移动机械及其发动机", "", "超过标准排放大气污染物", .ban⟩
theorem rule_a72f1bb9e6b2_20 (e : Evidence) :
    review check_a72f1bb9e6b2_20 e = outcome check_a72f1bb9e6b2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a72f1bb9e6b2_20.context = .yes ∧ e.party check_a72f1bb9e6b2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a72f1bb9e6b2_20.action = .yes ∧ qualification check_a72f1bb9e6b2_20 e = .yes :=
  review_iff check_a72f1bb9e6b2_20 e
example : tests check_a72f1bb9e6b2_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第八条（节选）　编制村镇规划应当以县(市)域规划、农业区划、土地利用总体规划为依据，与有关部门的专业规划相协调。
适用语境与履行义务
-/
def check_b963c3a0416f_8 : Rule :=
  ⟨"编制村镇规划", "编制村镇规划", "", "以县(市)域规划、农业区划、土地利用总体规划为依据，与有关部门的专业规划相协调", .duty⟩
theorem rule_b963c3a0416f_8 (e : Evidence) :
    review check_b963c3a0416f_8 e = outcome check_b963c3a0416f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b963c3a0416f_8.context = .yes ∧ e.party check_b963c3a0416f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b963c3a0416f_8.action = .yes ∧ qualification check_b963c3a0416f_8 e = .yes :=
  review_iff check_b963c3a0416f_8 e
example : tests check_b963c3a0416f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十九条（节选）　未经村集体经济组织成员会议或者其代表会议、村民会议或者其代表会议决定，任何人员不得擅自用村集体所有的资金、有价证券为个人或者外单位担保、抵押。
适用语境与禁止行为
-/
def check_59bcded3f42a_19 : Rule :=
  ⟨"未经村集体经济组织成员会议或者其代表会议、村民会议或者其代表会议决定", "任何人员", "", "擅自用村集体所有的资金、有价证券为个人或者外单位担保、抵押", .ban⟩
theorem rule_59bcded3f42a_19 (e : Evidence) :
    review check_59bcded3f42a_19 e = outcome check_59bcded3f42a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_59bcded3f42a_19.context = .yes ∧ e.party check_59bcded3f42a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59bcded3f42a_19.action = .yes ∧ qualification check_59bcded3f42a_19 e = .yes :=
  review_iff check_59bcded3f42a_19 e
example : tests check_59bcded3f42a_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十五条（节选）　村集体经济组织或者村民委员会应当建立健全固定资产和产品物资登记、保管制度，定期盘点，做到帐实相符，保障集体财产的安全和完整。
适用语境与履行义务
-/
def check_59bcded3f42a_25 : Rule :=
  ⟨"村集体经济组织或者村民委员会", "村集体经济组织或者村民委员会", "", "建立健全固定资产和产品物资登记、保管制度，定期盘点，做到帐实相符，保障集体财产的安全和完整", .duty⟩
theorem rule_59bcded3f42a_25 (e : Evidence) :
    review check_59bcded3f42a_25 e = outcome check_59bcded3f42a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_59bcded3f42a_25.context = .yes ∧ e.party check_59bcded3f42a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59bcded3f42a_25.action = .yes ∧ qualification check_59bcded3f42a_25 e = .yes :=
  review_iff check_59bcded3f42a_25 e
example : tests check_59bcded3f42a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十四条（节选）　委托方应当对受托方的服务进行全程指导和监督。
适用语境与履行义务
-/
def check_eba6ccc7c2d7_34 : Rule :=
  ⟨"委托方", "委托方", "", "对受托方的服务进行全程指导和监督", .duty⟩
theorem rule_eba6ccc7c2d7_34 (e : Evidence) :
    review check_eba6ccc7c2d7_34 e = outcome check_eba6ccc7c2d7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_eba6ccc7c2d7_34.context = .yes ∧ e.party check_eba6ccc7c2d7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eba6ccc7c2d7_34.action = .yes ∧ qualification check_eba6ccc7c2d7_34 e = .yes :=
  review_iff check_eba6ccc7c2d7_34 e
example : tests check_eba6ccc7c2d7_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十八条（节选）　机关、团体、企业事业单位和其他组织应当按照规定向有关档案馆移交电子档案。
适用语境与履行义务
-/
def check_eba6ccc7c2d7_48 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "按照规定向有关档案馆移交电子档案", .duty⟩
theorem rule_eba6ccc7c2d7_48 (e : Evidence) :
    review check_eba6ccc7c2d7_48 e = outcome check_eba6ccc7c2d7_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_eba6ccc7c2d7_48.context = .yes ∧ e.party check_eba6ccc7c2d7_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eba6ccc7c2d7_48.action = .yes ∧ qualification check_eba6ccc7c2d7_48 e = .yes :=
  review_iff check_eba6ccc7c2d7_48 e
example : tests check_eba6ccc7c2d7_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第三条（节选）　气象灾害防御工作应当坚持以人为本、科学防御、政府主导、部门联动、社会参与的原则。
适用语境与履行义务
-/
def check_4f4e48859405_3 : Rule :=
  ⟨"气象灾害防御工作", "气象灾害防御工作", "", "坚持以人为本、科学防御、政府主导、部门联动、社会参与的原则", .duty⟩
theorem rule_4f4e48859405_3 (e : Evidence) :
    review check_4f4e48859405_3 e = outcome check_4f4e48859405_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f4e48859405_3.context = .yes ∧ e.party check_4f4e48859405_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f4e48859405_3.action = .yes ∧ qualification check_4f4e48859405_3 e = .yes :=
  review_iff check_4f4e48859405_3 e
example : tests check_4f4e48859405_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十七条（节选）　由各级人民政府防汛抗旱指挥机构、水行政主管部门或者经授权的水文机构负责向社会统一发布水文情报预报，其他任何单位和个人不得发布。
适用语境与禁止行为
-/
def check_27b0267123e0_17 : Rule :=
  ⟨"由各级人民政府防汛抗旱指挥机构、水行政主管部门或者经授权的水文机构负责向社会统一发布水文情报预报", "其他任何单位和个人", "", "发布", .ban⟩
theorem rule_27b0267123e0_17 (e : Evidence) :
    review check_27b0267123e0_17 e = outcome check_27b0267123e0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_27b0267123e0_17.context = .yes ∧ e.party check_27b0267123e0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27b0267123e0_17.action = .yes ∧ qualification check_27b0267123e0_17 e = .yes :=
  review_iff check_27b0267123e0_17 e
example : tests check_27b0267123e0_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第二十四条（节选）　加油站、储油库等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止污染地下水。
适用语境与履行义务
-/
def check_2fc163dd2369_24 : Rule :=
  ⟨"加油站、储油库等的地下油罐", "加油站、储油库等的地下油罐", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止污染地下水", .duty⟩
theorem rule_2fc163dd2369_24 (e : Evidence) :
    review check_2fc163dd2369_24 e = outcome check_2fc163dd2369_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fc163dd2369_24.context = .yes ∧ e.party check_2fc163dd2369_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fc163dd2369_24.action = .yes ∧ qualification check_2fc163dd2369_24 e = .yes :=
  review_iff check_2fc163dd2369_24 e
example : tests check_2fc163dd2369_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第三条（节选）　河湖保护和治理应当坚持规划先行，系统治理、修复功能，强化保护、合理利用的原则，加强河道整治工程建设，强化河湖资源保护，推进河湖生态修复，坚持蓄水、节水、引水、严控地下水开采等多措并举，逐步实现河湖贯通、水系相连、水清岸绿的水生态环境目标。
适用语境与履行义务
-/
def check_35e914854612_3 : Rule :=
  ⟨"河湖保护和治理", "河湖保护和治理", "", "坚持规划先行，系统治理、修复功能，强化保护、合理利用的原则，加强河道整治工程建设，强化河湖资源保护，推进河湖生态修复，坚持蓄水、节水、引水、严控地下水开采等多措并举，逐步实现河湖贯通、水系相连、水清岸绿的水生态环境目标", .duty⟩
theorem rule_35e914854612_3 (e : Evidence) :
    review check_35e914854612_3 e = outcome check_35e914854612_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_35e914854612_3.context = .yes ∧ e.party check_35e914854612_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35e914854612_3.action = .yes ∧ qualification check_35e914854612_3 e = .yes :=
  review_iff check_35e914854612_3 e
example : tests check_35e914854612_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三十九条（节选）　报刊、广播、电视等新闻媒体和网络服务提供者应当结合各自特点履行媒体公益普法责任，通过开设法治专栏专题、刊播法治公益广告、报道法治新闻等形式，开展法治宣传教育。
适用语境与履行义务
-/
def check_413d8c4abd9b_39 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体和网络服务提供者", "报刊、广播、电视等新闻媒体和网络服务提供者", "", "结合各自特点履行媒体公益普法责任，通过开设法治专栏专题、刊播法治公益广告、报道法治新闻等形式，开展法治宣传教育", .duty⟩
theorem rule_413d8c4abd9b_39 (e : Evidence) :
    review check_413d8c4abd9b_39 e = outcome check_413d8c4abd9b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_413d8c4abd9b_39.context = .yes ∧ e.party check_413d8c4abd9b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_413d8c4abd9b_39.action = .yes ∧ qualification check_413d8c4abd9b_39 e = .yes :=
  review_iff check_413d8c4abd9b_39 e
example : tests check_413d8c4abd9b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第四十四条（节选）　有关行政部门应当将涉及消费者合法权益的信息依法向社会公开。
适用语境与履行义务
-/
def check_e832468b6ebf_44 : Rule :=
  ⟨"有关行政部门", "有关行政部门", "", "将涉及消费者合法权益的信息依法向社会公开", .duty⟩
theorem rule_e832468b6ebf_44 (e : Evidence) :
    review check_e832468b6ebf_44 e = outcome check_e832468b6ebf_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e832468b6ebf_44.context = .yes ∧ e.party check_e832468b6ebf_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e832468b6ebf_44.action = .yes ∧ qualification check_e832468b6ebf_44 e = .yes :=
  review_iff check_e832468b6ebf_44 e
example : tests check_e832468b6ebf_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三条（节选）　发展现代商贸物流应当按照国家部署，以绿色、智慧、融合、安全、高效为导向，以现代商贸流通体系和现代物流体系为支撑，构筑空间布局合理、基础设施完备、标准体系完善、市场发育健全，服务京津冀、辐射全国、联通世界的商贸物流创新发展高地。
适用语境与履行义务
-/
def check_6271251644c5_3 : Rule :=
  ⟨"发展现代商贸物流", "发展现代商贸物流", "", "按照国家部署，以绿色、智慧、融合、安全、高效为导向，以现代商贸流通体系和现代物流体系为支撑，构筑空间布局合理、基础设施完备、标准体系完善、市场发育健全，服务京津冀、辐射全国、联通世界的商贸物流创新发展高地", .duty⟩
theorem rule_6271251644c5_3 (e : Evidence) :
    review check_6271251644c5_3 e = outcome check_6271251644c5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6271251644c5_3.context = .yes ∧ e.party check_6271251644c5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6271251644c5_3.action = .yes ∧ qualification check_6271251644c5_3 e = .yes :=
  review_iff check_6271251644c5_3 e
example : tests check_6271251644c5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十八条（节选）　对不符合强制性国家标准的电动自行车，发放临时号牌，设置三年过渡期，过渡期满后，不得上路行驶。
适用语境与禁止行为
-/
def check_5929cc01053f_18 : Rule :=
  ⟨"对不符合强制性国家标准的电动自行车，发放临时号牌，设置三年过渡期，过渡期满后", "对不符合强制性国家标准的电动自行车，发放临时号牌，设置三年过渡期，过渡期满后", "", "上路行驶", .ban⟩
theorem rule_5929cc01053f_18 (e : Evidence) :
    review check_5929cc01053f_18 e = outcome check_5929cc01053f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5929cc01053f_18.context = .yes ∧ e.party check_5929cc01053f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5929cc01053f_18.action = .yes ∧ qualification check_5929cc01053f_18 e = .yes :=
  review_iff check_5929cc01053f_18 e
example : tests check_5929cc01053f_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十八条（节选）　县级以上人民政府及其知识产权主管部门、管理部门应当鼓励和支持自然人、法人或者非法人组织进行以市场需求为导向的集成电路布图设计研发，并申请集成电路布图设计专有权的登记。
适用语境与履行义务
-/
def check_e6bc2931737d_18 : Rule :=
  ⟨"县级以上人民政府及其知识产权主管部门、管理部门", "县级以上人民政府及其知识产权主管部门、管理部门", "", "鼓励和支持自然人、法人或者非法人组织进行以市场需求为导向的集成电路布图设计研发，并申请集成电路布图设计专有权的登记", .duty⟩
theorem rule_e6bc2931737d_18 (e : Evidence) :
    review check_e6bc2931737d_18 e = outcome check_e6bc2931737d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6bc2931737d_18.context = .yes ∧ e.party check_e6bc2931737d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6bc2931737d_18.action = .yes ∧ qualification check_e6bc2931737d_18 e = .yes :=
  review_iff check_e6bc2931737d_18 e
example : tests check_e6bc2931737d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十五条（节选）　开采矿产资源必须坚持安全生产的方针，严格遵守《中华人民共和国矿山安全法》的有关规定，确保安全生产。
适用语境与履行义务
-/
def check_b5e7776a47e1_25 : Rule :=
  ⟨"开采矿产资源", "开采矿产资源", "", "坚持安全生产的方针，严格遵守《中华人民共和国矿山安全法》的有关规定，确保安全生产", .duty⟩
theorem rule_b5e7776a47e1_25 (e : Evidence) :
    review check_b5e7776a47e1_25 e = outcome check_b5e7776a47e1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5e7776a47e1_25.context = .yes ∧ e.party check_b5e7776a47e1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5e7776a47e1_25.action = .yes ∧ qualification check_b5e7776a47e1_25 e = .yes :=
  review_iff check_b5e7776a47e1_25 e
example : tests check_b5e7776a47e1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三条（节选）　绿化工作应当坚持生态优先、绿色发展，以人为本、因地制宜，科学规划、城乡统筹，政府组织、全民参与的原则，鼓励社会力量参与绿化事业，加强绿化养护和管理，提高绿化科技水平，促进绿化事业可持续发展。
适用语境与履行义务
-/
def check_9227b2ae6c0c_3 : Rule :=
  ⟨"绿化工作", "绿化工作", "", "坚持生态优先、绿色发展，以人为本、因地制宜，科学规划、城乡统筹，政府组织、全民参与的原则，鼓励社会力量参与绿化事业，加强绿化养护和管理，提高绿化科技水平，促进绿化事业可持续发展", .duty⟩
theorem rule_9227b2ae6c0c_3 (e : Evidence) :
    review check_9227b2ae6c0c_3 e = outcome check_9227b2ae6c0c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9227b2ae6c0c_3.context = .yes ∧ e.party check_9227b2ae6c0c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9227b2ae6c0c_3.action = .yes ∧ qualification check_9227b2ae6c0c_3 e = .yes :=
  review_iff check_9227b2ae6c0c_3 e
example : tests check_9227b2ae6c0c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十八条（节选）　绿化委员会应当指导参加义务植树的单位和个人按照造林技术规程栽植树木。
适用语境与履行义务
-/
def check_9227b2ae6c0c_38 : Rule :=
  ⟨"绿化委员会", "绿化委员会", "", "指导参加义务植树的单位和个人按照造林技术规程栽植树木", .duty⟩
theorem rule_9227b2ae6c0c_38 (e : Evidence) :
    review check_9227b2ae6c0c_38 e = outcome check_9227b2ae6c0c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9227b2ae6c0c_38.context = .yes ∧ e.party check_9227b2ae6c0c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9227b2ae6c0c_38.action = .yes ∧ qualification check_9227b2ae6c0c_38 e = .yes :=
  review_iff check_9227b2ae6c0c_38 e
example : tests check_9227b2ae6c0c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十三条（节选）　对查封扣押财产、强制拆除等直接涉及人身自由、生命健康、重大财产权益的现场执法活动和执法办案场所，应当进行全程音像记录。
适用语境与履行义务
-/
def check_a9b7f9daf9b9_13 : Rule :=
  ⟨"对查封扣押财产、强制拆除等直接涉及人身自由、生命健康、重大财产权益的现场执法活动和执法办案场所", "对查封扣押财产、强制拆除等直接涉及人身自由、生命健康、重大财产权益的现场执法活动和执法办案场所", "", "进行全程音像记录", .duty⟩
theorem rule_a9b7f9daf9b9_13 (e : Evidence) :
    review check_a9b7f9daf9b9_13 e = outcome check_a9b7f9daf9b9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b7f9daf9b9_13.context = .yes ∧ e.party check_a9b7f9daf9b9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b7f9daf9b9_13.action = .yes ∧ qualification check_a9b7f9daf9b9_13 e = .yes :=
  review_iff check_a9b7f9daf9b9_13 e
example : tests check_a9b7f9daf9b9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第三十四条（节选）　计量监督执法人员实施监督检查时，有权进入生产、经营和储存场所进行现场勘查、查阅、复制与被检查计量行为有关的票据、账簿、合同、业务函电等文件资料，并对违法计量器具、设备及零配件采取封存、扣押措施。
适用语境与行使权利
-/
def check_e319d6a5d829_34 : Rule :=
  ⟨"计量监督执法人员实施监督检查时", "计量监督执法人员实施监督检查时", "", "进入生产、经营和储存场所进行现场勘查、查阅、复制与被检查计量行为有关的票据、账簿、合同、业务函电等文件资料，并对违法计量器具、设备及零配件采取封存、扣押措施", .right⟩
theorem rule_e319d6a5d829_34 (e : Evidence) :
    review check_e319d6a5d829_34 e = outcome check_e319d6a5d829_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e319d6a5d829_34.context = .yes ∧ e.party check_e319d6a5d829_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e319d6a5d829_34.action = .yes ∧ qualification check_e319d6a5d829_34 e = .yes :=
  review_iff check_e319d6a5d829_34 e
example : tests check_e319d6a5d829_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十二条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考。
适用语境与选择办理
-/
def check_b7359f663cf3_52 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考", .choice⟩
theorem rule_b7359f663cf3_52 (e : Evidence) :
    review check_b7359f663cf3_52 e = outcome check_b7359f663cf3_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7359f663cf3_52.context = .yes ∧ e.party check_b7359f663cf3_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7359f663cf3_52.action = .yes ∧ qualification check_b7359f663cf3_52 e = .yes :=
  review_iff check_b7359f663cf3_52 e
example : tests check_b7359f663cf3_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十三条（节选）　雄安新区应当根据国家规定放宽外汇资金进出管制，促进投融资汇兑便利化，推进人民币资本项目可兑换。
适用语境与履行义务
-/
def check_c3cbbfd622d8_43 : Rule :=
  ⟨"雄安新区", "雄安新区", "", "根据国家规定放宽外汇资金进出管制，促进投融资汇兑便利化，推进人民币资本项目可兑换", .duty⟩
theorem rule_c3cbbfd622d8_43 (e : Evidence) :
    review check_c3cbbfd622d8_43 e = outcome check_c3cbbfd622d8_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_43.context = .yes ∧ e.party check_c3cbbfd622d8_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_43.action = .yes ∧ qualification check_c3cbbfd622d8_43 e = .yes :=
  review_iff check_c3cbbfd622d8_43 e
example : tests check_c3cbbfd622d8_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十八条（节选）　雄安新区应当创新生态环境保护体制机制，建立绿色低碳循环发展经济体系，加快碳达峰碳中和进程，实行最严格的生态环境保护制度，加快水生态修复与治理，加强大气污染防治，严守土壤环境安全底线，打造蓝绿交织、清新明亮、水城共融的优美生态环境。
适用语境与履行义务
-/
def check_c3cbbfd622d8_48 : Rule :=
  ⟨"雄安新区", "雄安新区", "", "创新生态环境保护体制机制，建立绿色低碳循环发展经济体系，加快碳达峰碳中和进程，实行最严格的生态环境保护制度，加快水生态修复与治理，加强大气污染防治，严守土壤环境安全底线，打造蓝绿交织、清新明亮、水城共融的优美生态环境", .duty⟩
theorem rule_c3cbbfd622d8_48 (e : Evidence) :
    review check_c3cbbfd622d8_48 e = outcome check_c3cbbfd622d8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_48.context = .yes ∧ e.party check_c3cbbfd622d8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_48.action = .yes ∧ qualification check_c3cbbfd622d8_48 e = .yes :=
  review_iff check_c3cbbfd622d8_48 e
example : tests check_c3cbbfd622d8_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十条（节选）　雄安新区应当创新和完善市场化生态保护和治理机制、资源环境价格机制、多样化生态补偿机制，推行生态环境损害赔偿和企业环境风险评级等制度。
适用语境与履行义务
-/
def check_c3cbbfd622d8_50 : Rule :=
  ⟨"雄安新区", "雄安新区", "", "创新和完善市场化生态保护和治理机制、资源环境价格机制、多样化生态补偿机制，推行生态环境损害赔偿和企业环境风险评级等制度", .duty⟩
theorem rule_c3cbbfd622d8_50 (e : Evidence) :
    review check_c3cbbfd622d8_50 e = outcome check_c3cbbfd622d8_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_50.context = .yes ∧ e.party check_c3cbbfd622d8_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_50.action = .yes ∧ qualification check_c3cbbfd622d8_50 e = .yes :=
  review_iff check_c3cbbfd622d8_50 e
example : tests check_c3cbbfd622d8_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第十五条（节选）　轨道快线地面、高架线路两侧各五百米范围内的防尘网、农用薄膜、反光膜、塑料大棚等轻质物体以及废品收购站、露天垃圾消纳点等场所，其所有权人或者管理人应当采取有效的加固或者掩盖措施，加强日常巡查维护，及时清理散落物料，防止危害运营安全。
适用语境与履行义务
-/
def check_0c61d0d66c1f_15 : Rule :=
  ⟨"轨道快线地面、高架线路两侧各五百米范围内的防尘网、农用薄膜、反光膜、塑料大棚等轻质物体以及废品收购站、露天垃圾消纳点等场所", "其所有权人或者管理人", "", "采取有效的加固或者掩盖措施，加强日常巡查维护，及时清理散落物料，防止危害运营安全", .duty⟩
theorem rule_0c61d0d66c1f_15 (e : Evidence) :
    review check_0c61d0d66c1f_15 e = outcome check_0c61d0d66c1f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c61d0d66c1f_15.context = .yes ∧ e.party check_0c61d0d66c1f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c61d0d66c1f_15.action = .yes ∧ qualification check_0c61d0d66c1f_15 e = .yes :=
  review_iff check_0c61d0d66c1f_15 e
example : tests check_0c61d0d66c1f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
