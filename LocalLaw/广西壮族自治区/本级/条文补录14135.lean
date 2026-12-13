import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十二条（节选）　骨灰可以安置在骨灰堂或者公墓。
适用语境与选择办理
-/
def check_357a4e09601b_12 : Rule :=
  ⟨"骨灰", "骨灰", "", "安置在骨灰堂或者公墓", .choice⟩
theorem rule_357a4e09601b_12 (e : Evidence) :
    review check_357a4e09601b_12 e = outcome check_357a4e09601b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_357a4e09601b_12.context = .yes ∧ e.party check_357a4e09601b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_357a4e09601b_12.action = .yes ∧ qualification check_357a4e09601b_12 e = .yes :=
  review_iff check_357a4e09601b_12 e
example : tests check_357a4e09601b_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十条（节选）　农村公益性墓地不得从事经营性活动。
适用语境与禁止行为
-/
def check_357a4e09601b_20 : Rule :=
  ⟨"农村公益性墓地", "农村公益性墓地", "", "从事经营性活动", .ban⟩
theorem rule_357a4e09601b_20 (e : Evidence) :
    review check_357a4e09601b_20 e = outcome check_357a4e09601b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_357a4e09601b_20.context = .yes ∧ e.party check_357a4e09601b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_357a4e09601b_20.action = .yes ∧ qualification check_357a4e09601b_20 e = .yes :=
  review_iff check_357a4e09601b_20 e
example : tests check_357a4e09601b_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第八条（节选）　市、县人民政府城乡规划主管部门和镇人民政府编制的城市、镇详细规划，其建筑物的布局、形状、朝向、采光、通风、密度、高度和绿化等应当符合能源利用和民用建筑节能标准的要求。
适用语境与履行义务
-/
def check_bc71b5b9cbe7_8 : Rule :=
  ⟨"市、县人民政府城乡规划主管部门和镇人民政府编制的城市、镇详细规划", "其建筑物的布局、形状、朝向、采光、通风、密度、高度和绿化等", "", "符合能源利用和民用建筑节能标准的要求", .duty⟩
theorem rule_bc71b5b9cbe7_8 (e : Evidence) :
    review check_bc71b5b9cbe7_8 e = outcome check_bc71b5b9cbe7_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc71b5b9cbe7_8.context = .yes ∧ e.party check_bc71b5b9cbe7_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc71b5b9cbe7_8.action = .yes ∧ qualification check_bc71b5b9cbe7_8 e = .yes :=
  review_iff check_bc71b5b9cbe7_8 e
example : tests check_bc71b5b9cbe7_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十二条（节选）　工程施工应当符合民用建筑节能强制性标准。
适用语境与履行义务
-/
def check_bc71b5b9cbe7_12 : Rule :=
  ⟨"工程施工", "工程施工", "", "符合民用建筑节能强制性标准", .duty⟩
theorem rule_bc71b5b9cbe7_12 (e : Evidence) :
    review check_bc71b5b9cbe7_12 e = outcome check_bc71b5b9cbe7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc71b5b9cbe7_12.context = .yes ∧ e.party check_bc71b5b9cbe7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc71b5b9cbe7_12.action = .yes ∧ qualification check_bc71b5b9cbe7_12 e = .yes :=
  review_iff check_bc71b5b9cbe7_12 e
example : tests check_bc71b5b9cbe7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十八条（节选）　既有建筑的节能改造应当坚持统筹安排、节能环保、经济适用、技术可行、保障安全的原则，与城市基础设施改造、旧城改造、城中村改造、小区综合改造相结合同步实施。
适用语境与履行义务
-/
def check_bc71b5b9cbe7_18 : Rule :=
  ⟨"既有建筑的节能改造", "既有建筑的节能改造", "", "坚持统筹安排、节能环保、经济适用、技术可行、保障安全的原则，与城市基础设施改造、旧城改造、城中村改造、小区综合改造相结合同步实施", .duty⟩
theorem rule_bc71b5b9cbe7_18 (e : Evidence) :
    review check_bc71b5b9cbe7_18 e = outcome check_bc71b5b9cbe7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc71b5b9cbe7_18.context = .yes ∧ e.party check_bc71b5b9cbe7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc71b5b9cbe7_18.action = .yes ∧ qualification check_bc71b5b9cbe7_18 e = .yes :=
  review_iff check_bc71b5b9cbe7_18 e
example : tests check_bc71b5b9cbe7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十三条（节选）　国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当保证节能监测系统正常运行，并与县级以上人民政府住房城乡建设主管部门的节能监测系统联网，实时传输分项能耗数据。
适用语境与履行义务
-/
def check_bc71b5b9cbe7_23 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人或者使用权人", "国家机关办公建筑和大型公共建筑的所有权人或者使用权人", "", "保证节能监测系统正常运行，并与县级以上人民政府住房城乡建设主管部门的节能监测系统联网，实时传输分项能耗数据", .duty⟩
theorem rule_bc71b5b9cbe7_23 (e : Evidence) :
    review check_bc71b5b9cbe7_23 e = outcome check_bc71b5b9cbe7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc71b5b9cbe7_23.context = .yes ∧ e.party check_bc71b5b9cbe7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc71b5b9cbe7_23.action = .yes ∧ qualification check_bc71b5b9cbe7_23 e = .yes :=
  review_iff check_bc71b5b9cbe7_23 e
example : tests check_bc71b5b9cbe7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十四条（节选）　自治区人民政府住房城乡建设主管部门应当根据产品技术、本自治区气候条件、地质状况和经济发展水平等实际情况，制定太阳能、空气能、浅层地能等可再生能源在建筑中应用的设计、施工、验收标准或者技术导则，组织开展基础和应用技术研究，并将技术成果公开供社会使用。
适用语境与履行义务
-/
def check_bc71b5b9cbe7_34 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", "自治区人民政府住房城乡建设主管部门", "", "根据产品技术、本自治区气候条件、地质状况和经济发展水平等实际情况，制定太阳能、空气能、浅层地能等可再生能源在建筑中应用的设计、施工、验收标准或者技术导则，组织开展基础和应用技术研究，并将技术成果公开供社会使用", .duty⟩
theorem rule_bc71b5b9cbe7_34 (e : Evidence) :
    review check_bc71b5b9cbe7_34 e = outcome check_bc71b5b9cbe7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc71b5b9cbe7_34.context = .yes ∧ e.party check_bc71b5b9cbe7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc71b5b9cbe7_34.action = .yes ∧ qualification check_bc71b5b9cbe7_34 e = .yes :=
  review_iff check_bc71b5b9cbe7_34 e
example : tests check_bc71b5b9cbe7_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十五条（节选）　建设单位在进行建设项目可行性研究时，应当对太阳能、空气能、浅层地能等可再生能源利用条件进行评估。
适用语境与履行义务
-/
def check_bc71b5b9cbe7_35 : Rule :=
  ⟨"建设单位在进行建设项目可行性研究时", "建设单位在进行建设项目可行性研究时", "", "对太阳能、空气能、浅层地能等可再生能源利用条件进行评估", .duty⟩
theorem rule_bc71b5b9cbe7_35 (e : Evidence) :
    review check_bc71b5b9cbe7_35 e = outcome check_bc71b5b9cbe7_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc71b5b9cbe7_35.context = .yes ∧ e.party check_bc71b5b9cbe7_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc71b5b9cbe7_35.action = .yes ∧ qualification check_bc71b5b9cbe7_35 e = .yes :=
  review_iff check_bc71b5b9cbe7_35 e
example : tests check_bc71b5b9cbe7_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二条（节选）　在本自治区行政区域内从事气象探测、预报、服务和气象信息传播、气象灾害防御、气象科学技术研究以及气候资源开发利用等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_9444dac13ef7_2 : Rule :=
  ⟨"在本自治区行政区域内从事气象探测、预报、服务和气象信息传播、气象灾害防御、气象科学技术研究以及气候资源开发利用等活动", "在本自治区行政区域内从事气象探测、预报、服务和气象信息传播、气象灾害防御、气象科学技术研究以及气候资源开发利用等活动", "", "遵守本条例", .duty⟩
theorem rule_9444dac13ef7_2 (e : Evidence) :
    review check_9444dac13ef7_2 e = outcome check_9444dac13ef7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_2.context = .yes ∧ e.party check_9444dac13ef7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_2.action = .yes ∧ qualification check_9444dac13ef7_2 e = .yes :=
  review_iff check_9444dac13ef7_2 e
example : tests check_9444dac13ef7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第六条（节选）　气象台站的站址和基础设施应当保持长期稳定。
适用语境与履行义务
-/
def check_9444dac13ef7_6 : Rule :=
  ⟨"气象台站的站址和基础设施", "气象台站的站址和基础设施", "", "保持长期稳定", .duty⟩
theorem rule_9444dac13ef7_6 (e : Evidence) :
    review check_9444dac13ef7_6 e = outcome check_9444dac13ef7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_6.context = .yes ∧ e.party check_9444dac13ef7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_6.action = .yes ∧ qualification check_9444dac13ef7_6 e = .yes :=
  review_iff check_9444dac13ef7_6 e
example : tests check_9444dac13ef7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十三条（节选）　县级以上气象主管机构所属的气象台站应当根据当地经济和社会发展的需要，制作和发布农业气象、地球环境气象、海洋气象、火险气象等级等气象预报。
适用语境与履行义务
-/
def check_9444dac13ef7_13 : Rule :=
  ⟨"县级以上气象主管机构所属的气象台站", "县级以上气象主管机构所属的气象台站", "", "根据当地经济和社会发展的需要，制作和发布农业气象、地球环境气象、海洋气象、火险气象等级等气象预报", .duty⟩
theorem rule_9444dac13ef7_13 (e : Evidence) :
    review check_9444dac13ef7_13 e = outcome check_9444dac13ef7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_13.context = .yes ∧ e.party check_9444dac13ef7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_13.action = .yes ∧ qualification check_9444dac13ef7_13 e = .yes :=
  review_iff check_9444dac13ef7_13 e
example : tests check_9444dac13ef7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十四条（节选）　县级以上气象主管机构所属的气象台站及当地广播、电视台站和报纸应当共同保证气象预报广播、电视节目或者报纸版面的质量。
适用语境与履行义务
-/
def check_9444dac13ef7_14 : Rule :=
  ⟨"县级以上气象主管机构所属的气象台站及当地广播、电视台站和报纸", "县级以上气象主管机构所属的气象台站及当地广播、电视台站和报纸", "", "共同保证气象预报广播、电视节目或者报纸版面的质量", .duty⟩
