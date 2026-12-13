import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第五条（节选）　国家机关、社会团体、企事业单位和其他组织及公民应当积极参与海南国际旅游岛建设，提高服务水平和公民文明素质，营造良好的人文社会环境。
适用语境与履行义务
-/
def check_9227e2f3ffe9_5 : Rule :=
  ⟨"国家机关、社会团体、企事业单位和其他组织及公民", "国家机关、社会团体、企事业单位和其他组织及公民", "", "积极参与海南国际旅游岛建设，提高服务水平和公民文明素质，营造良好的人文社会环境", .duty⟩
theorem rule_9227e2f3ffe9_5 (e : Evidence) :
    review check_9227e2f3ffe9_5 e = outcome check_9227e2f3ffe9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9227e2f3ffe9_5.context = .yes ∧ e.party check_9227e2f3ffe9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9227e2f3ffe9_5.action = .yes ∧ qualification check_9227e2f3ffe9_5 e = .yes :=
  review_iff check_9227e2f3ffe9_5 e
example : tests check_9227e2f3ffe9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第二十五条（节选）　职工代表履行职责受法律保护，任何组织和个人不得阻挠和打击报复。
适用语境与禁止行为
-/
def check_3d9a3046d31d_25 : Rule :=
  ⟨"职工代表履行职责受法律保护", "任何组织和个人", "", "阻挠和打击报复", .ban⟩
theorem rule_3d9a3046d31d_25 (e : Evidence) :
    review check_3d9a3046d31d_25 e = outcome check_3d9a3046d31d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d9a3046d31d_25.context = .yes ∧ e.party check_3d9a3046d31d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d9a3046d31d_25.action = .yes ∧ qualification check_3d9a3046d31d_25 e = .yes :=
  review_iff check_3d9a3046d31d_25 e
example : tests check_3d9a3046d31d_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二条（节选）　在本省行政区域从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究活动以及其他涉及气象的活动，应当遵守本办法。
适用语境与履行义务
-/
def check_39ea35ecfdcb_2 : Rule :=
  ⟨"在本省行政区域从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究活动以及其他涉及气象的活动", "在本省行政区域从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究活动以及其他涉及气象的活动", "", "遵守本办法", .duty⟩
theorem rule_39ea35ecfdcb_2 (e : Evidence) :
    review check_39ea35ecfdcb_2 e = outcome check_39ea35ecfdcb_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_2.context = .yes ∧ e.party check_39ea35ecfdcb_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_2.action = .yes ∧ qualification check_39ea35ecfdcb_2 e = .yes :=
  review_iff check_39ea35ecfdcb_2 e
example : tests check_39ea35ecfdcb_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第九条（节选）　气象台站的仪器、设备、设施、标志以及气象通信的电路、频道、信道等受法律保护，任何单位和个人不得擅自移动、侵占、损毁和干扰。
适用语境与禁止行为
-/
def check_39ea35ecfdcb_9 : Rule :=
  ⟨"气象台站的仪器、设备、设施、标志以及气象通信的电路、频道、信道等受法律保护", "任何单位和个人", "", "擅自移动、侵占、损毁和干扰", .ban⟩
theorem rule_39ea35ecfdcb_9 (e : Evidence) :
    review check_39ea35ecfdcb_9 e = outcome check_39ea35ecfdcb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_9.context = .yes ∧ e.party check_39ea35ecfdcb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_9.action = .yes ∧ qualification check_39ea35ecfdcb_9 e = .yes :=
  review_iff check_39ea35ecfdcb_9 e
example : tests check_39ea35ecfdcb_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十三条（节选）　气象主管机构负责组织雷电灾害的调查、统计和鉴定工作，其他部门和单位应当予以配合。
适用语境与履行义务
-/
def check_39ea35ecfdcb_23 : Rule :=
  ⟨"气象主管机构负责组织雷电灾害的调查、统计和鉴定工作", "其他部门和单位", "", "予以配合", .duty⟩
theorem rule_39ea35ecfdcb_23 (e : Evidence) :
    review check_39ea35ecfdcb_23 e = outcome check_39ea35ecfdcb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_23.context = .yes ∧ e.party check_39ea35ecfdcb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_23.action = .yes ∧ qualification check_39ea35ecfdcb_23 e = .yes :=
  review_iff check_39ea35ecfdcb_23 e
example : tests check_39ea35ecfdcb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第十四条（节选）　限期使用的商品应当标明有效期限或者安全使用期限等内容。
适用语境与履行义务
-/
def check_f748abf5ed92_14 : Rule :=
  ⟨"限期使用的商品", "限期使用的商品", "", "标明有效期限或者安全使用期限等内容", .duty⟩
theorem rule_f748abf5ed92_14 (e : Evidence) :
    review check_f748abf5ed92_14 e = outcome check_f748abf5ed92_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f748abf5ed92_14.context = .yes ∧ e.party check_f748abf5ed92_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f748abf5ed92_14.action = .yes ∧ qualification check_f748abf5ed92_14 e = .yes :=
  review_iff check_f748abf5ed92_14 e
example : tests check_f748abf5ed92_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第三十二条（节选）　电动自行车、自行车通行路面宽度从道路（不含路肩）右侧边缘线算起不得超过1.5米。
适用语境与禁止行为
-/
def check_e83476478a4d_32 : Rule :=
  ⟨"电动自行车、自行车通行路面宽度从道路（不含路肩）右侧边缘线算起", "电动自行车、自行车通行路面宽度从道路（不含路肩）右侧边缘线算起", "", "超过1.5米", .ban⟩
theorem rule_e83476478a4d_32 (e : Evidence) :
    review check_e83476478a4d_32 e = outcome check_e83476478a4d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_32.context = .yes ∧ e.party check_e83476478a4d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_32.action = .yes ∧ qualification check_e83476478a4d_32 e = .yes :=
  review_iff check_e83476478a4d_32 e
example : tests check_e83476478a4d_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
