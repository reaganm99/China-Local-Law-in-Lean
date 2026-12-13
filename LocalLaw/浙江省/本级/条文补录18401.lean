import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第二十条（节选）　县（市、区）、乡镇人民政府应当根据乡村资源禀赋、人口结构、土地利用、产业发展、生态保护和历史文化等因素，
首项明确行为的履行义务
-/
def check_5ed8b659626d_20 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市、区）、乡镇人民政府", "", "根据乡村资源禀赋、人口结构、土地利用、产业发展、生态保护和历史文化等因素", .duty⟩
theorem rule_5ed8b659626d_20 (e : Evidence) :
    review check_5ed8b659626d_20 e = outcome check_5ed8b659626d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ed8b659626d_20.context = .yes ∧ e.party check_5ed8b659626d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ed8b659626d_20.action = .yes ∧ qualification check_5ed8b659626d_20 e = .yes :=
  review_iff check_5ed8b659626d_20 e
example : tests check_5ed8b659626d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十七条（节选）　县级以上人民政府交通运输主管部门、公安机关交通管理部门应当建立联合执法工作机制，
首项明确行为的履行义务
-/
def check_d18ec3078464_37 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府交通运输主管部门、公安机关交通管理部门", "", "建立联合执法工作机制", .duty⟩
theorem rule_d18ec3078464_37 (e : Evidence) :
    review check_d18ec3078464_37 e = outcome check_d18ec3078464_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d18ec3078464_37.context = .yes ∧ e.party check_d18ec3078464_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d18ec3078464_37.action = .yes ∧ qualification check_d18ec3078464_37 e = .yes :=
  review_iff check_d18ec3078464_37 e
example : tests check_d18ec3078464_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第六条（节选）　农村集体经济组织、村民委员会应当配合各级人民政府及有关部门并督促、指导农业生产经营者，
首项明确行为的履行义务
-/
def check_25fcea670052_6 : Rule :=
  ⟨"本条适用范围与共同条件", "农村集体经济组织、村民委员会", "", "配合各级人民政府及有关部门并督促、指导农业生产经营者", .duty⟩
theorem rule_25fcea670052_6 (e : Evidence) :
    review check_25fcea670052_6 e = outcome check_25fcea670052_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_25fcea670052_6.context = .yes ∧ e.party check_25fcea670052_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25fcea670052_6.action = .yes ∧ qualification check_25fcea670052_6 e = .yes :=
  review_iff check_25fcea670052_6 e
example : tests check_25fcea670052_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十三条（节选）　通过公路从省外调入动物、动物产品的，经营者应当按照备案的指定通道进入本省，
首项明确行为的履行义务
-/
def check_9948e00ffb02_23 : Rule :=
  ⟨"通过公路从省外调入动物、动物产品的", "经营者", "", "按照备案的指定通道进入本省", .duty⟩
theorem rule_9948e00ffb02_23 (e : Evidence) :
    review check_9948e00ffb02_23 e = outcome check_9948e00ffb02_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9948e00ffb02_23.context = .yes ∧ e.party check_9948e00ffb02_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9948e00ffb02_23.action = .yes ∧ qualification check_9948e00ffb02_23 e = .yes :=
  review_iff check_9948e00ffb02_23 e
example : tests check_9948e00ffb02_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第九条（节选）　人力资源社会保障主管部门或者劳动保障监察机构中实施劳动保障监察的人员（以下称劳动保障监察员）应当熟悉劳动保障法律、法规、规章和监察业务，
首项明确行为的履行义务
-/
def check_6dd90267e2bc_9 : Rule :=
  ⟨"人力资源社会保障主管部门或者劳动保障监察机构中实施劳动保障监察的人员（以下称劳动保障监察员）", "本分句依上下文确定的适用主体", "", "熟悉劳动保障法律、法规、规章和监察业务", .duty⟩
theorem rule_6dd90267e2bc_9 (e : Evidence) :
    review check_6dd90267e2bc_9 e = outcome check_6dd90267e2bc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd90267e2bc_9.context = .yes ∧ e.party check_6dd90267e2bc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd90267e2bc_9.action = .yes ∧ qualification check_6dd90267e2bc_9 e = .yes :=
  review_iff check_6dd90267e2bc_9 e
example : tests check_6dd90267e2bc_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十四条（节选）　地下空间的开发和利用应当遵循整体规划、综合开发、分层利用、互联互通的原则，
首项明确行为的履行义务
-/
def check_60cad60d0f0b_34 : Rule :=
  ⟨"地下空间的开发和利用", "本分句依上下文确定的适用主体", "", "遵循整体规划、综合开发、分层利用、互联互通的原则", .duty⟩
