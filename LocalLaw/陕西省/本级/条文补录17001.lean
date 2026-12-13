import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十七条（节选）　对于人畜用水严重短缺地区、地质灾害易发地区、地下采空地区、水土流失严重的山地丘陵地区等不适宜人居地方的村庄和农户，县级人民政府、乡（镇）人民政府应当选择交通方便、自然环境适宜居住、有利于生产生活的地方，按照规划的要求，有计划地实施搬迁，集中建设新村或者迁入其他村庄。
同一主体整组行为的履行义务
-/
def check_8cf4d2f42fa4_17 : Rule :=
  ⟨"对于人畜用水严重短缺地区、地质灾害易发地区、地下采空地区、水土流失严重的山地丘陵地区等不适宜人居地方的村庄和农户", "县级人民政府、乡（镇）人民政府", "", "选择交通方便、自然环境适宜居住、有利于生产生活的地方，按照规划的要求，有计划地实施搬迁，集中建设新村或者迁入其他村庄", .duty⟩
theorem rule_8cf4d2f42fa4_17 (e : Evidence) :
    review check_8cf4d2f42fa4_17 e = outcome check_8cf4d2f42fa4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cf4d2f42fa4_17.context = .yes ∧ e.party check_8cf4d2f42fa4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cf4d2f42fa4_17.action = .yes ∧ qualification check_8cf4d2f42fa4_17 e = .yes :=
  review_iff check_8cf4d2f42fa4_17 e
example : tests check_8cf4d2f42fa4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十六条（节选）　农业机械维修经营者，应当具备与维修业务相适应的维修场地，有必要的维修设施、设备和检测仪器，配备相应的维修技术人员，有安全防护和环境保护措施。
同一主体整组行为的履行义务
-/
def check_711a5c838513_16 : Rule :=
  ⟨"本条适用范围与共同条件", "农业机械维修经营者", "", "具备与维修业务相适应的维修场地，有必要的维修设施、设备和检测仪器，配备相应的维修技术人员，有安全防护和环境保护措施", .duty⟩
theorem rule_711a5c838513_16 (e : Evidence) :
    review check_711a5c838513_16 e = outcome check_711a5c838513_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_711a5c838513_16.context = .yes ∧ e.party check_711a5c838513_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_711a5c838513_16.action = .yes ∧ qualification check_711a5c838513_16 e = .yes :=
  review_iff check_711a5c838513_16 e
example : tests check_711a5c838513_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当鼓励和引导有条件的中小企业参与国防科研和生产活动；
同一主体整组行为的履行义务
-/
def check_4bdb5d66fb2b_37 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "鼓励和引导有条件的中小企业参与国防科研和生产活动", .duty⟩
theorem rule_4bdb5d66fb2b_37 (e : Evidence) :
    review check_4bdb5d66fb2b_37 e = outcome check_4bdb5d66fb2b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bdb5d66fb2b_37.context = .yes ∧ e.party check_4bdb5d66fb2b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bdb5d66fb2b_37.action = .yes ∧ qualification check_4bdb5d66fb2b_37 e = .yes :=
  review_iff check_4bdb5d66fb2b_37 e
example : tests check_4bdb5d66fb2b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当提升网络素养，规范自身使用网络的行为，引导和监督未成年人科学、文明、安全、合理使用网络和智能终端产品。
同一主体整组行为的履行义务
-/
def check_46d9e6c60d7d_12 : Rule :=
  ⟨"本条适用范围与共同条件", "未成年人的父母或者其他监护人", "", "提升网络素养，规范自身使用网络的行为，引导和监督未成年人科学、文明、安全、合理使用网络和智能终端产品", .duty⟩
theorem rule_46d9e6c60d7d_12 (e : Evidence) :
    review check_46d9e6c60d7d_12 e = outcome check_46d9e6c60d7d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d9e6c60d7d_12.context = .yes ∧ e.party check_46d9e6c60d7d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d9e6c60d7d_12.action = .yes ∧ qualification check_46d9e6c60d7d_12 e = .yes :=
  review_iff check_46d9e6c60d7d_12 e
example : tests check_46d9e6c60d7d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第五条（节选）　县级以上人民政府应当健全禁毒委员会及其办事机构，配备相应工作人员，负责禁毒委员会日常工作。
同一主体整组行为的履行义务
-/
def check_22c99d627fbe_5 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "健全禁毒委员会及其办事机构，配备相应工作人员，负责禁毒委员会日常工作", .duty⟩
theorem rule_22c99d627fbe_5 (e : Evidence) :
    review check_22c99d627fbe_5 e = outcome check_22c99d627fbe_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_5.context = .yes ∧ e.party check_22c99d627fbe_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_5.action = .yes ∧ qualification check_22c99d627fbe_5 e = .yes :=
  review_iff check_22c99d627fbe_5 e