theorem rule_9444dac13ef7_14 (e : Evidence) :
    review check_9444dac13ef7_14 e = outcome check_9444dac13ef7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_14.context = .yes ∧ e.party check_9444dac13ef7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_14.action = .yes ∧ qualification check_9444dac13ef7_14 e = .yes :=
  review_iff check_9444dac13ef7_14 e
example : tests check_9444dac13ef7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十八条（节选）　县级以上气象主管机构应当组织对重大灾害性天气的监测、预报工作，及时提出气象灾害防御措施，并依照标准确认气象灾害类型，评估重大气象灾害。
适用语境与履行义务
-/
def check_9444dac13ef7_18 : Rule :=
  ⟨"县级以上气象主管机构", "县级以上气象主管机构", "", "组织对重大灾害性天气的监测、预报工作，及时提出气象灾害防御措施，并依照标准确认气象灾害类型，评估重大气象灾害", .duty⟩
theorem rule_9444dac13ef7_18 (e : Evidence) :
    review check_9444dac13ef7_18 e = outcome check_9444dac13ef7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_18.context = .yes ∧ e.party check_9444dac13ef7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_18.action = .yes ∧ qualification check_9444dac13ef7_18 e = .yes :=
  review_iff check_9444dac13ef7_18 e
example : tests check_9444dac13ef7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十七条（节选）　具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时，应当使用符合国家气象技术标准的气象资料。
适用语境与履行义务
-/
def check_9444dac13ef7_27 : Rule :=
  ⟨"具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时", "具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时", "", "使用符合国家气象技术标准的气象资料", .duty⟩
theorem rule_9444dac13ef7_27 (e : Evidence) :
    review check_9444dac13ef7_27 e = outcome check_9444dac13ef7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_27.context = .yes ∧ e.party check_9444dac13ef7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_27.action = .yes ∧ qualification check_9444dac13ef7_27 e = .yes :=
  review_iff check_9444dac13ef7_27 e
example : tests check_9444dac13ef7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第六条（节选）　教育、气象等有关部门和单位应当对学校开展的气象灾害防御教育进行指导和监督。
适用语境与履行义务
-/
def check_9f0c7729a1d4_6 : Rule :=
  ⟨"教育、气象等有关部门和单位", "教育、气象等有关部门和单位", "", "对学校开展的气象灾害防御教育进行指导和监督", .duty⟩
theorem rule_9f0c7729a1d4_6 (e : Evidence) :
    review check_9f0c7729a1d4_6 e = outcome check_9f0c7729a1d4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_6.context = .yes ∧ e.party check_9f0c7729a1d4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_6.action = .yes ∧ qualification check_9f0c7729a1d4_6 e = .yes :=
  review_iff check_9f0c7729a1d4_6 e
example : tests check_9f0c7729a1d4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第八条（节选）　县级以上人民政府应当组织气象主管机构和有关部门，开展本行政区域内的气象灾害普查，编制气象灾害防御规划并组织实施。
适用语境与履行义务
-/
def check_9f0c7729a1d4_8 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织气象主管机构和有关部门，开展本行政区域内的气象灾害普查，编制气象灾害防御规划并组织实施", .duty⟩
theorem rule_9f0c7729a1d4_8 (e : Evidence) :
    review check_9f0c7729a1d4_8 e = outcome check_9f0c7729a1d4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_8.context = .yes ∧ e.party check_9f0c7729a1d4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_8.action = .yes ∧ qualification check_9f0c7729a1d4_8 e = .yes :=
  review_iff check_9f0c7729a1d4_8 e
example : tests check_9f0c7729a1d4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第九条（节选）　县级以上人民政府应当组织气象主管机构和有关部门，开展农业、林业、生态环境、交通运输、旅游、海洋、能源、城市管理等重点行业领域气象灾害风险评估，建立健全精密监测及精准预报体系，提升重点行业领域气象灾害应对能力。
适用语境与履行义务
-/
def check_9f0c7729a1d4_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织气象主管机构和有关部门，开展农业、林业、生态环境、交通运输、旅游、海洋、能源、城市管理等重点行业领域气象灾害风险评估，建立健全精密监测及精准预报体系，提升重点行业领域气象灾害应对能力", .duty⟩
theorem rule_9f0c7729a1d4_9 (e : Evidence) :
    review check_9f0c7729a1d4_9 e = outcome check_9f0c7729a1d4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_9.context = .yes ∧ e.party check_9f0c7729a1d4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_9.action = .yes ∧ qualification check_9f0c7729a1d4_9 e = .yes :=
  review_iff check_9f0c7729a1d4_9 e
example : tests check_9f0c7729a1d4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十五条（节选）　县级以上气象主管机构和有关部门应当加强对气象灾害防御重点单位的指导、服务和监督。
适用语境与履行义务
-/
def check_9f0c7729a1d4_15 : Rule :=
  ⟨"县级以上气象主管机构和有关部门", "县级以上气象主管机构和有关部门", "", "加强对气象灾害防御重点单位的指导、服务和监督", .duty⟩
theorem rule_9f0c7729a1d4_15 (e : Evidence) :
    review check_9f0c7729a1d4_15 e = outcome check_9f0c7729a1d4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_15.context = .yes ∧ e.party check_9f0c7729a1d4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_15.action = .yes ∧ qualification check_9f0c7729a1d4_15 e = .yes :=
  review_iff check_9f0c7729a1d4_15 e
example : tests check_9f0c7729a1d4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十一条（节选）　水利工程建设项目法人将水利工程移交给水利工程管理单位时，应当同时移交该工程权属证书和全部档案资料。
适用语境与履行义务
-/
def check_2a70b631d5a6_11 : Rule :=
  ⟨"水利工程建设项目法人将水利工程移交给水利工程管理单位时", "水利工程建设项目法人将水利工程移交给水利工程管理单位时", "", "同时移交该工程权属证书和全部档案资料", .duty⟩
theorem rule_2a70b631d5a6_11 (e : Evidence) :
    review check_2a70b631d5a6_11 e = outcome check_2a70b631d5a6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_11.context = .yes ∧ e.party check_2a70b631d5a6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_11.action = .yes ∧ qualification check_2a70b631d5a6_11 e = .yes :=
  review_iff check_2a70b631d5a6_11 e
example : tests check_2a70b631d5a6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十二条（节选）　水利工程管理范围内的征地、拆迁、安置补偿等费用应当纳入工程建设概算。
适用语境与履行义务
-/
def check_2a70b631d5a6_12 : Rule :=
  ⟨"水利工程管理范围内的征地、拆迁、安置补偿等费用", "水利工程管理范围内的征地、拆迁、安置补偿等费用", "", "纳入工程建设概算", .duty⟩
theorem rule_2a70b631d5a6_12 (e : Evidence) :
    review check_2a70b631d5a6_12 e = outcome check_2a70b631d5a6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_12.context = .yes ∧ e.party check_2a70b631d5a6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_12.action = .yes ∧ qualification check_2a70b631d5a6_12 e = .yes :=
  review_iff check_2a70b631d5a6_12 e
example : tests check_2a70b631d5a6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十六条（节选）　经营性水利工程，供水价格要按照补偿成本、合理收益、节约用水、公平负担的原则核定，对农业用水和非农业用水应当区别对待，分类定价。
适用语境与履行义务
-/
def check_2a70b631d5a6_16 : Rule :=
  ⟨"经营性水利工程，供水价格要按照补偿成本、合理收益、节约用水、公平负担的原则核定", "对农业用水和非农业用水", "", "区别对待，分类定价", .duty⟩
theorem rule_2a70b631d5a6_16 (e : Evidence) :
    review check_2a70b631d5a6_16 e = outcome check_2a70b631d5a6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_16.context = .yes ∧ e.party check_2a70b631d5a6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_16.action = .yes ∧ qualification check_2a70b631d5a6_16 e = .yes :=
  review_iff check_2a70b631d5a6_16 e
example : tests check_2a70b631d5a6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十条（节选）　水利工程管理单位应当建立健全管理制度，并按照有关技术标准对水利工程进行安全监测管理。
适用语境与履行义务
-/
def check_2a70b631d5a6_20 : Rule :=
  ⟨"水利工程管理单位", "水利工程管理单位", "", "建立健全管理制度，并按照有关技术标准对水利工程进行安全监测管理", .duty⟩
theorem rule_2a70b631d5a6_20 (e : Evidence) :
    review check_2a70b631d5a6_20 e = outcome check_2a70b631d5a6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_20.context = .yes ∧ e.party check_2a70b631d5a6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_20.action = .yes ∧ qualification check_2a70b631d5a6_20 e = .yes :=
  review_iff check_2a70b631d5a6_20 e
example : tests check_2a70b631d5a6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十七条（节选）　水利工程管理范围内的土地，由县级以上人民政府确权发证，设立界桩，任何单位和个人不得侵占。
适用语境与禁止行为
-/
def check_2a70b631d5a6_27 : Rule :=
  ⟨"水利工程管理范围内的土地，由县级以上人民政府确权发证，设立界桩", "任何单位和个人", "", "侵占", .ban⟩
theorem rule_2a70b631d5a6_27 (e : Evidence) :
    review check_2a70b631d5a6_27 e = outcome check_2a70b631d5a6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_27.context = .yes ∧ e.party check_2a70b631d5a6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_27.action = .yes ∧ qualification check_2a70b631d5a6_27 e = .yes :=
  review_iff check_2a70b631d5a6_27 e
example : tests check_2a70b631d5a6_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第四条（节选）　从事水文活动的其他单位，应当接受自治区水文机构的行业管理。
适用语境与履行义务
-/
def check_11b53b821def_4 : Rule :=
  ⟨"从事水文活动的其他单位", "从事水文活动的其他单位", "", "接受自治区水文机构的行业管理", .duty⟩
theorem rule_11b53b821def_4 (e : Evidence) :
    review check_11b53b821def_4 e = outcome check_11b53b821def_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_4.context = .yes ∧ e.party check_11b53b821def_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_4.action = .yes ∧ qualification check_11b53b821def_4 e = .yes :=
  review_iff check_11b53b821def_4 e
