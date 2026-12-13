import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十三条（节选）　市农业农村、林业主管部门应当推进种质资源普查、鉴定评价，根据需要建立种质资源库、种质资源保护区或者种质资源保护地；
同一主体整组行为的履行义务
-/
def check_50f12768379e_13 : Rule :=
  ⟨"本条适用范围与共同条件", "市农业农村、林业主管部门", "", "推进种质资源普查、鉴定评价，根据需要建立种质资源库、种质资源保护区或者种质资源保护地", .duty⟩
theorem rule_50f12768379e_13 (e : Evidence) :
    review check_50f12768379e_13 e = outcome check_50f12768379e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f12768379e_13.context = .yes ∧ e.party check_50f12768379e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f12768379e_13.action = .yes ∧ qualification check_50f12768379e_13 e = .yes :=
  review_iff check_50f12768379e_13 e
example : tests check_50f12768379e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第十四条（节选）　区县（自治县）农业农村部门应当对免疫证明发放进行监管。
同一主体整组行为的履行义务
-/
def check_94ba3c592b64_14 : Rule :=
  ⟨"本条适用范围与共同条件", "区县（自治县）农业农村部门", "", "对免疫证明发放进行监管", .duty⟩
theorem rule_94ba3c592b64_14 (e : Evidence) :
    review check_94ba3c592b64_14 e = outcome check_94ba3c592b64_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_14.context = .yes ∧ e.party check_94ba3c592b64_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_14.action = .yes ∧ qualification check_94ba3c592b64_14 e = .yes :=
  review_iff check_94ba3c592b64_14 e
example : tests check_94ba3c592b64_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第五条（节选）　市司法行政部门应当会同侦查机关、检察机关、审判机关（以下统称办案机关）等建立健全司法鉴定管理与使用衔接机制，加强司法鉴定信息化建设，开展信息交流与工作协调，实现许可事项、奖惩记录、诚信评价、能力评估、鉴定委托、司法鉴定人出庭作证、鉴定意见采信、司法鉴定人违法违规等信息共享和数据互联互通，规范和保障司法鉴定活动。
同一主体整组行为的履行义务
-/
def check_7ec003e486ca_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市司法行政部门", "", "会同侦查机关、检察机关、审判机关（以下统称办案机关）等建立健全司法鉴定管理与使用衔接机制，加强司法鉴定信息化建设，开展信息交流与工作协调，实现许可事项、奖惩记录、诚信评价、能力评估、鉴定委托、司法鉴定人出庭作证、鉴定意见采信、司法鉴定人违法违规等信息共享和数据互联互通，规范和保障司法鉴定活动", .duty⟩
theorem rule_7ec003e486ca_5 (e : Evidence) :
    review check_7ec003e486ca_5 e = outcome check_7ec003e486ca_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec003e486ca_5.context = .yes ∧ e.party check_7ec003e486ca_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec003e486ca_5.action = .yes ∧ qualification check_7ec003e486ca_5 e = .yes :=
  review_iff check_7ec003e486ca_5 e
example : tests check_7ec003e486ca_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十三条（节选）　网络安全和信息化主管部门应当建立健全互联网监督管理制度，加强对网络不良信息的治理，净化网络空间。
同一主体整组行为的履行义务
-/
def check_5d1e7e210deb_43 : Rule :=
  ⟨"本条适用范围与共同条件", "网络安全和信息化主管部门", "", "建立健全互联网监督管理制度，加强对网络不良信息的治理，净化网络空间", .duty⟩
theorem rule_5d1e7e210deb_43 (e : Evidence) :
    review check_5d1e7e210deb_43 e = outcome check_5d1e7e210deb_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d1e7e210deb_43.context = .yes ∧ e.party check_5d1e7e210deb_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d1e7e210deb_43.action = .yes ∧ qualification check_5d1e7e210deb_43 e = .yes :=
  review_iff check_5d1e7e210deb_43 e
example : tests check_5d1e7e210deb_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十五条（节选）　机关、群团组织、国有企业事业单位应当加强办公自动化系统、业务系统归档功能建设，并与符合国家关于网络安全、数据安全以及保密等规定的电子档案管理信息系统相衔接，实现对电子档案的全过程管理，确保电子档案来源可靠、程序规范、要素合规。
同一主体整组行为的履行义务
-/
def check_c2fc4ef72123_35 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、群团组织、国有企业事业单位", "", "加强办公自动化系统、业务系统归档功能建设，并与符合国家关于网络安全、数据安全以及保密等规定的电子档案管理信息系统相衔接，实现对电子档案的全过程管理，确保电子档案来源可靠、程序规范、要素合规", .duty⟩
theorem rule_c2fc4ef72123_35 (e : Evidence) :
    review check_c2fc4ef72123_35 e = outcome check_c2fc4ef72123_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2fc4ef72123_35.context = .yes ∧ e.party check_c2fc4ef72123_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2fc4ef72123_35.action = .yes ∧ qualification check_c2fc4ef72123_35 e = .yes :=
  review_iff check_c2fc4ef72123_35 e