example : tests check_22c99d627fbe_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十八条（节选）　机场、火车站、汽车站、轨道交通场站以及娱乐场所、宾馆、餐饮服务场所、洗浴场所、互联网上网服务营业场所等公共场所的经营者、管理者，应当依法加强对公共场所的管理和从业人员禁毒教育培训，在场所内显著位置、人员密集区域公布禁毒举报电话，采取多种形式开展禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_22c99d627fbe_18 : Rule :=
  ⟨"本条适用范围与共同条件", "机场、火车站、汽车站、轨道交通场站以及娱乐场所、宾馆、餐饮服务场所、洗浴场所、互联网上网服务营业场所等公共场所的经营者、管理者", "", "依法加强对公共场所的管理和从业人员禁毒教育培训，在场所内显著位置、人员密集区域公布禁毒举报电话，采取多种形式开展禁毒宣传教育", .duty⟩
theorem rule_22c99d627fbe_18 (e : Evidence) :
    review check_22c99d627fbe_18 e = outcome check_22c99d627fbe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_18.context = .yes ∧ e.party check_22c99d627fbe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_18.action = .yes ∧ qualification check_22c99d627fbe_18 e = .yes :=
  review_iff check_22c99d627fbe_18 e
example : tests check_22c99d627fbe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处应当加强社区戒毒、社区康复工作标准化建设，运用信息化、智能化手段，对吸毒人员实行分类评估、分级管理、综合干预，纳入网格化社会管理服务体系，做好社区戒毒、社区康复以及解除强制隔离戒毒人员后续照管服务等工作，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。
同一主体整组行为的履行义务
-/
def check_22c99d627fbe_35 : Rule :=
  ⟨"本条适用范围与共同条件", "乡（镇）人民政府、街道办事处", "", "加强社区戒毒、社区康复工作标准化建设，运用信息化、智能化手段，对吸毒人员实行分类评估、分级管理、综合干预，纳入网格化社会管理服务体系，做好社区戒毒、社区康复以及解除强制隔离戒毒人员后续照管服务等工作，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员", .duty⟩
theorem rule_22c99d627fbe_35 (e : Evidence) :
    review check_22c99d627fbe_35 e = outcome check_22c99d627fbe_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_35.context = .yes ∧ e.party check_22c99d627fbe_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_35.action = .yes ∧ qualification check_22c99d627fbe_35 e = .yes :=
  review_iff check_22c99d627fbe_35 e
example : tests check_22c99d627fbe_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十三条（节选）　植物新品种所有权人有权依照法律规定获得相应经济权益。
同一主体整组行为的行使权利
-/
def check_ca61f025824a_23 : Rule :=
  ⟨"本条适用范围与共同条件", "植物新品种所有权人", "", "依照法律规定获得相应经济权益", .right⟩
theorem rule_ca61f025824a_23 (e : Evidence) :
    review check_ca61f025824a_23 e = outcome check_ca61f025824a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca61f025824a_23.context = .yes ∧ e.party check_ca61f025824a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca61f025824a_23.action = .yes ∧ qualification check_ca61f025824a_23 e = .yes :=
  review_iff check_ca61f025824a_23 e
example : tests check_ca61f025824a_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十四条（节选）　县级以上人民政府国土资源、环境保护、交通运输、水利、农业、林业、卫生、安全生产监督管理、地震等部门，应当根据需要，采取多种形式，建立专业应急救援队伍。
同一主体整组行为的履行义务
-/
def check_8aee92e0b832_24 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府国土资源、环境保护、交通运输、水利、农业、林业、卫生、安全生产监督管理、地震等部门", "", "根据需要，采取多种形式，建立专业应急救援队伍", .duty⟩
theorem rule_8aee92e0b832_24 (e : Evidence) :
    review check_8aee92e0b832_24 e = outcome check_8aee92e0b832_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_24.context = .yes ∧ e.party check_8aee92e0b832_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_24.action = .yes ∧ qualification check_8aee92e0b832_24 e = .yes :=
  review_iff check_8aee92e0b832_24 e
example : tests check_8aee92e0b832_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