example : tests check_11b53b821def_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第九条（节选）　自治区水文机构应当根据自治区水文事业发展规划以及国家有关技术标准、规范和规程，组织编制水文专业规划，报自治区人民政府批准后组织实施。
适用语境与履行义务
-/
def check_11b53b821def_9 : Rule :=
  ⟨"自治区水文机构", "自治区水文机构", "", "根据自治区水文事业发展规划以及国家有关技术标准、规范和规程，组织编制水文专业规划，报自治区人民政府批准后组织实施", .duty⟩
theorem rule_11b53b821def_9 (e : Evidence) :
    review check_11b53b821def_9 e = outcome check_11b53b821def_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_9.context = .yes ∧ e.party check_11b53b821def_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_9.action = .yes ∧ qualification check_11b53b821def_9 e = .yes :=
  review_iff check_11b53b821def_9 e
example : tests check_11b53b821def_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十一条（节选）　在自治区范围内对流域水资源管理和防灾减灾有重大作用的国家重要水文测站、一般水文测站及其覆盖区域的专用水文测站的设立、调整和业务管理，应当遵守国家有关流域管理机构的有关规定。
适用语境与履行义务
-/
def check_11b53b821def_11 : Rule :=
  ⟨"在自治区范围内对流域水资源管理和防灾减灾有重大作用的国家重要水文测站、一般水文测站及其覆盖区域的专用水文测站的设立、调整和业务管理", "在自治区范围内对流域水资源管理和防灾减灾有重大作用的国家重要水文测站、一般水文测站及其覆盖区域的专用水文测站的设立、调整和业务管理", "", "遵守国家有关流域管理机构的有关规定", .duty⟩
theorem rule_11b53b821def_11 (e : Evidence) :
    review check_11b53b821def_11 e = outcome check_11b53b821def_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_11.context = .yes ∧ e.party check_11b53b821def_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_11.action = .yes ∧ qualification check_11b53b821def_11 e = .yes :=
  review_iff check_11b53b821def_11 e
example : tests check_11b53b821def_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十七条（节选）　水文专用技术装备应当符合国家规定的技术要求。
适用语境与履行义务
-/
def check_11b53b821def_17 : Rule :=
  ⟨"水文专用技术装备", "水文专用技术装备", "", "符合国家规定的技术要求", .duty⟩
theorem rule_11b53b821def_17 (e : Evidence) :
    review check_11b53b821def_17 e = outcome check_11b53b821def_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_17.context = .yes ∧ e.party check_11b53b821def_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_17.action = .yes ∧ qualification check_11b53b821def_17 e = .yes :=
  review_iff check_11b53b821def_17 e
example : tests check_11b53b821def_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十条（节选）　县级以上人民政府水行政主管部门应当组织水文机构对江河湖库和地下水的水质状况和纳污能力进行动态监测、评价。
适用语境与履行义务
-/
def check_11b53b821def_20 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "县级以上人民政府水行政主管部门", "", "组织水文机构对江河湖库和地下水的水质状况和纳污能力进行动态监测、评价", .duty⟩
theorem rule_11b53b821def_20 (e : Evidence) :
    review check_11b53b821def_20 e = outcome check_11b53b821def_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_20.context = .yes ∧ e.party check_11b53b821def_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_20.action = .yes ∧ qualification check_11b53b821def_20 e = .yes :=
  review_iff check_11b53b821def_20 e
example : tests check_11b53b821def_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十五条（节选）　在自治区范围内从事地表水和地下水资源、水量、水质监测的单位以及其他从事水文监测的单位，应当按照国家水文技术标准将水文监测资料整编后按时、无偿向所在地的水文机构统一汇交。
适用语境与履行义务
-/
def check_11b53b821def_25 : Rule :=
  ⟨"在自治区范围内从事地表水和地下水资源、水量、水质监测的单位以及其他从事水文监测的单位", "在自治区范围内从事地表水和地下水资源、水量、水质监测的单位以及其他从事水文监测的单位", "", "按照国家水文技术标准将水文监测资料整编后按时、无偿向所在地的水文机构统一汇交", .duty⟩
theorem rule_11b53b821def_25 (e : Evidence) :
    review check_11b53b821def_25 e = outcome check_11b53b821def_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_25.context = .yes ∧ e.party check_11b53b821def_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_25.action = .yes ∧ qualification check_11b53b821def_25 e = .yes :=
  review_iff check_11b53b821def_25 e
example : tests check_11b53b821def_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十七条（节选）　自治区水文机构应当为公众查询和获得水文监测资料提供便利。
适用语境与履行义务
-/
def check_11b53b821def_27 : Rule :=
  ⟨"自治区水文机构", "自治区水文机构", "", "为公众查询和获得水文监测资料提供便利", .duty⟩
theorem rule_11b53b821def_27 (e : Evidence) :
    review check_11b53b821def_27 e = outcome check_11b53b821def_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_27.context = .yes ∧ e.party check_11b53b821def_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_27.action = .yes ∧ qualification check_11b53b821def_27 e = .yes :=
  review_iff check_11b53b821def_27 e
example : tests check_11b53b821def_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十九条（节选）　水文监测设施设备因水毁、雷击、泥石流、风暴潮等遭受破坏的，所在地人民政府和有关主管部门应当及时组织修复，确保其正常运行。
适用语境与履行义务
-/
def check_11b53b821def_29 : Rule :=
  ⟨"水文监测设施设备因水毁、雷击、泥石流、风暴潮等遭受破坏的", "所在地人民政府和有关主管部门", "", "及时组织修复，确保其正常运行", .duty⟩
theorem rule_11b53b821def_29 (e : Evidence) :
    review check_11b53b821def_29 e = outcome check_11b53b821def_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_29.context = .yes ∧ e.party check_11b53b821def_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_29.action = .yes ∧ qualification check_11b53b821def_29 e = .yes :=
  review_iff check_11b53b821def_29 e
example : tests check_11b53b821def_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十条（节选）　水文监测环境保护范围应当向社会公布，并纳入城市规划或者村镇规划。
适用语境与履行义务
-/
def check_11b53b821def_30 : Rule :=
  ⟨"水文监测环境保护范围", "水文监测环境保护范围", "", "向社会公布，并纳入城市规划或者村镇规划", .duty⟩
theorem rule_11b53b821def_30 (e : Evidence) :
    review check_11b53b821def_30 e = outcome check_11b53b821def_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_30.context = .yes ∧ e.party check_11b53b821def_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_30.action = .yes ∧ qualification check_11b53b821def_30 e = .yes :=
  review_iff check_11b53b821def_30 e
example : tests check_11b53b821def_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十二条（节选）　在水文监测环境保护范围的河段内有影响水文监测活动的，海事部门应当协助水行政主管部门进行监管。
适用语境与履行义务
-/
def check_11b53b821def_32 : Rule :=
  ⟨"在水文监测环境保护范围的河段内有影响水文监测活动的", "海事部门", "", "协助水行政主管部门进行监管", .duty⟩
theorem rule_11b53b821def_32 (e : Evidence) :
    review check_11b53b821def_32 e = outcome check_11b53b821def_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_32.context = .yes ∧ e.party check_11b53b821def_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_32.action = .yes ∧ qualification check_11b53b821def_32 e = .yes :=
  review_iff check_11b53b821def_32 e
example : tests check_11b53b821def_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三条（节选）　水能资源的开发利用管理应当在保护生态环境的前提下，坚持统一规划、合理开发、分级管理的原则。
适用语境与履行义务
-/
def check_dcc5af0d7460_3 : Rule :=
  ⟨"水能资源的开发利用管理", "水能资源的开发利用管理", "", "在保护生态环境的前提下，坚持统一规划、合理开发、分级管理的原则", .duty⟩
theorem rule_dcc5af0d7460_3 (e : Evidence) :
    review check_dcc5af0d7460_3 e = outcome check_dcc5af0d7460_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_3.context = .yes ∧ e.party check_dcc5af0d7460_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_3.action = .yes ∧ qualification check_dcc5af0d7460_3 e = .yes :=
  review_iff check_dcc5af0d7460_3 e
example : tests check_dcc5af0d7460_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第六条（节选）　县级以上人民政府水行政主管部门应当切实履行水能资源开发利用的管理职责，加强对水能资源开发利用规划、项目建设质量和安全生产情况的监督检查，为水能资源开发利用项目业主提供业务指导和服务，受理单位和个人的投诉，及时查处违法行为。
适用语境与履行义务
-/
def check_dcc5af0d7460_6 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "县级以上人民政府水行政主管部门", "", "切实履行水能资源开发利用的管理职责，加强对水能资源开发利用规划、项目建设质量和安全生产情况的监督检查，为水能资源开发利用项目业主提供业务指导和服务，受理单位和个人的投诉，及时查处违法行为", .duty⟩
theorem rule_dcc5af0d7460_6 (e : Evidence) :
    review check_dcc5af0d7460_6 e = outcome check_dcc5af0d7460_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_6.context = .yes ∧ e.party check_dcc5af0d7460_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_6.action = .yes ∧ qualification check_dcc5af0d7460_6 e = .yes :=
  review_iff check_dcc5af0d7460_6 e
example : tests check_dcc5af0d7460_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第八条（节选）　水能资源开发利用规划应当服从流域综合规划和区域综合规划，与经济社会发展规划、城乡规划、能源发展规划、土地利用总体规划和环境保护规划相协调，与防洪、供水、灌溉、耕地保护、渔业、航运、生态用水以及水土保持等方面的需要相适应。
适用语境与履行义务
-/
def check_dcc5af0d7460_8 : Rule :=
  ⟨"水能资源开发利用规划", "水能资源开发利用规划", "", "服从流域综合规划和区域综合规划，与经济社会发展规划、城乡规划、能源发展规划、土地利用总体规划和环境保护规划相协调，与防洪、供水、灌溉、耕地保护、渔业、航运、生态用水以及水土保持等方面的需要相适应", .duty⟩
theorem rule_dcc5af0d7460_8 (e : Evidence) :
    review check_dcc5af0d7460_8 e = outcome check_dcc5af0d7460_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_8.context = .yes ∧ e.party check_dcc5af0d7460_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_8.action = .yes ∧ qualification check_dcc5af0d7460_8 e = .yes :=
  review_iff check_dcc5af0d7460_8 e