example : tests check_c2fc4ef72123_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对禁毒工作的领导，将禁毒工作纳入国民经济和社会发展规划，对本级政府各部门和下级人民政府的禁毒工作开展情况进行督促和考核，并将禁毒经费列入本级财政预算，保障禁毒经费与禁毒工作需要相适应。
同一主体整组行为的履行义务
-/
def check_ed1e06f43f4a_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县（自治县）人民政府", "", "加强对禁毒工作的领导，将禁毒工作纳入国民经济和社会发展规划，对本级政府各部门和下级人民政府的禁毒工作开展情况进行督促和考核，并将禁毒经费列入本级财政预算，保障禁毒经费与禁毒工作需要相适应", .duty⟩
theorem rule_ed1e06f43f4a_5 (e : Evidence) :
    review check_ed1e06f43f4a_5 e = outcome check_ed1e06f43f4a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_5.context = .yes ∧ e.party check_ed1e06f43f4a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_5.action = .yes ∧ qualification check_ed1e06f43f4a_5 e = .yes :=
  review_iff check_ed1e06f43f4a_5 e
example : tests check_ed1e06f43f4a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第十二条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当结合各自工作对象的特点，组织开展禁毒宣传。
同一主体整组行为的履行义务
-/
def check_ed1e06f43f4a_12 : Rule :=
  ⟨"本条适用范围与共同条件", "工会、共产主义青年团、妇女联合会等人民团体", "", "结合各自工作对象的特点，组织开展禁毒宣传", .duty⟩
theorem rule_ed1e06f43f4a_12 (e : Evidence) :
    review check_ed1e06f43f4a_12 e = outcome check_ed1e06f43f4a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_12.context = .yes ∧ e.party check_ed1e06f43f4a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_12.action = .yes ∧ qualification check_ed1e06f43f4a_12 e = .yes :=
  review_iff check_ed1e06f43f4a_12 e
example : tests check_ed1e06f43f4a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第十三条（节选）　教育主管部门、学校应当将禁毒知识纳入教育教学内容，对学生进行禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_ed1e06f43f4a_13 : Rule :=
  ⟨"本条适用范围与共同条件", "教育主管部门、学校", "", "将禁毒知识纳入教育教学内容，对学生进行禁毒宣传教育", .duty⟩
theorem rule_ed1e06f43f4a_13 (e : Evidence) :
    review check_ed1e06f43f4a_13 e = outcome check_ed1e06f43f4a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_13.context = .yes ∧ e.party check_ed1e06f43f4a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_13.action = .yes ∧ qualification check_ed1e06f43f4a_13 e = .yes :=
  review_iff check_ed1e06f43f4a_13 e
example : tests check_ed1e06f43f4a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第四十五条（节选）　有关部门和单位应当给予戒毒人员必要的指导和帮助，开展职业技能培训和就业辅导，提供就业信息，拓宽就业渠道，鼓励和促进戒毒人员自谋职业、自主创业，帮助其回归社会。
同一主体整组行为的履行义务
-/
def check_ed1e06f43f4a_45 : Rule :=
  ⟨"本条适用范围与共同条件", "有关部门和单位", "", "给予戒毒人员必要的指导和帮助，开展职业技能培训和就业辅导，提供就业信息，拓宽就业渠道，鼓励和促进戒毒人员自谋职业、自主创业，帮助其回归社会", .duty⟩
theorem rule_ed1e06f43f4a_45 (e : Evidence) :
    review check_ed1e06f43f4a_45 e = outcome check_ed1e06f43f4a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_45.context = .yes ∧ e.party check_ed1e06f43f4a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_45.action = .yes ∧ qualification check_ed1e06f43f4a_45 e = .yes :=
  review_iff check_ed1e06f43f4a_45 e