theorem rule_60cad60d0f0b_34 (e : Evidence) :
    review check_60cad60d0f0b_34 e = outcome check_60cad60d0f0b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_60cad60d0f0b_34.context = .yes ∧ e.party check_60cad60d0f0b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60cad60d0f0b_34.action = .yes ∧ qualification check_60cad60d0f0b_34 e = .yes :=
  review_iff check_60cad60d0f0b_34 e
example : tests check_60cad60d0f0b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十六条（节选）　省有关部门应当与长三角区域省、直辖市以及其他相邻省相关部门建立沟通协调机制，
首项明确行为的履行义务
-/
def check_54f0da2e9810_46 : Rule :=
  ⟨"本条适用范围与共同条件", "省有关部门", "", "与长三角区域省、直辖市以及其他相邻省相关部门建立沟通协调机制", .duty⟩
theorem rule_54f0da2e9810_46 (e : Evidence) :
    review check_54f0da2e9810_46 e = outcome check_54f0da2e9810_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f0da2e9810_46.context = .yes ∧ e.party check_54f0da2e9810_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f0da2e9810_46.action = .yes ∧ qualification check_54f0da2e9810_46 e = .yes :=
  review_iff check_54f0da2e9810_46 e
example : tests check_54f0da2e9810_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十七条（节选）　工会发现企业违章指挥、强令工人冒险作业，或者生产过程中发现明显重大事故隐患和职业危害，有权提出解决的建议，
首项明确行为的行使权利
-/
def check_685ed0246023_17 : Rule :=
  ⟨"工会发现企业违章指挥、强令工人冒险作业，或者生产过程中发现明显重大事故隐患和职业危害，", "本分句依上下文确定的适用主体", "", "提出解决的建议", .right⟩
theorem rule_685ed0246023_17 (e : Evidence) :
    review check_685ed0246023_17 e = outcome check_685ed0246023_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_685ed0246023_17.context = .yes ∧ e.party check_685ed0246023_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685ed0246023_17.action = .yes ∧ qualification check_685ed0246023_17 e = .yes :=
  review_iff check_685ed0246023_17 e
example : tests check_685ed0246023_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十九条（节选）　工会应当协助企业加强对职工的劳动安全卫生知识的培训，
首项明确行为的履行义务
-/
def check_685ed0246023_19 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "协助企业加强对职工的劳动安全卫生知识的培训", .duty⟩
theorem rule_685ed0246023_19 (e : Evidence) :
    review check_685ed0246023_19 e = outcome check_685ed0246023_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_685ed0246023_19.context = .yes ∧ e.party check_685ed0246023_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685ed0246023_19.action = .yes ∧ qualification check_685ed0246023_19 e = .yes :=
  review_iff check_685ed0246023_19 e
example : tests check_685ed0246023_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第三十一条（节选）　对侵害老年人合法权益的行为，任何组织和个人都有权制止、检举和控告，
首项明确行为的行使权利
-/
def check_a606f180ae58_31 : Rule :=
  ⟨"对侵害老年人合法权益的行为，任何组织和个人都", "本分句依上下文确定的适用主体", "", "制止、检举和控告", .right⟩
theorem rule_a606f180ae58_31 (e : Evidence) :
    review check_a606f180ae58_31 e = outcome check_a606f180ae58_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a606f180ae58_31.context = .yes ∧ e.party check_a606f180ae58_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a606f180ae58_31.action = .yes ∧ qualification check_a606f180ae58_31 e = .yes :=
  review_iff check_a606f180ae58_31 e
example : tests check_a606f180ae58_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八条（节选）　上道路行驶的机动车应当悬挂公安机关交通管理部门核发的机动车号牌，
首项明确行为的履行义务
-/
def check_8466f6c8c5a3_8 : Rule :=
  ⟨"上道路行驶的机动车", "本分句依上下文确定的适用主体", "", "悬挂公安机关交通管理部门核发的机动车号牌", .duty⟩
theorem rule_8466f6c8c5a3_8 (e : Evidence) :
    review check_8466f6c8c5a3_8 e = outcome check_8466f6c8c5a3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_8.context = .yes ∧ e.party check_8466f6c8c5a3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_8.action = .yes ∧ qualification check_8466f6c8c5a3_8 e = .yes :=
  review_iff check_8466f6c8c5a3_8 e
example : tests check_8466f6c8c5a3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第十二条（节选）　学校、幼儿园用于接送学生或者学龄前儿童的客车，应当符合省公安机关交通管理部门、省交通行政管理部门和省教育行政管理部门规定的车辆标准，
首项明确行为的履行义务
-/
def check_8466f6c8c5a3_12 : Rule :=
  ⟨"学校、幼儿园用于接送学生或者学龄前儿童的客车，", "本分句依上下文确定的适用主体", "", "符合省公安机关交通管理部门、省交通行政管理部门和省教育行政管理部门规定的车辆标准", .duty⟩