example : tests check_dcc5af0d7460_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十条（节选）　水能资源开发利用项目应当严格按照水能资源开发利用规划进行。
限定方式与履行义务
-/
def check_dcc5af0d7460_10 : Rule :=
  ⟨"水能资源开发利用项目", "水能资源开发利用项目", "严格", "按照水能资源开发利用规划进行", .duty⟩
theorem rule_dcc5af0d7460_10 (e : Evidence) :
    review check_dcc5af0d7460_10 e = outcome check_dcc5af0d7460_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_10.context = .yes ∧ e.party check_dcc5af0d7460_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_10.action = .yes ∧ qualification check_dcc5af0d7460_10 e = .yes :=
  review_iff check_dcc5af0d7460_10 e
example : tests check_dcc5af0d7460_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十二条（节选）　水能资源开发利用项目生产运行管理从业人员应当具有相关专业技术或者经过专业培训，持证上岗。
适用语境与履行义务
-/
def check_dcc5af0d7460_22 : Rule :=
  ⟨"水能资源开发利用项目生产运行管理从业人员", "水能资源开发利用项目生产运行管理从业人员", "", "具有相关专业技术或者经过专业培训，持证上岗", .duty⟩
theorem rule_dcc5af0d7460_22 (e : Evidence) :
    review check_dcc5af0d7460_22 e = outcome check_dcc5af0d7460_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_22.context = .yes ∧ e.party check_dcc5af0d7460_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_22.action = .yes ∧ qualification check_dcc5af0d7460_22 e = .yes :=
  review_iff check_dcc5af0d7460_22 e
example : tests check_dcc5af0d7460_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好水路运输管理工作。
适用语境与履行义务
-/
def check_df6a4cf76645_3 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "协助有关部门做好水路运输管理工作", .duty⟩
theorem rule_df6a4cf76645_3 (e : Evidence) :
    review check_df6a4cf76645_3 e = outcome check_df6a4cf76645_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_df6a4cf76645_3.context = .yes ∧ e.party check_df6a4cf76645_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df6a4cf76645_3.action = .yes ∧ qualification check_df6a4cf76645_3 e = .yes :=
  review_iff check_df6a4cf76645_3 e
example : tests check_df6a4cf76645_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十一条（节选）　跨汛期的工程施工，建设单位必须落实汛期安全措施。
适用语境与履行义务
-/
def check_43bbf5a33ccd_11 : Rule :=
  ⟨"跨汛期的工程施工", "建设单位", "", "落实汛期安全措施", .duty⟩
theorem rule_43bbf5a33ccd_11 (e : Evidence) :
    review check_43bbf5a33ccd_11 e = outcome check_43bbf5a33ccd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_11.context = .yes ∧ e.party check_43bbf5a33ccd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_11.action = .yes ∧ qualification check_43bbf5a33ccd_11 e = .yes :=
  review_iff check_43bbf5a33ccd_11 e
example : tests check_43bbf5a33ccd_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十二条（节选）　在河道中流放竹木或者进行水产养殖、捕捞作业，不得影响河道行洪、排涝、航运和危及水工程的安全，并服从河道主管机关的安全管理。
适用语境与禁止行为
-/
def check_43bbf5a33ccd_12 : Rule :=
  ⟨"在河道中流放竹木或者进行水产养殖、捕捞作业", "在河道中流放竹木或者进行水产养殖、捕捞作业", "", "影响河道行洪、排涝、航运和危及水工程的安全，并服从河道主管机关的安全管理", .ban⟩
theorem rule_43bbf5a33ccd_12 (e : Evidence) :
    review check_43bbf5a33ccd_12 e = outcome check_43bbf5a33ccd_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_12.context = .yes ∧ e.party check_43bbf5a33ccd_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_12.action = .yes ∧ qualification check_43bbf5a33ccd_12 e = .yes :=
  review_iff check_43bbf5a33ccd_12 e
example : tests check_43bbf5a33ccd_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十条（节选）　沿河新建、扩建、改建的建设项目，建设单位在建设项目立项或者申请建设许可时，应当将区域内与建设项目相关的河道整治项目纳入建设计划中，并与建设项目同步实施。
适用语境与履行义务
-/
def check_43bbf5a33ccd_20 : Rule :=
  ⟨"沿河新建、扩建、改建的建设项目，建设单位在建设项目立项或者申请建设许可时", "沿河新建、扩建、改建的建设项目，建设单位在建设项目立项或者申请建设许可时", "", "将区域内与建设项目相关的河道整治项目纳入建设计划中，并与建设项目同步实施", .duty⟩
theorem rule_43bbf5a33ccd_20 (e : Evidence) :
    review check_43bbf5a33ccd_20 e = outcome check_43bbf5a33ccd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_20.context = .yes ∧ e.party check_43bbf5a33ccd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_20.action = .yes ∧ qualification check_43bbf5a33ccd_20 e = .yes :=
  review_iff check_43bbf5a33ccd_20 e
example : tests check_43bbf5a33ccd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十一条（节选）　工程竣工验收时，应当对有关配套性管护基础设施一并验收，并将有关资料移交工程管理单位。
适用语境与履行义务
-/
def check_43bbf5a33ccd_21 : Rule :=
  ⟨"工程竣工验收时", "工程竣工验收时", "", "对有关配套性管护基础设施一并验收，并将有关资料移交工程管理单位", .duty⟩
theorem rule_43bbf5a33ccd_21 (e : Evidence) :
    review check_43bbf5a33ccd_21 e = outcome check_43bbf5a33ccd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_21.context = .yes ∧ e.party check_43bbf5a33ccd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_21.action = .yes ∧ qualification check_43bbf5a33ccd_21 e = .yes :=
  review_iff check_43bbf5a33ccd_21 e
example : tests check_43bbf5a33ccd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十三条（节选）　计划行政主管部门在审批利用河道岸线的建设项目时，应当事先征求河道主管机关和有关部门的意见。
适用语境与履行义务
-/
def check_43bbf5a33ccd_23 : Rule :=
  ⟨"计划行政主管部门在审批利用河道岸线的建设项目时", "计划行政主管部门在审批利用河道岸线的建设项目时", "", "事先征求河道主管机关和有关部门的意见", .duty⟩
theorem rule_43bbf5a33ccd_23 (e : Evidence) :
    review check_43bbf5a33ccd_23 e = outcome check_43bbf5a33ccd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_23.context = .yes ∧ e.party check_43bbf5a33ccd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_23.action = .yes ∧ qualification check_43bbf5a33ccd_23 e = .yes :=
  review_iff check_43bbf5a33ccd_23 e
example : tests check_43bbf5a33ccd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十七条（节选）　按照国家有关法律、法规规定设立的水利建设基金，各级人民政府应当安排一定数额用于本行政区域内的河道治理、维护和建设。
适用语境与履行义务
-/
def check_43bbf5a33ccd_27 : Rule :=
  ⟨"按照国家有关法律、法规规定设立的水利建设基金", "各级人民政府", "", "安排一定数额用于本行政区域内的河道治理、维护和建设", .duty⟩
theorem rule_43bbf5a33ccd_27 (e : Evidence) :
    review check_43bbf5a33ccd_27 e = outcome check_43bbf5a33ccd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_27.context = .yes ∧ e.party check_43bbf5a33ccd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_27.action = .yes ∧ qualification check_43bbf5a33ccd_27 e = .yes :=
  review_iff check_43bbf5a33ccd_27 e
example : tests check_43bbf5a33ccd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第四条（节选）　县级以上人民政府应当加强对本行政区域内河道采砂管理工作的领导，做好组织协调工作，及时解决河道采砂管理中的重大问题。
适用语境与履行义务
-/
def check_ef0837f3a3ad_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对本行政区域内河道采砂管理工作的领导，做好组织协调工作，及时解决河道采砂管理中的重大问题", .duty⟩
theorem rule_ef0837f3a3ad_4 (e : Evidence) :
    review check_ef0837f3a3ad_4 e = outcome check_ef0837f3a3ad_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0837f3a3ad_4.context = .yes ∧ e.party check_ef0837f3a3ad_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0837f3a3ad_4.action = .yes ∧ qualification check_ef0837f3a3ad_4 e = .yes :=
  review_iff check_ef0837f3a3ad_4 e
example : tests check_ef0837f3a3ad_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十一条（节选）　县级以上人民政府司法行政部门应当组织开展经常性的法律援助宣传教育，普及法律援助知识，提高公民依法维护自身合法权益的意识和能力。
适用语境与履行义务
-/
def check_0418f6275e43_11 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "县级以上人民政府司法行政部门", "", "组织开展经常性的法律援助宣传教育，普及法律援助知识，提高公民依法维护自身合法权益的意识和能力", .duty⟩
theorem rule_0418f6275e43_11 (e : Evidence) :
    review check_0418f6275e43_11 e = outcome check_0418f6275e43_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0418f6275e43_11.context = .yes ∧ e.party check_0418f6275e43_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0418f6275e43_11.action = .yes ∧ qualification check_0418f6275e43_11 e = .yes :=
  review_iff check_0418f6275e43_11 e
example : tests check_0418f6275e43_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四条（节选）　法治宣传教育应当健全党委领导、政府主导、人大监督、部门各负其责、社会广泛参与、人民群众为主体的领导体制和工作机制，形成大普法工作格局。
适用语境与履行义务
-/
def check_577d70d66d58_4 : Rule :=
  ⟨"法治宣传教育", "法治宣传教育", "", "健全党委领导、政府主导、人大监督、部门各负其责、社会广泛参与、人民群众为主体的领导体制和工作机制，形成大普法工作格局", .duty⟩
theorem rule_577d70d66d58_4 (e : Evidence) :
    review check_577d70d66d58_4 e = outcome check_577d70d66d58_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_577d70d66d58_4.context = .yes ∧ e.party check_577d70d66d58_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_577d70d66d58_4.action = .yes ∧ qualification check_577d70d66d58_4 e = .yes :=
  review_iff check_577d70d66d58_4 e
example : tests check_577d70d66d58_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十七条（节选）　在国家宪法日、少数民族传统节日以及其他重要节日，国家机关、人民团体、企业事业单位和其他组织应当通过多种形式集中开展宪法法律宣传教育活动。
适用语境与履行义务
-/
def check_577d70d66d58_37 : Rule :=
  ⟨"在国家宪法日、少数民族传统节日以及其他重要节日", "国家机关、人民团体、企业事业单位和其他组织", "", "通过多种形式集中开展宪法法律宣传教育活动", .duty⟩