example : tests check_ed1e06f43f4a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第四十八条（节选）　用人单位不得安排在社区戒毒、强制隔离戒毒、社区康复期间的吸毒成瘾人员从事上述活动。
同一主体整组行为的禁止行为
-/
def check_ed1e06f43f4a_48 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "安排在社区戒毒、强制隔离戒毒、社区康复期间的吸毒成瘾人员从事上述活动", .ban⟩
theorem rule_ed1e06f43f4a_48 (e : Evidence) :
    review check_ed1e06f43f4a_48 e = outcome check_ed1e06f43f4a_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_48.context = .yes ∧ e.party check_ed1e06f43f4a_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_48.action = .yes ∧ qualification check_ed1e06f43f4a_48 e = .yes :=
  review_iff check_ed1e06f43f4a_48 e
example : tests check_ed1e06f43f4a_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处和有条件的居民委员会、村民委员会，可以建立基层应急救援队伍并加强日常管理，及时、就近开展应急救援。
同一主体整组行为的选择办理
-/
def check_423c1931157d_29 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处和有条件的居民委员会、村民委员会", "", "建立基层应急救援队伍并加强日常管理，及时、就近开展应急救援", .choice⟩
theorem rule_423c1931157d_29 (e : Evidence) :
    review check_423c1931157d_29 e = outcome check_423c1931157d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_29.context = .yes ∧ e.party check_423c1931157d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_29.action = .yes ∧ qualification check_423c1931157d_29 e = .yes :=
  review_iff check_423c1931157d_29 e
example : tests check_423c1931157d_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十八条（节选）　突发事件的威胁和危害得到控制或者消除后，履行统一领导职责或者组织处置突发事件的人民政府应当宣布解除应急响应，停止执行本条例规定采取的应急处置措施，同时采取或者继续实施必要措施，防止发生自然灾害、事故灾难、公共卫生事件的次生、衍生事件或者重新引发社会安全事件，组织受影响地区尽快恢复社会秩序。
同一主体整组行为的履行义务
-/
def check_423c1931157d_58 : Rule :=
  ⟨"突发事件的威胁和危害得到控制或者消除后", "履行统一领导职责或者组织处置突发事件的人民政府", "", "宣布解除应急响应，停止执行本条例规定采取的应急处置措施，同时采取或者继续实施必要措施，防止发生自然灾害、事故灾难、公共卫生事件的次生、衍生事件或者重新引发社会安全事件，组织受影响地区尽快恢复社会秩序", .duty⟩
theorem rule_423c1931157d_58 (e : Evidence) :
    review check_423c1931157d_58 e = outcome check_423c1931157d_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_58.context = .yes ∧ e.party check_423c1931157d_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_58.action = .yes ∧ qualification check_423c1931157d_58 e = .yes :=
  review_iff check_423c1931157d_58 e
example : tests check_423c1931157d_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十七条（节选）　市、区县（自治县）人民政府应当建立艾滋病防治工作与禁毒工作的协调机制，组织有关部门落实针对吸毒人群的艾滋病防治措施。
同一主体整组行为的履行义务
-/
def check_bf2be12d91e4_17 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县（自治县）人民政府", "", "建立艾滋病防治工作与禁毒工作的协调机制，组织有关部门落实针对吸毒人群的艾滋病防治措施", .duty⟩
theorem rule_bf2be12d91e4_17 (e : Evidence) :
    review check_bf2be12d91e4_17 e = outcome check_bf2be12d91e4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2be12d91e4_17.context = .yes ∧ e.party check_bf2be12d91e4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2be12d91e4_17.action = .yes ∧ qualification check_bf2be12d91e4_17 e = .yes :=
  review_iff check_bf2be12d91e4_17 e
example : tests check_bf2be12d91e4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十四条（节选）　住房城乡建设、交通运输、公安、卫生健康、应急管理等部门和运营单位应当加强轨道交通安全教育和宣传，培养公众安全防范意识和自救互救意识，引导理性应对突发事件。
同一主体整组行为的履行义务
-/
def check_ffbbccced29c_54 : Rule :=
  ⟨"本条适用范围与共同条件", "住房城乡建设、交通运输、公安、卫生健康、应急管理等部门和运营单位", "", "加强轨道交通安全教育和宣传，培养公众安全防范意识和自救互救意识，引导理性应对突发事件", .duty⟩
theorem rule_ffbbccced29c_54 (e : Evidence) :
    review check_ffbbccced29c_54 e = outcome check_ffbbccced29c_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffbbccced29c_54.context = .yes ∧ e.party check_ffbbccced29c_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffbbccced29c_54.action = .yes ∧ qualification check_ffbbccced29c_54 e = .yes :=
  review_iff check_ffbbccced29c_54 e
example : tests check_ffbbccced29c_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