theorem rule_8466f6c8c5a3_12 (e : Evidence) :
    review check_8466f6c8c5a3_12 e = outcome check_8466f6c8c5a3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_12.context = .yes ∧ e.party check_8466f6c8c5a3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_12.action = .yes ∧ qualification check_8466f6c8c5a3_12 e = .yes :=
  review_iff check_8466f6c8c5a3_12 e
example : tests check_8466f6c8c5a3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十三条（节选）　当事人依照规定自行协商处理的未造成人身伤亡的交通事故或者仅造成自身车辆损失的单方交通事故，物损价值在三千元以下的，当事人可以直接向保险公司报告和申请定损，
首项明确行为的选择办理
-/
def check_8466f6c8c5a3_63 : Rule :=
  ⟨"当事人依照规定自行协商处理的未造成人身伤亡的交通事故或者仅造成自身车辆损失的单方交通事故，物损价值在三千元以下的", "当事人", "直接", "向保险公司报告和申请定损", .choice⟩
theorem rule_8466f6c8c5a3_63 (e : Evidence) :
    review check_8466f6c8c5a3_63 e = outcome check_8466f6c8c5a3_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_63.context = .yes ∧ e.party check_8466f6c8c5a3_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_63.action = .yes ∧ qualification check_8466f6c8c5a3_63 e = .yes :=
  review_iff check_8466f6c8c5a3_63 e
example : tests check_8466f6c8c5a3_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十九条（节选）　省文物行政部门应当组织力量，
首项明确行为的履行义务
-/
def check_50e39c7537f2_29 : Rule :=
  ⟨"本条适用范围与共同条件", "省文物行政部门", "", "组织力量", .duty⟩
theorem rule_50e39c7537f2_29 (e : Evidence) :
    review check_50e39c7537f2_29 e = outcome check_50e39c7537f2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39c7537f2_29.context = .yes ∧ e.party check_50e39c7537f2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39c7537f2_29.action = .yes ∧ qualification check_50e39c7537f2_29 e = .yes :=
  review_iff check_50e39c7537f2_29 e
example : tests check_50e39c7537f2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十四条（节选）　经营、加工松科植物及其制品的单位和个人，应当健全检验检测和内部管理制度，
首项明确行为的履行义务
-/
def check_8c7969bfd8c5_14 : Rule :=
  ⟨"经营、加工松科植物及其制品的单位和个人，", "本分句依上下文确定的适用主体", "", "健全检验检测和内部管理制度", .duty⟩
theorem rule_8c7969bfd8c5_14 (e : Evidence) :
    review check_8c7969bfd8c5_14 e = outcome check_8c7969bfd8c5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c7969bfd8c5_14.context = .yes ∧ e.party check_8c7969bfd8c5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c7969bfd8c5_14.action = .yes ∧ qualification check_8c7969bfd8c5_14 e = .yes :=
  review_iff check_8c7969bfd8c5_14 e
example : tests check_8c7969bfd8c5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十一条（节选）　县级以上人民政府应当将森林消防基础设施建设列入国民经济与社会发展规划，
首项明确行为的履行义务
-/
def check_d5c92af4539d_31 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将森林消防基础设施建设列入国民经济与社会发展规划", .duty⟩
theorem rule_d5c92af4539d_31 (e : Evidence) :
    review check_d5c92af4539d_31 e = outcome check_d5c92af4539d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c92af4539d_31.context = .yes ∧ e.party check_d5c92af4539d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c92af4539d_31.action = .yes ∧ qualification check_d5c92af4539d_31 e = .yes :=
  review_iff check_d5c92af4539d_31 e
example : tests check_d5c92af4539d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十五条（节选）　同等申请条件下，银行业金融机构对不同所有制市场主体的贷款利率、贷款条件应当保持一致，
首项明确行为的履行义务
-/
def check_e1daa62f07b2_15 : Rule :=
  ⟨"同等申请条件下，银行业金融机构对不同所有制市场主体的贷款利率、贷款条件", "本分句依上下文确定的适用主体", "", "保持一致", .duty⟩
theorem rule_e1daa62f07b2_15 (e : Evidence) :
    review check_e1daa62f07b2_15 e = outcome check_e1daa62f07b2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1daa62f07b2_15.context = .yes ∧ e.party check_e1daa62f07b2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1daa62f07b2_15.action = .yes ∧ qualification check_e1daa62f07b2_15 e = .yes :=
  review_iff check_e1daa62f07b2_15 e