theorem rule_577d70d66d58_37 (e : Evidence) :
    review check_577d70d66d58_37 e = outcome check_577d70d66d58_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_577d70d66d58_37.context = .yes ∧ e.party check_577d70d66d58_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_577d70d66d58_37.action = .yes ∧ qualification check_577d70d66d58_37 e = .yes :=
  review_iff check_577d70d66d58_37 e
example : tests check_577d70d66d58_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十四条（节选）　船舶、设施、民用航空器及其人员在海上获悉遇险求救信息时，应当及时与求救者联系并转发遇险求救信息。
适用语境与履行义务
-/
def check_2042e8c3318b_14 : Rule :=
  ⟨"船舶、设施、民用航空器及其人员在海上获悉遇险求救信息时", "船舶、设施、民用航空器及其人员在海上获悉遇险求救信息时", "", "及时与求救者联系并转发遇险求救信息", .duty⟩
theorem rule_2042e8c3318b_14 (e : Evidence) :
    review check_2042e8c3318b_14 e = outcome check_2042e8c3318b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_14.context = .yes ∧ e.party check_2042e8c3318b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_14.action = .yes ∧ qualification check_2042e8c3318b_14 e = .yes :=
  review_iff check_2042e8c3318b_14 e
example : tests check_2042e8c3318b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十八条（节选）　海上搜寻救助现场的船舶、设施、民用航空器应当服从现场指挥的组织协调。
适用语境与履行义务
-/
def check_2042e8c3318b_18 : Rule :=
  ⟨"海上搜寻救助现场的船舶、设施、民用航空器", "海上搜寻救助现场的船舶、设施、民用航空器", "", "服从现场指挥的组织协调", .duty⟩
theorem rule_2042e8c3318b_18 (e : Evidence) :
    review check_2042e8c3318b_18 e = outcome check_2042e8c3318b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_18.context = .yes ∧ e.party check_2042e8c3318b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_18.action = .yes ∧ qualification check_2042e8c3318b_18 e = .yes :=
  review_iff check_2042e8c3318b_18 e
example : tests check_2042e8c3318b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十二条（节选）　自治区海上搜寻救助机构负责向社会发布海上搜寻救助信息，其他单位和个人不得擅自向社会发布或者散布海上搜寻救助信息。
适用语境与禁止行为
-/
def check_2042e8c3318b_22 : Rule :=
  ⟨"自治区海上搜寻救助机构负责向社会发布海上搜寻救助信息", "其他单位和个人", "", "擅自向社会发布或者散布海上搜寻救助信息", .ban⟩
theorem rule_2042e8c3318b_22 (e : Evidence) :
    review check_2042e8c3318b_22 e = outcome check_2042e8c3318b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_22.context = .yes ∧ e.party check_2042e8c3318b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_22.action = .yes ∧ qualification check_2042e8c3318b_22 e = .yes :=
  review_iff check_2042e8c3318b_22 e
example : tests check_2042e8c3318b_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十四条（节选）　县（市）、乡（镇）人民政府接到海上险情信息报告或者海上搜寻救助机构的指令后，应当立即就近组织船舶、设施、人员进行搜寻救助。
适用语境与履行义务
-/
def check_2042e8c3318b_24 : Rule :=
  ⟨"县（市）、乡（镇）人民政府接到海上险情信息报告或者海上搜寻救助机构的指令后", "县（市）、乡（镇）人民政府接到海上险情信息报告或者海上搜寻救助机构的指令后", "", "立即就近组织船舶、设施、人员进行搜寻救助", .duty⟩
theorem rule_2042e8c3318b_24 (e : Evidence) :
    review check_2042e8c3318b_24 e = outcome check_2042e8c3318b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_24.context = .yes ∧ e.party check_2042e8c3318b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_24.action = .yes ∧ qualification check_2042e8c3318b_24 e = .yes :=
  review_iff check_2042e8c3318b_24 e
example : tests check_2042e8c3318b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十四条（节选）　海域使用权期限不得超过《中华人民共和国海域使用管理法》规定的最高期限。
适用语境与禁止行为
-/
def check_ed6d36e39005_24 : Rule :=
  ⟨"海域使用权期限", "海域使用权期限", "", "超过《中华人民共和国海域使用管理法》规定的最高期限", .ban⟩
theorem rule_ed6d36e39005_24 (e : Evidence) :
    review check_ed6d36e39005_24 e = outcome check_ed6d36e39005_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6d36e39005_24.context = .yes ∧ e.party check_ed6d36e39005_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6d36e39005_24.action = .yes ∧ qualification check_ed6d36e39005_24 e = .yes :=
  review_iff check_ed6d36e39005_24 e
example : tests check_ed6d36e39005_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第六条（节选）　自治区人民政府海洋行政主管部门应当会同环境保护等行政主管部门，根据国家海洋环境保护规划和重点海域区域性海洋环境保护规划、自治区海洋功能区划，编制自治区海洋环境保护规划，报自治区人民政府批准和公布后实施。
适用语境与履行义务
-/
def check_14f0bb271a82_6 : Rule :=
  ⟨"自治区人民政府海洋行政主管部门", "自治区人民政府海洋行政主管部门", "", "会同环境保护等行政主管部门，根据国家海洋环境保护规划和重点海域区域性海洋环境保护规划、自治区海洋功能区划，编制自治区海洋环境保护规划，报自治区人民政府批准和公布后实施", .duty⟩
theorem rule_14f0bb271a82_6 (e : Evidence) :
    review check_14f0bb271a82_6 e = outcome check_14f0bb271a82_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_6.context = .yes ∧ e.party check_14f0bb271a82_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_6.action = .yes ∧ qualification check_14f0bb271a82_6 e = .yes :=
  review_iff check_14f0bb271a82_6 e
example : tests check_14f0bb271a82_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十一条（节选）　人工鱼礁建设和近海人工资源增殖放流活动应当符合海洋功能区划、海洋环境保护规划和相关技术规范。
适用语境与履行义务
-/
def check_14f0bb271a82_21 : Rule :=
  ⟨"人工鱼礁建设和近海人工资源增殖放流活动", "人工鱼礁建设和近海人工资源增殖放流活动", "", "符合海洋功能区划、海洋环境保护规划和相关技术规范", .duty⟩
theorem rule_14f0bb271a82_21 (e : Evidence) :
    review check_14f0bb271a82_21 e = outcome check_14f0bb271a82_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_21.context = .yes ∧ e.party check_14f0bb271a82_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_21.action = .yes ∧ qualification check_14f0bb271a82_21 e = .yes :=
  review_iff check_14f0bb271a82_21 e
example : tests check_14f0bb271a82_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十七条（节选）　经依法批准向海域排放陆源污染物的单位，应当保证排放的污染物种类、数量和浓度符合国家和自治区规定的有关标准,并遵守分解落实到本单位的主要污染物排海总量控制指标。
适用语境与履行义务
-/
def check_14f0bb271a82_27 : Rule :=
  ⟨"经依法批准向海域排放陆源污染物的单位", "经依法批准向海域排放陆源污染物的单位", "", "保证排放的污染物种类、数量和浓度符合国家和自治区规定的有关标准,并遵守分解落实到本单位的主要污染物排海总量控制指标", .duty⟩
theorem rule_14f0bb271a82_27 (e : Evidence) :
    review check_14f0bb271a82_27 e = outcome check_14f0bb271a82_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_27.context = .yes ∧ e.party check_14f0bb271a82_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_27.action = .yes ∧ qualification check_14f0bb271a82_27 e = .yes :=
  review_iff check_14f0bb271a82_27 e
example : tests check_14f0bb271a82_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十二条（节选）　围填海项目建设单位应当委托有资质的单位开展海洋环境跟踪监测工作，并严格按照环境影响评价文件的规定施工。
适用语境与履行义务
-/
def check_14f0bb271a82_32 : Rule :=
  ⟨"围填海项目建设单位", "围填海项目建设单位", "", "委托有资质的单位开展海洋环境跟踪监测工作，并严格按照环境影响评价文件的规定施工", .duty⟩
theorem rule_14f0bb271a82_32 (e : Evidence) :
    review check_14f0bb271a82_32 e = outcome check_14f0bb271a82_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_32.context = .yes ∧ e.party check_14f0bb271a82_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_32.action = .yes ∧ qualification check_14f0bb271a82_32 e = .yes :=
  review_iff check_14f0bb271a82_32 e
example : tests check_14f0bb271a82_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十六条（节选）　海岸工程的环境影响评价文件应当经环境保护行政主管部门审查批准。
适用语境与履行义务
-/
def check_14f0bb271a82_36 : Rule :=
  ⟨"海岸工程的环境影响评价文件", "海岸工程的环境影响评价文件", "", "经环境保护行政主管部门审查批准", .duty⟩
theorem rule_14f0bb271a82_36 (e : Evidence) :
    review check_14f0bb271a82_36 e = outcome check_14f0bb271a82_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_36.context = .yes ∧ e.party check_14f0bb271a82_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_36.action = .yes ∧ qualification check_14f0bb271a82_36 e = .yes :=
  review_iff check_14f0bb271a82_36 e
example : tests check_14f0bb271a82_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二条（节选）　经营者为消费者提供商品或者服务，应当遵守本条例。
适用语境与履行义务
-/
def check_806d2f66e240_2 : Rule :=
  ⟨"经营者为消费者提供商品或者服务", "经营者为消费者提供商品或者服务", "", "遵守本条例", .duty⟩
theorem rule_806d2f66e240_2 (e : Evidence) :
    review check_806d2f66e240_2 e = outcome check_806d2f66e240_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_2.context = .yes ∧ e.party check_806d2f66e240_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_2.action = .yes ∧ qualification check_806d2f66e240_2 e = .yes :=
  review_iff check_806d2f66e240_2 e
example : tests check_806d2f66e240_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三条（节选）　经营者与消费者进行交易，应当遵守法律、法规，遵循自愿、平等、公平、诚实信用的原则。
适用语境与履行义务
-/
def check_806d2f66e240_3 : Rule :=
  ⟨"经营者与消费者进行交易", "经营者与消费者进行交易", "", "遵守法律、法规，遵循自愿、平等、公平、诚实信用的原则", .duty⟩
