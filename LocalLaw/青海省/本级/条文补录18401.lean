import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第三十二条（节选）　县级以上人民政府应当支持中医药科学研究和中医药科研机构发展，
首项明确行为的履行义务
-/
def check_2856aecad94c_32 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "支持中医药科学研究和中医药科研机构发展", .duty⟩
theorem rule_2856aecad94c_32 (e : Evidence) :
    review check_2856aecad94c_32 e = outcome check_2856aecad94c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2856aecad94c_32.context = .yes ∧ e.party check_2856aecad94c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2856aecad94c_32.action = .yes ∧ qualification check_2856aecad94c_32 e = .yes :=
  review_iff check_2856aecad94c_32 e
example : tests check_2856aecad94c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第三十一条（节选）　县级以上人民政府交通运输主管部门，应当加强科技治理超限工作，
首项明确行为的履行义务
-/
def check_15f3f914075c_31 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门，", "本分句依上下文确定的适用主体", "", "加强科技治理超限工作", .duty⟩
theorem rule_15f3f914075c_31 (e : Evidence) :
    review check_15f3f914075c_31 e = outcome check_15f3f914075c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_15f3f914075c_31.context = .yes ∧ e.party check_15f3f914075c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15f3f914075c_31.action = .yes ∧ qualification check_15f3f914075c_31 e = .yes :=
  review_iff check_15f3f914075c_31 e
example : tests check_15f3f914075c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第二十条（节选）　县级以上人民政府卫生健康、农业农村、水利、生态环境、公安等部门应当加强包虫病防治工作的监督检查，
首项明确行为的履行义务
-/
def check_98067b9f4748_20 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府卫生健康、农业农村、水利、生态环境、公安等部门", "", "加强包虫病防治工作的监督检查", .duty⟩
theorem rule_98067b9f4748_20 (e : Evidence) :
    review check_98067b9f4748_20 e = outcome check_98067b9f4748_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_98067b9f4748_20.context = .yes ∧ e.party check_98067b9f4748_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98067b9f4748_20.action = .yes ∧ qualification check_98067b9f4748_20 e = .yes :=
  review_iff check_98067b9f4748_20 e
example : tests check_98067b9f4748_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十条（节选）　列入大会议程的代表议案在审议中如有重大问题需要进一步研究的，可以经主席团提出，
首项明确行为的选择办理
-/
def check_19b73bc83fbb_10 : Rule :=
  ⟨"列入大会议程的代表议案在审议中如有重大问题需要进一步研究的，", "本分句依上下文确定的适用主体", "", "经主席团提出", .choice⟩
theorem rule_19b73bc83fbb_10 (e : Evidence) :
    review check_19b73bc83fbb_10 e = outcome check_19b73bc83fbb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_19b73bc83fbb_10.context = .yes ∧ e.party check_19b73bc83fbb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19b73bc83fbb_10.action = .yes ∧ qualification check_19b73bc83fbb_10 e = .yes :=
  review_iff check_19b73bc83fbb_10 e
example : tests check_19b73bc83fbb_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第十七条（节选）　县级以上人民政府负责管理地震工作的部门或者机构应当会同发展改革、住房城乡建设或者其他有关专业主管部门，
首项明确行为的履行义务
-/
def check_7fb85d647a08_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府负责管理地震工作的部门或者机构", "", "会同发展改革、住房城乡建设或者其他有关专业主管部门", .duty⟩
theorem rule_7fb85d647a08_17 (e : Evidence) :
    review check_7fb85d647a08_17 e = outcome check_7fb85d647a08_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb85d647a08_17.context = .yes ∧ e.party check_7fb85d647a08_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb85d647a08_17.action = .yes ∧ qualification check_7fb85d647a08_17 e = .yes :=
  review_iff check_7fb85d647a08_17 e
example : tests check_7fb85d647a08_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第三十条（节选）　新建的房屋，房屋权利人应当持土地使用权证以及其他有关的证明文件，
首项明确行为的履行义务
-/
def check_fbe7b8f32a14_30 : Rule :=
  ⟨"新建的房屋", "房屋权利人", "", "持土地使用权证以及其他有关的证明文件", .duty⟩
theorem rule_fbe7b8f32a14_30 (e : Evidence) :
    review check_fbe7b8f32a14_30 e = outcome check_fbe7b8f32a14_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe7b8f32a14_30.context = .yes ∧ e.party check_fbe7b8f32a14_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe7b8f32a14_30.action = .yes ∧ qualification check_fbe7b8f32a14_30 e = .yes :=
  review_iff check_fbe7b8f32a14_30 e