example : tests check_e1daa62f07b2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第二十二条（节选）　在不控制涉案船舶可能造成证据损毁或者难以取得的情况下，经县级以上公安边防部门主要负责人批准，可以依法扣押涉案船舶实施取证，
首项明确行为的选择办理
-/
def check_2a1744aeb26f_22 : Rule :=
  ⟨"在不控制涉案船舶可能造成证据损毁或者难以取得的情况下，经县级以上公安边防部门主要负责人批准，", "本分句依上下文确定的适用主体", "依法", "扣押涉案船舶实施取证", .choice⟩
theorem rule_2a1744aeb26f_22 (e : Evidence) :
    review check_2a1744aeb26f_22 e = outcome check_2a1744aeb26f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a1744aeb26f_22.context = .yes ∧ e.party check_2a1744aeb26f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a1744aeb26f_22.action = .yes ∧ qualification check_2a1744aeb26f_22 e = .yes :=
  review_iff check_2a1744aeb26f_22 e
example : tests check_2a1744aeb26f_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十四条（节选）　渔业生产者应当保证渔业船舶的设施和卫生符合保障水产品质量安全的要求，
首项明确行为的履行义务
-/
def check_1ff1733f35b3_34 : Rule :=
  ⟨"渔业生产者", "本分句依上下文确定的适用主体", "", "保证渔业船舶的设施和卫生符合保障水产品质量安全的要求", .duty⟩
theorem rule_1ff1733f35b3_34 (e : Evidence) :
    review check_1ff1733f35b3_34 e = outcome check_1ff1733f35b3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff1733f35b3_34.context = .yes ∧ e.party check_1ff1733f35b3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff1733f35b3_34.action = .yes ∧ qualification check_1ff1733f35b3_34 e = .yes :=
  review_iff check_1ff1733f35b3_34 e
example : tests check_1ff1733f35b3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第二十三条（节选）　省和设区的市人民政府禁毒委员会应当加强科技禁毒能力建设，
首项明确行为的履行义务
-/
def check_45cded9256a2_23 : Rule :=
  ⟨"本条适用范围与共同条件", "省和设区的市人民政府禁毒委员会", "", "加强科技禁毒能力建设", .duty⟩
theorem rule_45cded9256a2_23 (e : Evidence) :
    review check_45cded9256a2_23 e = outcome check_45cded9256a2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_23.context = .yes ∧ e.party check_45cded9256a2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_23.action = .yes ∧ qualification check_45cded9256a2_23 e = .yes :=
  review_iff check_45cded9256a2_23 e
example : tests check_45cded9256a2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十二条（节选）　对以自伤、自残等方式逃避强制隔离戒毒的人员，强制隔离戒毒场所或者戒毒医疗机构应当采取保护性约束等措施，
首项明确行为的履行义务
-/
def check_45cded9256a2_32 : Rule :=
  ⟨"对以自伤、自残等方式逃避强制隔离戒毒的人员", "强制隔离戒毒场所或者戒毒医疗机构", "", "采取保护性约束等措施", .duty⟩
theorem rule_45cded9256a2_32 (e : Evidence) :
    review check_45cded9256a2_32 e = outcome check_45cded9256a2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_32.context = .yes ∧ e.party check_45cded9256a2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_32.action = .yes ∧ qualification check_45cded9256a2_32 e = .yes :=
  review_iff check_45cded9256a2_32 e
example : tests check_45cded9256a2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第三十五条（节选）　省人民政府应当建立和完善高效、协同、开放的科学技术研究开发体系，
首项明确行为的履行义务
-/
def check_84498656d85e_35 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "建立和完善高效、协同、开放的科学技术研究开发体系", .duty⟩
theorem rule_84498656d85e_35 (e : Evidence) :
    review check_84498656d85e_35 e = outcome check_84498656d85e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_84498656d85e_35.context = .yes ∧ e.party check_84498656d85e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84498656d85e_35.action = .yes ∧ qualification check_84498656d85e_35 e = .yes :=
  review_iff check_84498656d85e_35 e
example : tests check_84498656d85e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十三条（节选）　道路危险货物运输经营者应当加强安全生产管理，
首项明确行为的履行义务
-/
def check_d5b278273081_33 : Rule :=
  ⟨"本条适用范围与共同条件", "道路危险货物运输经营者", "", "加强安全生产管理", .duty⟩
theorem rule_d5b278273081_33 (e : Evidence) :
    review check_d5b278273081_33 e = outcome check_d5b278273081_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5b278273081_33.context = .yes ∧ e.party check_d5b278273081_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5b278273081_33.action = .yes ∧ qualification check_d5b278273081_33 e = .yes :=
  review_iff check_d5b278273081_33 e
example : tests check_d5b278273081_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