theorem rule_806d2f66e240_3 (e : Evidence) :
    review check_806d2f66e240_3 e = outcome check_806d2f66e240_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_3.context = .yes ∧ e.party check_806d2f66e240_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_3.action = .yes ∧ qualification check_806d2f66e240_3 e = .yes :=
  review_iff check_806d2f66e240_3 e
example : tests check_806d2f66e240_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十一条（节选）　经营者应当建立并严格执行商品进货检查验收制度，对购进商品的标识、包装、合格证明等进行检查验收。
适用语境与履行义务
-/
def check_806d2f66e240_11 : Rule :=
  ⟨"经营者", "经营者", "", "建立并严格执行商品进货检查验收制度，对购进商品的标识、包装、合格证明等进行检查验收", .duty⟩
theorem rule_806d2f66e240_11 (e : Evidence) :
    review check_806d2f66e240_11 e = outcome check_806d2f66e240_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_11.context = .yes ∧ e.party check_806d2f66e240_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_11.action = .yes ∧ qualification check_806d2f66e240_11 e = .yes :=
  review_iff check_806d2f66e240_11 e
example : tests check_806d2f66e240_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十四条（节选）　经营者提供商品或者服务，应当按照规定明码标价，做到价签价目齐全，标价内容真实明确，字迹清晰，货签对位，标识醒目。
适用语境与履行义务
-/
def check_806d2f66e240_14 : Rule :=
  ⟨"经营者提供商品或者服务", "经营者提供商品或者服务", "", "按照规定明码标价，做到价签价目齐全，标价内容真实明确，字迹清晰，货签对位，标识醒目", .duty⟩
theorem rule_806d2f66e240_14 (e : Evidence) :
    review check_806d2f66e240_14 e = outcome check_806d2f66e240_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_14.context = .yes ∧ e.party check_806d2f66e240_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_14.action = .yes ∧ qualification check_806d2f66e240_14 e = .yes :=
  review_iff check_806d2f66e240_14 e
example : tests check_806d2f66e240_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十六条（节选）　农业生产资料的经营者应当对其经营的农业生产资料的质量负责，向消费者如实介绍农业生产资料的使用效果、使用条件和使用方法，并提供书面说明。
适用语境与履行义务
-/
def check_806d2f66e240_46 : Rule :=
  ⟨"农业生产资料的经营者", "农业生产资料的经营者", "", "对其经营的农业生产资料的质量负责，向消费者如实介绍农业生产资料的使用效果、使用条件和使用方法，并提供书面说明", .duty⟩
theorem rule_806d2f66e240_46 (e : Evidence) :
    review check_806d2f66e240_46 e = outcome check_806d2f66e240_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_46.context = .yes ∧ e.party check_806d2f66e240_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_46.action = .yes ∧ qualification check_806d2f66e240_46 e = .yes :=
  review_iff check_806d2f66e240_46 e
example : tests check_806d2f66e240_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十七条（节选）　对侵害众多消费者合法权益的行为，自治区消费者权益保护委员会可以向人民法院提起诉讼。
适用语境与选择办理
-/
def check_806d2f66e240_57 : Rule :=
  ⟨"对侵害众多消费者合法权益的行为", "自治区消费者权益保护委员会", "", "向人民法院提起诉讼", .choice⟩
theorem rule_806d2f66e240_57 (e : Evidence) :
    review check_806d2f66e240_57 e = outcome check_806d2f66e240_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_57.context = .yes ∧ e.party check_806d2f66e240_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_57.action = .yes ∧ qualification check_806d2f66e240_57 e = .yes :=
  review_iff check_806d2f66e240_57 e
example : tests check_806d2f66e240_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第八条（节选）　经批准认定的渔港应当编制渔港总体规划。
适用语境与履行义务
-/
def check_ea0fab5e7bb2_8 : Rule :=
  ⟨"经批准认定的渔港", "经批准认定的渔港", "", "编制渔港总体规划", .duty⟩
theorem rule_ea0fab5e7bb2_8 (e : Evidence) :
    review check_ea0fab5e7bb2_8 e = outcome check_ea0fab5e7bb2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0fab5e7bb2_8.context = .yes ∧ e.party check_ea0fab5e7bb2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0fab5e7bb2_8.action = .yes ∧ qualification check_ea0fab5e7bb2_8 e = .yes :=
  review_iff check_ea0fab5e7bb2_8 e
example : tests check_ea0fab5e7bb2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十二条（节选）　新建、改建、扩建渔港的，建设单位应当按照国家基本建设程序办理审批手续。
适用语境与履行义务
-/
def check_ea0fab5e7bb2_12 : Rule :=
  ⟨"新建、改建、扩建渔港的", "建设单位", "", "按照国家基本建设程序办理审批手续", .duty⟩
theorem rule_ea0fab5e7bb2_12 (e : Evidence) :
    review check_ea0fab5e7bb2_12 e = outcome check_ea0fab5e7bb2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0fab5e7bb2_12.context = .yes ∧ e.party check_ea0fab5e7bb2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0fab5e7bb2_12.action = .yes ∧ qualification check_ea0fab5e7bb2_12 e = .yes :=
  review_iff check_ea0fab5e7bb2_12 e
example : tests check_ea0fab5e7bb2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十四条（节选）　在渔港内航行、作业和停泊的船舶，必须服从渔政渔港监督管理机构对水域交通安全秩序的管理。
适用语境与履行义务
-/
def check_ea0fab5e7bb2_14 : Rule :=
  ⟨"在渔港内航行、作业和停泊的船舶", "在渔港内航行、作业和停泊的船舶", "", "服从渔政渔港监督管理机构对水域交通安全秩序的管理", .duty⟩
theorem rule_ea0fab5e7bb2_14 (e : Evidence) :
    review check_ea0fab5e7bb2_14 e = outcome check_ea0fab5e7bb2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0fab5e7bb2_14.context = .yes ∧ e.party check_ea0fab5e7bb2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0fab5e7bb2_14.action = .yes ∧ qualification check_ea0fab5e7bb2_14 e = .yes :=
  review_iff check_ea0fab5e7bb2_14 e
example : tests check_ea0fab5e7bb2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第八条（节选）　港口总体规划应当符合港口布局规划。
适用语境与履行义务
-/
def check_e68db408a5d3_8 : Rule :=
  ⟨"港口总体规划", "港口总体规划", "", "符合港口布局规划", .duty⟩
theorem rule_e68db408a5d3_8 (e : Evidence) :
    review check_e68db408a5d3_8 e = outcome check_e68db408a5d3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68db408a5d3_8.context = .yes ∧ e.party check_e68db408a5d3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68db408a5d3_8.action = .yes ∧ qualification check_e68db408a5d3_8 e = .yes :=
  review_iff check_e68db408a5d3_8 e
example : tests check_e68db408a5d3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十五条（节选）　码头泊位及附属设施竣工验收合格后，港口行政管理部门应当建立相关资料档案。
适用语境与履行义务
-/
def check_e68db408a5d3_25 : Rule :=
  ⟨"码头泊位及附属设施竣工验收合格后", "港口行政管理部门", "", "建立相关资料档案", .duty⟩
theorem rule_e68db408a5d3_25 (e : Evidence) :
    review check_e68db408a5d3_25 e = outcome check_e68db408a5d3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68db408a5d3_25.context = .yes ∧ e.party check_e68db408a5d3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68db408a5d3_25.action = .yes ∧ qualification check_e68db408a5d3_25 e = .yes :=
  review_iff check_e68db408a5d3_25 e
example : tests check_e68db408a5d3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十三条（节选）　港口所在地县级以上人民政府应当加强对港口安全生产工作的领导。
适用语境与履行义务
-/
def check_e68db408a5d3_33 : Rule :=
  ⟨"港口所在地县级以上人民政府", "港口所在地县级以上人民政府", "", "加强对港口安全生产工作的领导", .duty⟩
theorem rule_e68db408a5d3_33 (e : Evidence) :
    review check_e68db408a5d3_33 e = outcome check_e68db408a5d3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68db408a5d3_33.context = .yes ∧ e.party check_e68db408a5d3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68db408a5d3_33.action = .yes ∧ qualification check_e68db408a5d3_33 e = .yes :=
  review_iff check_e68db408a5d3_33 e
example : tests check_e68db408a5d3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第四条（节选）　湿地的保护应当遵循生态优先、科学规划、合理利用和可持续发展的原则。
适用语境与履行义务
-/
def check_36065208b626_4 : Rule :=
  ⟨"湿地的保护", "湿地的保护", "", "遵循生态优先、科学规划、合理利用和可持续发展的原则", .duty⟩
theorem rule_36065208b626_4 (e : Evidence) :
    review check_36065208b626_4 e = outcome check_36065208b626_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_4.context = .yes ∧ e.party check_36065208b626_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_4.action = .yes ∧ qualification check_36065208b626_4 e = .yes :=
  review_iff check_36065208b626_4 e
example : tests check_36065208b626_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十六条（节选）　湿地保护规划报送审批前，应当依法进行环境影响评价，并通过论证会、听证会等形式征求专家和社会公众意见。
适用语境与履行义务
-/
def check_36065208b626_16 : Rule :=
  ⟨"湿地保护规划报送审批前", "湿地保护规划报送审批前", "", "依法进行环境影响评价，并通过论证会、听证会等形式征求专家和社会公众意见", .duty⟩
theorem rule_36065208b626_16 (e : Evidence) :
    review check_36065208b626_16 e = outcome check_36065208b626_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_16.context = .yes ∧ e.party check_36065208b626_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_16.action = .yes ∧ qualification check_36065208b626_16 e = .yes :=
  review_iff check_36065208b626_16 e
example : tests check_36065208b626_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十四条（节选）　湿地保护小区建立后，县级人民政府林业主管部门应当会同有关主管部门组织编制湿地保护小区总体规划，报本级人民政府批准后组织实施。
适用语境与履行义务
-/
def check_36065208b626_24 : Rule :=
  ⟨"湿地保护小区建立后", "县级人民政府林业主管部门", "", "会同有关主管部门组织编制湿地保护小区总体规划，报本级人民政府批准后组织实施", .duty⟩
theorem rule_36065208b626_24 (e : Evidence) :
    review check_36065208b626_24 e = outcome check_36065208b626_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_24.context = .yes ∧ e.party check_36065208b626_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_24.action = .yes ∧ qualification check_36065208b626_24 e = .yes :=
  review_iff check_36065208b626_24 e