example : tests check_fbe7b8f32a14_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十四条（节选）　县级以上人民政府生态环境主管部门应当会同交通运输、住房和城乡建设、农业农村、水利等有关部门，
首项明确行为的履行义务
-/
def check_938f4dc14bcd_44 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府生态环境主管部门", "", "会同交通运输、住房和城乡建设、农业农村、水利等有关部门", .duty⟩
theorem rule_938f4dc14bcd_44 (e : Evidence) :
    review check_938f4dc14bcd_44 e = outcome check_938f4dc14bcd_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_938f4dc14bcd_44.context = .yes ∧ e.party check_938f4dc14bcd_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_938f4dc14bcd_44.action = .yes ∧ qualification check_938f4dc14bcd_44 e = .yes :=
  review_iff check_938f4dc14bcd_44 e
example : tests check_938f4dc14bcd_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十八条（节选）　在乡规划、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的单位或者个人，应当持有关部门批准、核准或者备案的文件，
首项明确行为的履行义务
-/
def check_06da40a84176_38 : Rule :=
  ⟨"在乡规划、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的单位或者个人，", "本分句依上下文确定的适用主体", "", "持有关部门批准、核准或者备案的文件", .duty⟩
theorem rule_06da40a84176_38 (e : Evidence) :
    review check_06da40a84176_38 e = outcome check_06da40a84176_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_06da40a84176_38.context = .yes ∧ e.party check_06da40a84176_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06da40a84176_38.action = .yes ∧ qualification check_06da40a84176_38 e = .yes :=
  review_iff check_06da40a84176_38 e
example : tests check_06da40a84176_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三十条（节选）　任何地区和部门不得违法设置招标投标的审批事项，
首项明确行为的禁止行为
-/
def check_d9776e78a871_30 : Rule :=
  ⟨"本条适用范围与共同条件", "任何地区和部门", "", "违法设置招标投标的审批事项", .ban⟩
theorem rule_d9776e78a871_30 (e : Evidence) :
    review check_d9776e78a871_30 e = outcome check_d9776e78a871_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9776e78a871_30.context = .yes ∧ e.party check_d9776e78a871_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9776e78a871_30.action = .yes ∧ qualification check_d9776e78a871_30 e = .yes :=
  review_iff check_d9776e78a871_30 e
example : tests check_d9776e78a871_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十五条（节选）　草原承包经营权流转应当签订合同，
首项明确行为的履行义务
-/
def check_d4ff5d87c899_15 : Rule :=
  ⟨"草原承包经营权流转", "本分句依上下文确定的适用主体", "", "签订合同", .duty⟩
theorem rule_d4ff5d87c899_15 (e : Evidence) :
    review check_d4ff5d87c899_15 e = outcome check_d4ff5d87c899_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_15.context = .yes ∧ e.party check_d4ff5d87c899_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_15.action = .yes ∧ qualification check_d4ff5d87c899_15 e = .yes :=
  review_iff check_d4ff5d87c899_15 e
example : tests check_d4ff5d87c899_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十三条（节选）　县级以上人民政府林业草原主管部门应当每年组织对草畜平衡情况进行抽查，
首项明确行为的履行义务
-/
def check_d4ff5d87c899_33 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府林业草原主管部门", "", "每年组织对草畜平衡情况进行抽查", .duty⟩
theorem rule_d4ff5d87c899_33 (e : Evidence) :
    review check_d4ff5d87c899_33 e = outcome check_d4ff5d87c899_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_33.context = .yes ∧ e.party check_d4ff5d87c899_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_33.action = .yes ∧ qualification check_d4ff5d87c899_33 e = .yes :=
  review_iff check_d4ff5d87c899_33 e
example : tests check_d4ff5d87c899_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第十七条（节选）　机动车教练车应当悬挂公安机关交通管理部门核发的教练车号牌，
首项明确行为的履行义务
-/
def check_066e86fbdc3a_17 : Rule :=
  ⟨"机动车教练车", "本分句依上下文确定的适用主体", "", "悬挂公安机关交通管理部门核发的教练车号牌", .duty⟩
theorem rule_066e86fbdc3a_17 (e : Evidence) :
    review check_066e86fbdc3a_17 e = outcome check_066e86fbdc3a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_17.context = .yes ∧ e.party check_066e86fbdc3a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_17.action = .yes ∧ qualification check_066e86fbdc3a_17 e = .yes :=
  review_iff check_066e86fbdc3a_17 e