example : tests check_36065208b626_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十一条（节选）　列入国家和自治区重要湿地名录的湿地，任何单位和个人不得擅自占用或者改变湿地用途。
适用语境与禁止行为
-/
def check_36065208b626_31 : Rule :=
  ⟨"列入国家和自治区重要湿地名录的湿地", "任何单位和个人", "", "擅自占用或者改变湿地用途", .ban⟩
theorem rule_36065208b626_31 (e : Evidence) :
    review check_36065208b626_31 e = outcome check_36065208b626_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_31.context = .yes ∧ e.party check_36065208b626_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_31.action = .yes ∧ qualification check_36065208b626_31 e = .yes :=
  review_iff check_36065208b626_31 e
example : tests check_36065208b626_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二条（节选）　桂林市人民政府应当根据本条例确定的漓江流域生态环境保护范围和界线，设置保护区域标志。
适用语境与履行义务
-/
def check_7f50d9566151_2 : Rule :=
  ⟨"桂林市人民政府", "桂林市人民政府", "", "根据本条例确定的漓江流域生态环境保护范围和界线，设置保护区域标志", .duty⟩
theorem rule_7f50d9566151_2 (e : Evidence) :
    review check_7f50d9566151_2 e = outcome check_7f50d9566151_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_2.context = .yes ∧ e.party check_7f50d9566151_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_2.action = .yes ∧ qualification check_7f50d9566151_2 e = .yes :=
  review_iff check_7f50d9566151_2 e
example : tests check_7f50d9566151_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十四条（节选）　漓江流域生态环境保护总体规划应当与桂林市城市总体规划、桂林市土地利用总体规划、漓江风景名胜区总体规划相衔接。
适用语境与履行义务
-/
def check_7f50d9566151_14 : Rule :=
  ⟨"漓江流域生态环境保护总体规划", "漓江流域生态环境保护总体规划", "", "与桂林市城市总体规划、桂林市土地利用总体规划、漓江风景名胜区总体规划相衔接", .duty⟩
theorem rule_7f50d9566151_14 (e : Evidence) :
    review check_7f50d9566151_14 e = outcome check_7f50d9566151_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_14.context = .yes ∧ e.party check_7f50d9566151_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_14.action = .yes ∧ qualification check_7f50d9566151_14 e = .yes :=
  review_iff check_7f50d9566151_14 e
example : tests check_7f50d9566151_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十七条（节选）　漓江流域蓄水工程应当在保证防汛、抗旱的前提下，兼顾上、下游水质以及生态保护需要，制定防污调控方案，避免蓄水工程所控制河道中的污水集中下泄。
适用语境与履行义务
-/
def check_7f50d9566151_27 : Rule :=
  ⟨"漓江流域蓄水工程", "漓江流域蓄水工程", "", "在保证防汛、抗旱的前提下，兼顾上、下游水质以及生态保护需要，制定防污调控方案，避免蓄水工程所控制河道中的污水集中下泄", .duty⟩
theorem rule_7f50d9566151_27 (e : Evidence) :
    review check_7f50d9566151_27 e = outcome check_7f50d9566151_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_27.context = .yes ∧ e.party check_7f50d9566151_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_27.action = .yes ∧ qualification check_7f50d9566151_27 e = .yes :=
  review_iff check_7f50d9566151_27 e
example : tests check_7f50d9566151_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十八条（节选）　漓江下游河岸和上游容易造成水土流失的河岸应当采取水土保持综合防治措施，减少水土流失。
适用语境与履行义务
-/
def check_7f50d9566151_28 : Rule :=
  ⟨"漓江下游河岸和上游容易造成水土流失的河岸", "漓江下游河岸和上游容易造成水土流失的河岸", "", "采取水土保持综合防治措施，减少水土流失", .duty⟩
theorem rule_7f50d9566151_28 (e : Evidence) :
    review check_7f50d9566151_28 e = outcome check_7f50d9566151_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_28.context = .yes ∧ e.party check_7f50d9566151_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_28.action = .yes ∧ qualification check_7f50d9566151_28 e = .yes :=
  review_iff check_7f50d9566151_28 e
example : tests check_7f50d9566151_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十条（节选）　漓江流域实行跨界交接断面水质责任制，漓江流域县级人民政府应当对出界断面水质负责。
适用语境与履行义务
-/
def check_7f50d9566151_30 : Rule :=
  ⟨"漓江流域实行跨界交接断面水质责任制", "漓江流域县级人民政府", "", "对出界断面水质负责", .duty⟩
theorem rule_7f50d9566151_30 (e : Evidence) :
    review check_7f50d9566151_30 e = outcome check_7f50d9566151_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_30.context = .yes ∧ e.party check_7f50d9566151_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_30.action = .yes ∧ qualification check_7f50d9566151_30 e = .yes :=
  review_iff check_7f50d9566151_30 e
example : tests check_7f50d9566151_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十七条（节选）　政府有关部门应当定期或者不定期地组织投放鱼种，丰富鱼类种群。
适用语境与履行义务
-/
def check_7f50d9566151_37 : Rule :=
  ⟨"政府有关部门", "政府有关部门", "", "定期或者不定期地组织投放鱼种，丰富鱼类种群", .duty⟩
theorem rule_7f50d9566151_37 (e : Evidence) :
    review check_7f50d9566151_37 e = outcome check_7f50d9566151_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_37.context = .yes ∧ e.party check_7f50d9566151_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_37.action = .yes ∧ qualification check_7f50d9566151_37 e = .yes :=
  review_iff check_7f50d9566151_37 e
example : tests check_7f50d9566151_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十三条（节选）　对已经开发利用的各类岩溶洞穴景观，应当根据岩溶洞穴的景观价值、开发利用条件、位置分布情况进行分级保护。
适用语境与履行义务
-/
def check_7f50d9566151_43 : Rule :=
  ⟨"对已经开发利用的各类岩溶洞穴景观", "对已经开发利用的各类岩溶洞穴景观", "", "根据岩溶洞穴的景观价值、开发利用条件、位置分布情况进行分级保护", .duty⟩
theorem rule_7f50d9566151_43 (e : Evidence) :
    review check_7f50d9566151_43 e = outcome check_7f50d9566151_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_43.context = .yes ∧ e.party check_7f50d9566151_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_43.action = .yes ∧ qualification check_7f50d9566151_43 e = .yes :=
  review_iff check_7f50d9566151_43 e
example : tests check_7f50d9566151_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十五条（节选）　自治区和漓江流域市、县人民政府应当将古民居列入保护范围，统一规划、分类保护、妥善修缮。
适用语境与履行义务
-/
def check_7f50d9566151_45 : Rule :=
  ⟨"自治区和漓江流域市、县人民政府", "自治区和漓江流域市、县人民政府", "", "将古民居列入保护范围，统一规划、分类保护、妥善修缮", .duty⟩
theorem rule_7f50d9566151_45 (e : Evidence) :
    review check_7f50d9566151_45 e = outcome check_7f50d9566151_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_45.context = .yes ∧ e.party check_7f50d9566151_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_45.action = .yes ∧ qualification check_7f50d9566151_45 e = .yes :=
  review_iff check_7f50d9566151_45 e
example : tests check_7f50d9566151_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十六条（节选）　漓江流域主要旅游通道沿线景观应当按照漓江流域生态环境保护总体规划划定禁建区和景观控制区进行保护。
适用语境与履行义务
-/
def check_7f50d9566151_46 : Rule :=
  ⟨"漓江流域主要旅游通道沿线景观", "漓江流域主要旅游通道沿线景观", "", "按照漓江流域生态环境保护总体规划划定禁建区和景观控制区进行保护", .duty⟩
theorem rule_7f50d9566151_46 (e : Evidence) :
    review check_7f50d9566151_46 e = outcome check_7f50d9566151_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_46.context = .yes ∧ e.party check_7f50d9566151_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_46.action = .yes ∧ qualification check_7f50d9566151_46 e = .yes :=
  review_iff check_7f50d9566151_46 e
example : tests check_7f50d9566151_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十一条（节选）　漓江两岸及风景区内规划的建设项目，其布局、高度、体量、造型、风格、色调应当与周围自然景观和环境相协调。
适用语境与履行义务
-/
def check_7f50d9566151_51 : Rule :=
  ⟨"漓江两岸及风景区内规划的建设项目", "其布局、高度、体量、造型、风格、色调", "", "与周围自然景观和环境相协调", .duty⟩
theorem rule_7f50d9566151_51 (e : Evidence) :
    review check_7f50d9566151_51 e = outcome check_7f50d9566151_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_51.context = .yes ∧ e.party check_7f50d9566151_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_51.action = .yes ∧ qualification check_7f50d9566151_51 e = .yes :=
  review_iff check_7f50d9566151_51 e
example : tests check_7f50d9566151_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十六条（节选）　漓江流域经营餐饮、娱乐、宾馆等服务性企业，应当采用节能、节水、节材和有利于保护生态环境的技术、设备和设施。
适用语境与履行义务
-/
def check_7f50d9566151_56 : Rule :=
  ⟨"漓江流域经营餐饮、娱乐、宾馆等服务性企业", "漓江流域经营餐饮、娱乐、宾馆等服务性企业", "", "采用节能、节水、节材和有利于保护生态环境的技术、设备和设施", .duty⟩
theorem rule_7f50d9566151_56 (e : Evidence) :
    review check_7f50d9566151_56 e = outcome check_7f50d9566151_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_56.context = .yes ∧ e.party check_7f50d9566151_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_56.action = .yes ∧ qualification check_7f50d9566151_56 e = .yes :=
  review_iff check_7f50d9566151_56 e
example : tests check_7f50d9566151_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三条（节选）　在本自治区行政区域内从事烟草专卖品生产、销售、储存、运输以及管理活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_4d61dcf6cbba_3 : Rule :=
  ⟨"在本自治区行政区域内从事烟草专卖品生产、销售、储存、运输以及管理活动的单位和个人", "在本自治区行政区域内从事烟草专卖品生产、销售、储存、运输以及管理活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_4d61dcf6cbba_3 (e : Evidence) :
    review check_4d61dcf6cbba_3 e = outcome check_4d61dcf6cbba_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d61dcf6cbba_3.context = .yes ∧ e.party check_4d61dcf6cbba_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d61dcf6cbba_3.action = .yes ∧ qualification check_4d61dcf6cbba_3 e = .yes :=
  review_iff check_4d61dcf6cbba_3 e