example : tests check_066e86fbdc3a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第六条（节选）　举行集会、游行、示威，必须依法向主管公安机关提出申请并获得许可，
首项明确行为的履行义务
-/
def check_50a0708a700a_6 : Rule :=
  ⟨"举行集会、游行、示威，", "本分句依上下文确定的适用主体", "依法", "向主管公安机关提出申请并获得许可", .duty⟩
theorem rule_50a0708a700a_6 (e : Evidence) :
    review check_50a0708a700a_6 e = outcome check_50a0708a700a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_50a0708a700a_6.context = .yes ∧ e.party check_50a0708a700a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50a0708a700a_6.action = .yes ∧ qualification check_50a0708a700a_6 e = .yes :=
  review_iff check_50a0708a700a_6 e
example : tests check_50a0708a700a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当建立健全涉及未成年人刑事案件“一站式”办案救助机制，
首项明确行为的履行义务
-/
def check_d6fcc620bbf9_48 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、人民检察院、人民法院和司法行政部门", "", "建立健全涉及未成年人刑事案件“一站式”办案救助机制", .duty⟩
theorem rule_d6fcc620bbf9_48 (e : Evidence) :
    review check_d6fcc620bbf9_48 e = outcome check_d6fcc620bbf9_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6fcc620bbf9_48.context = .yes ∧ e.party check_d6fcc620bbf9_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6fcc620bbf9_48.action = .yes ∧ qualification check_d6fcc620bbf9_48 e = .yes :=
  review_iff check_d6fcc620bbf9_48 e
example : tests check_d6fcc620bbf9_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十六条（节选）　县级以上人民政府水行政主管部门根据需要，在水库、堤防、水闸等重要的水利工程管理范围的周围，可以提出水利工程保护范围，
首项明确行为的选择办理
-/
def check_a5ccae2ed23d_26 : Rule :=
  ⟨"县级以上人民政府水行政主管部门根据需要，在水库、堤防、水闸等重要的水利工程管理范围的周围，", "本分句依上下文确定的适用主体", "", "提出水利工程保护范围", .choice⟩
theorem rule_a5ccae2ed23d_26 (e : Evidence) :
    review check_a5ccae2ed23d_26 e = outcome check_a5ccae2ed23d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5ccae2ed23d_26.context = .yes ∧ e.party check_a5ccae2ed23d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5ccae2ed23d_26.action = .yes ∧ qualification check_a5ccae2ed23d_26 e = .yes :=
  review_iff check_a5ccae2ed23d_26 e
example : tests check_a5ccae2ed23d_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第十四条（节选）　机关、团体、企业、事业等单位以及具有固定生产经营场所的个体工商户应当负责本单位、本场所消防安全，
首项明确行为的履行义务
-/
def check_355d2b53d59e_14 : Rule :=
  ⟨"机关、团体、企业、事业等单位以及具有固定生产经营场所的个体工商户", "本分句依上下文确定的适用主体", "", "负责本单位、本场所消防安全", .duty⟩
theorem rule_355d2b53d59e_14 (e : Evidence) :
    review check_355d2b53d59e_14 e = outcome check_355d2b53d59e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_355d2b53d59e_14.context = .yes ∧ e.party check_355d2b53d59e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_355d2b53d59e_14.action = .yes ∧ qualification check_355d2b53d59e_14 e = .yes :=
  review_iff check_355d2b53d59e_14 e
example : tests check_355d2b53d59e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十八条（节选）　在湟水流域从事水产养殖，应当保护水域生态环境，
首项明确行为的履行义务
-/
def check_886bc59cec07_48 : Rule :=
  ⟨"在湟水流域从事水产养殖，", "本分句依上下文确定的适用主体", "", "保护水域生态环境", .duty⟩
theorem rule_886bc59cec07_48 (e : Evidence) :
    review check_886bc59cec07_48 e = outcome check_886bc59cec07_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_886bc59cec07_48.context = .yes ∧ e.party check_886bc59cec07_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_886bc59cec07_48.action = .yes ∧ qualification check_886bc59cec07_48 e = .yes :=
  review_iff check_886bc59cec07_48 e