example : tests check_4d61dcf6cbba_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四条（节选）　各级人民政府应当加强对烟草专卖行政管理工作的领导。
适用语境与履行义务
-/
def check_4d61dcf6cbba_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强对烟草专卖行政管理工作的领导", .duty⟩
theorem rule_4d61dcf6cbba_4 (e : Evidence) :
    review check_4d61dcf6cbba_4 e = outcome check_4d61dcf6cbba_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d61dcf6cbba_4.context = .yes ∧ e.party check_4d61dcf6cbba_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d61dcf6cbba_4.action = .yes ∧ qualification check_4d61dcf6cbba_4 e = .yes :=
  review_iff check_4d61dcf6cbba_4 e
example : tests check_4d61dcf6cbba_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十三条（节选）　烟草制品生产企业，应当将其生产的烟草制品销售给持有烟草专卖批发企业许可证的烟草公司。
适用语境与履行义务
-/
def check_4d61dcf6cbba_13 : Rule :=
  ⟨"烟草制品生产企业", "烟草制品生产企业", "", "将其生产的烟草制品销售给持有烟草专卖批发企业许可证的烟草公司", .duty⟩
theorem rule_4d61dcf6cbba_13 (e : Evidence) :
    review check_4d61dcf6cbba_13 e = outcome check_4d61dcf6cbba_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d61dcf6cbba_13.context = .yes ∧ e.party check_4d61dcf6cbba_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d61dcf6cbba_13.action = .yes ∧ qualification check_4d61dcf6cbba_13 e = .yes :=
  review_iff check_4d61dcf6cbba_13 e
example : tests check_4d61dcf6cbba_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十六条（节选）　经营依法没收的烟草专卖品批发业务的企业，应当持有烟草专卖批发企业许可证。
适用语境与履行义务
-/
def check_4d61dcf6cbba_16 : Rule :=
  ⟨"经营依法没收的烟草专卖品批发业务的企业", "经营依法没收的烟草专卖品批发业务的企业", "", "持有烟草专卖批发企业许可证", .duty⟩
theorem rule_4d61dcf6cbba_16 (e : Evidence) :
    review check_4d61dcf6cbba_16 e = outcome check_4d61dcf6cbba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d61dcf6cbba_16.context = .yes ∧ e.party check_4d61dcf6cbba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d61dcf6cbba_16.action = .yes ∧ qualification check_4d61dcf6cbba_16 e = .yes :=
  review_iff check_4d61dcf6cbba_16 e
example : tests check_4d61dcf6cbba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十九条（节选）　准运证的发放、供货发票的出具及管理应当遵守国务院烟草专卖行政主管部门和自治区烟草专卖行政主管部门的有关规定。
适用语境与履行义务
-/
def check_4d61dcf6cbba_29 : Rule :=
  ⟨"准运证的发放、供货发票的出具及管理", "准运证的发放、供货发票的出具及管理", "", "遵守国务院烟草专卖行政主管部门和自治区烟草专卖行政主管部门的有关规定", .duty⟩
theorem rule_4d61dcf6cbba_29 (e : Evidence) :
    review check_4d61dcf6cbba_29 e = outcome check_4d61dcf6cbba_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d61dcf6cbba_29.context = .yes ∧ e.party check_4d61dcf6cbba_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d61dcf6cbba_29.action = .yes ∧ qualification check_4d61dcf6cbba_29 e = .yes :=
  review_iff check_4d61dcf6cbba_29 e
example : tests check_4d61dcf6cbba_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十一条（节选）　烟草专卖行政执法工作人员执行公务时，应当二人以上并佩戴国务院烟草专卖行政主管部门制发的徽章，出示国务院烟草专卖行政主管部门核发的检查证件或者自治区人民政府核发的行政执法证件。
适用语境与履行义务
-/
def check_4d61dcf6cbba_31 : Rule :=
  ⟨"烟草专卖行政执法工作人员执行公务时", "烟草专卖行政执法工作人员执行公务时", "", "二人以上并佩戴国务院烟草专卖行政主管部门制发的徽章，出示国务院烟草专卖行政主管部门核发的检查证件或者自治区人民政府核发的行政执法证件", .duty⟩
theorem rule_4d61dcf6cbba_31 (e : Evidence) :
    review check_4d61dcf6cbba_31 e = outcome check_4d61dcf6cbba_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d61dcf6cbba_31.context = .yes ∧ e.party check_4d61dcf6cbba_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d61dcf6cbba_31.action = .yes ∧ qualification check_4d61dcf6cbba_31 e = .yes :=
  review_iff check_4d61dcf6cbba_31 e
example : tests check_4d61dcf6cbba_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三条（节选）　燃气工作应当坚持安全第一、统筹规划、确保供应、规范服务、节能高效的原则。
适用语境与履行义务
-/
def check_b298f7706940_3 : Rule :=
  ⟨"燃气工作", "燃气工作", "", "坚持安全第一、统筹规划、确保供应、规范服务、节能高效的原则", .duty⟩
theorem rule_b298f7706940_3 (e : Evidence) :
    review check_b298f7706940_3 e = outcome check_b298f7706940_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_3.context = .yes ∧ e.party check_b298f7706940_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_3.action = .yes ∧ qualification check_b298f7706940_3 e = .yes :=
  review_iff check_b298f7706940_3 e
example : tests check_b298f7706940_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当开展燃气安全公益宣传。
适用语境与履行义务
-/
def check_b298f7706940_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "开展燃气安全公益宣传", .duty⟩
theorem rule_b298f7706940_8 (e : Evidence) :
    review check_b298f7706940_8 e = outcome check_b298f7706940_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_8.context = .yes ∧ e.party check_b298f7706940_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_8.action = .yes ∧ qualification check_b298f7706940_8 e = .yes :=
  review_iff check_b298f7706940_8 e
example : tests check_b298f7706940_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十一条（节选）　城市建设应当按照国土空间规划、燃气发展规划配套建设燃气设施或者预留燃气设施建设用地。
适用语境与履行义务
-/
def check_b298f7706940_11 : Rule :=
  ⟨"城市建设", "城市建设", "", "按照国土空间规划、燃气发展规划配套建设燃气设施或者预留燃气设施建设用地", .duty⟩
theorem rule_b298f7706940_11 (e : Evidence) :
    review check_b298f7706940_11 e = outcome check_b298f7706940_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_11.context = .yes ∧ e.party check_b298f7706940_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_11.action = .yes ∧ qualification check_b298f7706940_11 e = .yes :=
  review_iff check_b298f7706940_11 e
example : tests check_b298f7706940_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十三条（节选）　特许经营权发生变更或者终止时，燃气管理部门应当采取有效措施保证燃气供应和服务的连续性与稳定性。
适用语境与履行义务
-/
def check_b298f7706940_23 : Rule :=
  ⟨"特许经营权发生变更或者终止时", "燃气管理部门", "", "采取有效措施保证燃气供应和服务的连续性与稳定性", .duty⟩
theorem rule_b298f7706940_23 (e : Evidence) :
    review check_b298f7706940_23 e = outcome check_b298f7706940_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_23.context = .yes ∧ e.party check_b298f7706940_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_23.action = .yes ∧ qualification check_b298f7706940_23 e = .yes :=
  review_iff check_b298f7706940_23 e
example : tests check_b298f7706940_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十二条（节选）　从事燃气经营活动的企业应当加强对从业人员的安全生产教育和培训。
适用语境与履行义务
-/
def check_b298f7706940_32 : Rule :=
  ⟨"从事燃气经营活动的企业", "从事燃气经营活动的企业", "", "加强对从业人员的安全生产教育和培训", .duty⟩
theorem rule_b298f7706940_32 (e : Evidence) :
    review check_b298f7706940_32 e = outcome check_b298f7706940_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_32.context = .yes ∧ e.party check_b298f7706940_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_32.action = .yes ∧ qualification check_b298f7706940_32 e = .yes :=
  review_iff check_b298f7706940_32 e
example : tests check_b298f7706940_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十六条（节选）　燃气燃烧器具应当按照国家有关标准安装、维修。
适用语境与履行义务
-/
def check_b298f7706940_46 : Rule :=
  ⟨"燃气燃烧器具", "燃气燃烧器具", "", "按照国家有关标准安装、维修", .duty⟩
theorem rule_b298f7706940_46 (e : Evidence) :
    review check_b298f7706940_46 e = outcome check_b298f7706940_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_46.context = .yes ∧ e.party check_b298f7706940_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_46.action = .yes ∧ qualification check_b298f7706940_46 e = .yes :=
  review_iff check_b298f7706940_46 e
example : tests check_b298f7706940_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五条（节选）　公民应当自觉参加爱国卫生运动，维护公共场所卫生，保持个人和家庭卫生，养成文明健康绿色环保的生活方式。
适用语境与履行义务
-/
def check_ffdad61ffdf1_5 : Rule :=
  ⟨"公民", "公民", "", "自觉参加爱国卫生运动，维护公共场所卫生，保持个人和家庭卫生，养成文明健康绿色环保的生活方式", .duty⟩
theorem rule_ffdad61ffdf1_5 (e : Evidence) :
    review check_ffdad61ffdf1_5 e = outcome check_ffdad61ffdf1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_5.context = .yes ∧ e.party check_ffdad61ffdf1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_5.action = .yes ∧ qualification check_ffdad61ffdf1_5 e = .yes :=
  review_iff check_ffdad61ffdf1_5 e
example : tests check_ffdad61ffdf1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十三条（节选）　公民应当养成文明健康的生活习惯，讲究个人卫生，规范洗手，适量运动，规律作息，保持室内经常通风。
适用语境与履行义务
-/
def check_ffdad61ffdf1_33 : Rule :=
  ⟨"公民", "公民", "", "养成文明健康的生活习惯，讲究个人卫生，规范洗手，适量运动，规律作息，保持室内经常通风", .duty⟩
theorem rule_ffdad61ffdf1_33 (e : Evidence) :
    review check_ffdad61ffdf1_33 e = outcome check_ffdad61ffdf1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_33.context = .yes ∧ e.party check_ffdad61ffdf1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_33.action = .yes ∧ qualification check_ffdad61ffdf1_33 e = .yes :=
  review_iff check_ffdad61ffdf1_33 e
example : tests check_ffdad61ffdf1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