example : tests check_886bc59cec07_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十八条（节选）　采矿权人自采矿许可证颁发之日起，开采中型规模矿产资源的在二年内、开采小型规模及零星分散等矿产资源的在一年内应当进行生产或者建设，
首项明确行为的履行义务
-/
def check_06a1ef19c08b_38 : Rule :=
  ⟨"采矿权人自采矿许可证颁发之日起，开采中型规模矿产资源的在二年内、开采小型规模及零星分散等矿产资源的在一年内", "本分句依上下文确定的适用主体", "", "进行生产或者建设", .duty⟩
theorem rule_06a1ef19c08b_38 (e : Evidence) :
    review check_06a1ef19c08b_38 e = outcome check_06a1ef19c08b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a1ef19c08b_38.context = .yes ∧ e.party check_06a1ef19c08b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a1ef19c08b_38.action = .yes ∧ qualification check_06a1ef19c08b_38 e = .yes :=
  review_iff check_06a1ef19c08b_38 e
example : tests check_06a1ef19c08b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十五条（节选）　海关应当依法加强对出入境人员、物品、货物及运输工具的检查，
首项明确行为的履行义务
-/
def check_dc3f6704bba5_25 : Rule :=
  ⟨"海关", "本分句依上下文确定的适用主体", "依法", "加强对出入境人员、物品、货物及运输工具的检查", .duty⟩
theorem rule_dc3f6704bba5_25 (e : Evidence) :
    review check_dc3f6704bba5_25 e = outcome check_dc3f6704bba5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc3f6704bba5_25.context = .yes ∧ e.party check_dc3f6704bba5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc3f6704bba5_25.action = .yes ∧ qualification check_dc3f6704bba5_25 e = .yes :=
  review_iff check_dc3f6704bba5_25 e
example : tests check_dc3f6704bba5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第九条（节选）　执法人员执行罚没处罚，必须持有国家或者本省制发的执行公务的证件，
首项明确行为的履行义务
-/
def check_0ae117306670_9 : Rule :=
  ⟨"执法人员执行罚没处罚，", "本分句依上下文确定的适用主体", "", "持有国家或者本省制发的执行公务的证件", .duty⟩
theorem rule_0ae117306670_9 (e : Evidence) :
    review check_0ae117306670_9 e = outcome check_0ae117306670_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ae117306670_9.context = .yes ∧ e.party check_0ae117306670_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ae117306670_9.action = .yes ∧ qualification check_0ae117306670_9 e = .yes :=
  review_iff check_0ae117306670_9 e
example : tests check_0ae117306670_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十六条（节选）　货运经营者应当采取有效措施防止运输货物变质、腐烂、短少或者损失，
首项明确行为的履行义务
-/
def check_2b44766a6920_26 : Rule :=
  ⟨"本条适用范围与共同条件", "货运经营者", "", "采取有效措施防止运输货物变质、腐烂、短少或者损失", .duty⟩
theorem rule_2b44766a6920_26 (e : Evidence) :
    review check_2b44766a6920_26 e = outcome check_2b44766a6920_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_26.context = .yes ∧ e.party check_2b44766a6920_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_26.action = .yes ∧ qualification check_2b44766a6920_26 e = .yes :=
  review_iff check_2b44766a6920_26 e
example : tests check_2b44766a6920_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十七条（节选）　运输危险货物的车辆、容器、装卸机械等必须符合道路危险货物运输规定，
首项明确行为的履行义务
-/
def check_2b44766a6920_27 : Rule :=
  ⟨"运输危险货物的车辆、容器、装卸机械等", "本分句依上下文确定的适用主体", "", "符合道路危险货物运输规定", .duty⟩
theorem rule_2b44766a6920_27 (e : Evidence) :
    review check_2b44766a6920_27 e = outcome check_2b44766a6920_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_27.context = .yes ∧ e.party check_2b44766a6920_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_27.action = .yes ∧ qualification check_2b44766a6920_27 e = .yes :=
  review_iff check_2b44766a6920_27 e
example : tests check_2b44766a6920_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第三十条（节选）　县级以上人民政府应当有计划地组织住房城乡建设、发展改革、地震等有关部门，
首项明确行为的履行义务
-/
def check_53400582515a_30 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "有计划地组织住房城乡建设、发展改革、地震等有关部门", .duty⟩
theorem rule_53400582515a_30 (e : Evidence) :
    review check_53400582515a_30 e = outcome check_53400582515a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_53400582515a_30.context = .yes ∧ e.party check_53400582515a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53400582515a_30.action = .yes ∧ qualification check_53400582515a_30 e = .yes :=
  review_iff check_53400582515a_30 e
example : tests check_53400582515a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
