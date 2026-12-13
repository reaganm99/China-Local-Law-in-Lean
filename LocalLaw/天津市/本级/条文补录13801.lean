import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七条（节选）　不动产单元应当有唯一编码。
适用语境与履行义务
-/
def check_33d26e8efb13_7 : Rule :=
  ⟨"不动产单元", "不动产单元", "", "有唯一编码", .duty⟩
theorem rule_33d26e8efb13_7 (e : Evidence) :
    review check_33d26e8efb13_7 e = outcome check_33d26e8efb13_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_33d26e8efb13_7.context = .yes ∧ e.party check_33d26e8efb13_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33d26e8efb13_7.action = .yes ∧ qualification check_33d26e8efb13_7 e = .yes :=
  review_iff check_33d26e8efb13_7 e
example : tests check_33d26e8efb13_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十七条（节选）　不动产登记簿应当由不动产登记机构永久保存，并采用电子介质，进行异地备份，具有唯一、确定的纸质转化形式。
适用语境与履行义务
-/
def check_33d26e8efb13_67 : Rule :=
  ⟨"不动产登记簿", "不动产登记簿", "", "由不动产登记机构永久保存，并采用电子介质，进行异地备份，具有唯一、确定的纸质转化形式", .duty⟩
theorem rule_33d26e8efb13_67 (e : Evidence) :
    review check_33d26e8efb13_67 e = outcome check_33d26e8efb13_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_33d26e8efb13_67.context = .yes ∧ e.party check_33d26e8efb13_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33d26e8efb13_67.action = .yes ∧ qualification check_33d26e8efb13_67 e = .yes :=
  review_iff check_33d26e8efb13_67 e
example : tests check_33d26e8efb13_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十三条（节选）　市和相关区人民政府应当巩固结对帮扶困难村成果，加强农村低收入人口动态监测，建立长效机制持续推进产业发展，实现结对帮扶成果和乡村振兴有效衔接。
适用语境与履行义务
-/
def check_a8975c7c9aa4_63 : Rule :=
  ⟨"市和相关区人民政府", "市和相关区人民政府", "", "巩固结对帮扶困难村成果，加强农村低收入人口动态监测，建立长效机制持续推进产业发展，实现结对帮扶成果和乡村振兴有效衔接", .duty⟩
theorem rule_a8975c7c9aa4_63 (e : Evidence) :
    review check_a8975c7c9aa4_63 e = outcome check_a8975c7c9aa4_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8975c7c9aa4_63.context = .yes ∧ e.party check_a8975c7c9aa4_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8975c7c9aa4_63.action = .yes ∧ qualification check_a8975c7c9aa4_63 e = .yes :=
  review_iff check_a8975c7c9aa4_63 e
example : tests check_a8975c7c9aa4_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第七条（节选）　本市开展人工影响天气工作应当加强与北京市、河北省等周边地区协作，合作开展空中云水资源开发利用研究，实行区域间的动态监测和联防联控，提高人工影响天气作业效果。
适用语境与履行义务
-/
def check_f6cb13ad1e55_7 : Rule :=
  ⟨"本市开展人工影响天气工作", "本市开展人工影响天气工作", "", "加强与北京市、河北省等周边地区协作，合作开展空中云水资源开发利用研究，实行区域间的动态监测和联防联控，提高人工影响天气作业效果", .duty⟩
theorem rule_f6cb13ad1e55_7 (e : Evidence) :
    review check_f6cb13ad1e55_7 e = outcome check_f6cb13ad1e55_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6cb13ad1e55_7.context = .yes ∧ e.party check_f6cb13ad1e55_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6cb13ad1e55_7.action = .yes ∧ qualification check_f6cb13ad1e55_7 e = .yes :=
  review_iff check_f6cb13ad1e55_7 e
example : tests check_f6cb13ad1e55_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十八条（节选）　任何单位和个人不得违反国家和本市规定的收费项目、标准和范围，对中小企业增设收费项目、提高收费标准、扩大收费范围或者改变计费方式。
适用语境与禁止行为
-/
def check_fd08311c2ccb_48 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "违反国家和本市规定的收费项目、标准和范围，对中小企业增设收费项目、提高收费标准、扩大收费范围或者改变计费方式", .ban⟩
theorem rule_fd08311c2ccb_48 (e : Evidence) :
    review check_fd08311c2ccb_48 e = outcome check_fd08311c2ccb_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd08311c2ccb_48.context = .yes ∧ e.party check_fd08311c2ccb_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd08311c2ccb_48.action = .yes ∧ qualification check_fd08311c2ccb_48 e = .yes :=
  review_iff check_fd08311c2ccb_48 e
example : tests check_fd08311c2ccb_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第二十九条（节选）　有关部门应当引导和监督场馆单位和会展服务单位提升服务质量，完善收费机制，明确收费标准，降低来津办展参展成本。
适用语境与履行义务
-/
def check_cadd6af4b158_29 : Rule :=
  ⟨"有关部门", "有关部门", "", "引导和监督场馆单位和会展服务单位提升服务质量，完善收费机制，明确收费标准，降低来津办展参展成本", .duty⟩
theorem rule_cadd6af4b158_29 (e : Evidence) :
    review check_cadd6af4b158_29 e = outcome check_cadd6af4b158_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadd6af4b158_29.context = .yes ∧ e.party check_cadd6af4b158_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadd6af4b158_29.action = .yes ∧ qualification check_cadd6af4b158_29 e = .yes :=
  review_iff check_cadd6af4b158_29 e
example : tests check_cadd6af4b158_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第三十条（节选）　城市管理部门应当依法为展会设立户外广告提供支持和便利服务。
适用语境与履行义务
-/
def check_cadd6af4b158_30 : Rule :=
  ⟨"城市管理部门", "城市管理部门", "", "依法为展会设立户外广告提供支持和便利服务", .duty⟩
theorem rule_cadd6af4b158_30 (e : Evidence) :
    review check_cadd6af4b158_30 e = outcome check_cadd6af4b158_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadd6af4b158_30.context = .yes ∧ e.party check_cadd6af4b158_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadd6af4b158_30.action = .yes ∧ qualification check_cadd6af4b158_30 e = .yes :=
  review_iff check_cadd6af4b158_30 e
example : tests check_cadd6af4b158_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三条（节选）　天开高教科创园建设和发展应当坚持党的领导，坚持科技创新和产业创新融合发展，畅通教育、科技、人才的良性循环，促进创新链产业链供应链资金链人才链深度融合，努力盘活存量、培育增量、提升质量，一体推进科技创新、产业焕新、城市更新，建设科技创新策源地、科研成果孵化器、科创服务生态圈，成为新质生产力发展的领航区。
适用语境与履行义务
-/
def check_02801c824f6b_3 : Rule :=
  ⟨"天开高教科创园建设和发展", "天开高教科创园建设和发展", "", "坚持党的领导，坚持科技创新和产业创新融合发展，畅通教育、科技、人才的良性循环，促进创新链产业链供应链资金链人才链深度融合，努力盘活存量、培育增量、提升质量，一体推进科技创新、产业焕新、城市更新，建设科技创新策源地、科研成果孵化器、科创服务生态圈，成为新质生产力发展的领航区", .duty⟩
theorem rule_02801c824f6b_3 (e : Evidence) :
    review check_02801c824f6b_3 e = outcome check_02801c824f6b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_02801c824f6b_3.context = .yes ∧ e.party check_02801c824f6b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02801c824f6b_3.action = .yes ∧ qualification check_02801c824f6b_3 e = .yes :=
  review_iff check_02801c824f6b_3 e
example : tests check_02801c824f6b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十四条（节选）　网络、电信运营者应当遵法崇德，承担社会责任，开展网络公益活动，净化网络环境，依法保护信息安全。
适用语境与履行义务
-/
def check_11b3d906f18f_34 : Rule :=
  ⟨"网络、电信运营者", "网络、电信运营者", "", "遵法崇德，承担社会责任，开展网络公益活动，净化网络环境，依法保护信息安全", .duty⟩
theorem rule_11b3d906f18f_34 (e : Evidence) :
    review check_11b3d906f18f_34 e = outcome check_11b3d906f18f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b3d906f18f_34.context = .yes ∧ e.party check_11b3d906f18f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b3d906f18f_34.action = .yes ∧ qualification check_11b3d906f18f_34 e = .yes :=
  review_iff check_11b3d906f18f_34 e
example : tests check_11b3d906f18f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第六条（节选）　有关部门和单位应当予以配合。
适用语境与履行义务
-/
def check_dfe24e93943f_6 : Rule :=
  ⟨"有关部门和单位", "有关部门和单位", "", "予以配合", .duty⟩
theorem rule_dfe24e93943f_6 (e : Evidence) :
    review check_dfe24e93943f_6 e = outcome check_dfe24e93943f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfe24e93943f_6.context = .yes ∧ e.party check_dfe24e93943f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfe24e93943f_6.action = .yes ∧ qualification check_dfe24e93943f_6 e = .yes :=
  review_iff check_dfe24e93943f_6 e
example : tests check_dfe24e93943f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五十一条（节选）　在省际交界区域进行公路养护作业，应当统筹安排养护作业计划。
适用语境与履行义务
-/
def check_14204e7dde11_51 : Rule :=
  ⟨"在省际交界区域进行公路养护作业", "在省际交界区域进行公路养护作业", "", "统筹安排养护作业计划", .duty⟩
theorem rule_14204e7dde11_51 (e : Evidence) :
    review check_14204e7dde11_51 e = outcome check_14204e7dde11_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_14204e7dde11_51.context = .yes ∧ e.party check_14204e7dde11_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14204e7dde11_51.action = .yes ∧ qualification check_14204e7dde11_51 e = .yes :=
  review_iff check_14204e7dde11_51 e
example : tests check_14204e7dde11_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第二十三条（节选）　经营者应当在规定的期限内销售。
适用语境与履行义务
-/
def check_adb92337add6_23 : Rule :=
  ⟨"经营者", "经营者", "", "在规定的期限内销售", .duty⟩
theorem rule_adb92337add6_23 (e : Evidence) :
    review check_adb92337add6_23 e = outcome check_adb92337add6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_adb92337add6_23.context = .yes ∧ e.party check_adb92337add6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adb92337add6_23.action = .yes ∧ qualification check_adb92337add6_23 e = .yes :=
  review_iff check_adb92337add6_23 e
example : tests check_adb92337add6_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十三条（节选）　选区可以按生产单位、工作单位和居住状况划分若干选民小组。
适用语境与选择办理
-/
def check_6c08b68ed8d9_13 : Rule :=
  ⟨"选区", "选区", "", "按生产单位、工作单位和居住状况划分若干选民小组", .choice⟩
theorem rule_6c08b68ed8d9_13 (e : Evidence) :
    review check_6c08b68ed8d9_13 e = outcome check_6c08b68ed8d9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c08b68ed8d9_13.context = .yes ∧ e.party check_6c08b68ed8d9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c08b68ed8d9_13.action = .yes ∧ qualification check_6c08b68ed8d9_13 e = .yes :=
  review_iff check_6c08b68ed8d9_13 e
example : tests check_6c08b68ed8d9_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十条（节选）　华侨申请回国来本市定居的，可以由本人或者经由国内亲属向市侨务部门申领《华侨回国来津定居证》。
适用语境与选择办理
-/
def check_afcb3a1cbe7d_10 : Rule :=
  ⟨"华侨申请回国来本市定居的", "华侨申请回国来本市定居的", "", "由本人或者经由国内亲属向市侨务部门申领《华侨回国来津定居证》", .choice⟩
theorem rule_afcb3a1cbe7d_10 (e : Evidence) :
    review check_afcb3a1cbe7d_10 e = outcome check_afcb3a1cbe7d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcb3a1cbe7d_10.context = .yes ∧ e.party check_afcb3a1cbe7d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcb3a1cbe7d_10.action = .yes ∧ qualification check_afcb3a1cbe7d_10 e = .yes :=
  review_iff check_afcb3a1cbe7d_10 e
example : tests check_afcb3a1cbe7d_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十七条（节选）　任何单位和个人有权对历史文化名城保护工作提出意见，对破坏保护对象以及其他违反历史文化名城保护相关法律法规的行为进行投诉、举报。
适用语境与行使权利
-/
def check_cb0a147a2168_47 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对历史文化名城保护工作提出意见，对破坏保护对象以及其他违反历史文化名城保护相关法律法规的行为进行投诉、举报", .right⟩
theorem rule_cb0a147a2168_47 (e : Evidence) :
    review check_cb0a147a2168_47 e = outcome check_cb0a147a2168_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb0a147a2168_47.context = .yes ∧ e.party check_cb0a147a2168_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb0a147a2168_47.action = .yes ∧ qualification check_cb0a147a2168_47 e = .yes :=
  review_iff check_cb0a147a2168_47 e
example : tests check_cb0a147a2168_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十八条（节选）　历史风貌建筑的所有权人、经营管理人和使用人应当保证历史风貌建筑的结构安全，合理使用，保持整洁美观和原有风貌。
适用语境与履行义务
-/
def check_69180cb24895_18 : Rule :=
  ⟨"历史风貌建筑的所有权人、经营管理人和使用人", "历史风貌建筑的所有权人、经营管理人和使用人", "", "保证历史风貌建筑的结构安全，合理使用，保持整洁美观和原有风貌", .duty⟩
theorem rule_69180cb24895_18 (e : Evidence) :
    review check_69180cb24895_18 e = outcome check_69180cb24895_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_69180cb24895_18.context = .yes ∧ e.party check_69180cb24895_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69180cb24895_18.action = .yes ∧ qualification check_69180cb24895_18 e = .yes :=
  review_iff check_69180cb24895_18 e
example : tests check_69180cb24895_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十七条（节选）　对历史风貌建筑进行修缮、装饰装修，历史风貌建筑的所有权人、经营管理人应当委托专业设计、施工单位实施。
适用语境与履行义务
-/
def check_69180cb24895_27 : Rule :=
  ⟨"对历史风貌建筑进行修缮、装饰装修", "历史风貌建筑的所有权人、经营管理人", "", "委托专业设计、施工单位实施", .duty⟩
theorem rule_69180cb24895_27 (e : Evidence) :
    review check_69180cb24895_27 e = outcome check_69180cb24895_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_69180cb24895_27.context = .yes ∧ e.party check_69180cb24895_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69180cb24895_27.action = .yes ∧ qualification check_69180cb24895_27 e = .yes :=
  review_iff check_69180cb24895_27 e
example : tests check_69180cb24895_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十四条（节选）　个人用餐应当按需合理点餐、适量取餐、文明节约用餐，践行“光盘行动”。
适用语境与履行义务
-/
def check_6a6e1f1f0643_24 : Rule :=
  ⟨"个人用餐", "个人用餐", "", "按需合理点餐、适量取餐、文明节约用餐，践行“光盘行动”", .duty⟩
theorem rule_6a6e1f1f0643_24 (e : Evidence) :
    review check_6a6e1f1f0643_24 e = outcome check_6a6e1f1f0643_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a6e1f1f0643_24.context = .yes ∧ e.party check_6a6e1f1f0643_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a6e1f1f0643_24.action = .yes ∧ qualification check_6a6e1f1f0643_24 e = .yes :=
  review_iff check_6a6e1f1f0643_24 e
example : tests check_6a6e1f1f0643_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十四条（节选）　农业投入品及其包装物的生产、销售、回收、处理应当符合国家规定。
适用语境与履行义务
-/
def check_3edf90c2581f_24 : Rule :=
  ⟨"农业投入品及其包装物的生产、销售、回收、处理", "农业投入品及其包装物的生产、销售、回收、处理", "", "符合国家规定", .duty⟩
theorem rule_3edf90c2581f_24 (e : Evidence) :
    review check_3edf90c2581f_24 e = outcome check_3edf90c2581f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3edf90c2581f_24.context = .yes ∧ e.party check_3edf90c2581f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3edf90c2581f_24.action = .yes ∧ qualification check_3edf90c2581f_24 e = .yes :=
  review_iff check_3edf90c2581f_24 e
example : tests check_3edf90c2581f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十条（节选）　学校应当拒绝与教育教学活动无关的人员和车辆进入学校。
适用语境与履行义务
-/
def check_3812ede41d41_10 : Rule :=
  ⟨"学校", "学校", "", "拒绝与教育教学活动无关的人员和车辆进入学校", .duty⟩
theorem rule_3812ede41d41_10 (e : Evidence) :
    review check_3812ede41d41_10 e = outcome check_3812ede41d41_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3812ede41d41_10.context = .yes ∧ e.party check_3812ede41d41_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3812ede41d41_10.action = .yes ∧ qualification check_3812ede41d41_10 e = .yes :=
  review_iff check_3812ede41d41_10 e
example : tests check_3812ede41d41_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三条（节选）　本市各级人民代表大会代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_05ecc0f8c64e_3 : Rule :=
  ⟨"本市各级人民代表大会代表", "本市各级人民代表大会代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_05ecc0f8c64e_3 (e : Evidence) :
    review check_05ecc0f8c64e_3 e = outcome check_05ecc0f8c64e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_05ecc0f8c64e_3.context = .yes ∧ e.party check_05ecc0f8c64e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05ecc0f8c64e_3.action = .yes ∧ qualification check_05ecc0f8c64e_3 e = .yes :=
  review_iff check_05ecc0f8c64e_3 e
example : tests check_05ecc0f8c64e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十四条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见，反映人民群众的意见和要求。
适用语境与行使权利
-/
def check_05ecc0f8c64e_34 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间", "代表在本级人民代表大会闭会期间", "", "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见，反映人民群众的意见和要求", .right⟩
theorem rule_05ecc0f8c64e_34 (e : Evidence) :
    review check_05ecc0f8c64e_34 e = outcome check_05ecc0f8c64e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_05ecc0f8c64e_34.context = .yes ∧ e.party check_05ecc0f8c64e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05ecc0f8c64e_34.action = .yes ∧ qualification check_05ecc0f8c64e_34 e = .yes :=
  review_iff check_05ecc0f8c64e_34 e
example : tests check_05ecc0f8c64e_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第二十四条（节选）　接到征召通知的预备役人员应当按照通知要求，准时到指定地点报到。
适用语境与履行义务
-/
def check_3a0d0d1d67c3_24 : Rule :=
  ⟨"接到征召通知的预备役人员", "接到征召通知的预备役人员", "", "按照通知要求，准时到指定地点报到", .duty⟩
theorem rule_3a0d0d1d67c3_24 (e : Evidence) :
    review check_3a0d0d1d67c3_24 e = outcome check_3a0d0d1d67c3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a0d0d1d67c3_24.context = .yes ∧ e.party check_3a0d0d1d67c3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a0d0d1d67c3_24.action = .yes ∧ qualification check_3a0d0d1d67c3_24 e = .yes :=
  review_iff check_3a0d0d1d67c3_24 e
example : tests check_3a0d0d1d67c3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十一条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_20c636b1e497_11 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_20c636b1e497_11 (e : Evidence) :
    review check_20c636b1e497_11 e = outcome check_20c636b1e497_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_20c636b1e497_11.context = .yes ∧ e.party check_20c636b1e497_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20c636b1e497_11.action = .yes ∧ qualification check_20c636b1e497_11 e = .yes :=
  review_iff check_20c636b1e497_11 e
example : tests check_20c636b1e497_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十二条（节选）　居民委员会成员可以兼任所分管的工作委员会的成员。
适用语境与选择办理
-/
def check_20c636b1e497_22 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任所分管的工作委员会的成员", .choice⟩
theorem rule_20c636b1e497_22 (e : Evidence) :
    review check_20c636b1e497_22 e = outcome check_20c636b1e497_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_20c636b1e497_22.context = .yes ∧ e.party check_20c636b1e497_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20c636b1e497_22.action = .yes ∧ qualification check_20c636b1e497_22 e = .yes :=
  review_iff check_20c636b1e497_22 e
example : tests check_20c636b1e497_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第八条（节选）　市卫生计生行政部门应当将所批准和指定的婚检机构名单予以公告。
适用语境与履行义务
-/
def check_2f6c88a4c174_8 : Rule :=
  ⟨"市卫生计生行政部门", "市卫生计生行政部门", "", "将所批准和指定的婚检机构名单予以公告", .duty⟩
theorem rule_2f6c88a4c174_8 (e : Evidence) :
    review check_2f6c88a4c174_8 e = outcome check_2f6c88a4c174_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f6c88a4c174_8.context = .yes ∧ e.party check_2f6c88a4c174_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f6c88a4c174_8.action = .yes ∧ qualification check_2f6c88a4c174_8 e = .yes :=
  review_iff check_2f6c88a4c174_8 e
example : tests check_2f6c88a4c174_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第二十二条（节选）　对新开辟的线路，线路经营权期限届满需要重新确定经营者的线路，或者其他需要重新确定经营者的线路，应当通过招投标方式授予线路经营权。
适用语境与履行义务
-/
def check_1c2db3962bd1_22 : Rule :=
  ⟨"对新开辟的线路，线路经营权期限届满需要重新确定经营者的线路，或者其他需要重新确定经营者的线路", "对新开辟的线路，线路经营权期限届满需要重新确定经营者的线路，或者其他需要重新确定经营者的线路", "", "通过招投标方式授予线路经营权", .duty⟩
theorem rule_1c2db3962bd1_22 (e : Evidence) :
    review check_1c2db3962bd1_22 e = outcome check_1c2db3962bd1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c2db3962bd1_22.context = .yes ∧ e.party check_1c2db3962bd1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c2db3962bd1_22.action = .yes ∧ qualification check_1c2db3962bd1_22 e = .yes :=
  review_iff check_1c2db3962bd1_22 e
example : tests check_1c2db3962bd1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十三条（节选）　学校、幼儿园应当重点关注留守未成年人和困境未成年人的特殊需求，指导其父母或者其他监护人实施家庭教育。
适用语境与履行义务
-/
def check_c3fd5a83cc88_33 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "重点关注留守未成年人和困境未成年人的特殊需求，指导其父母或者其他监护人实施家庭教育", .duty⟩
theorem rule_c3fd5a83cc88_33 (e : Evidence) :
    review check_c3fd5a83cc88_33 e = outcome check_c3fd5a83cc88_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3fd5a83cc88_33.context = .yes ∧ e.party check_c3fd5a83cc88_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3fd5a83cc88_33.action = .yes ∧ qualification check_c3fd5a83cc88_33 e = .yes :=
  review_iff check_c3fd5a83cc88_33 e
example : tests check_c3fd5a83cc88_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十三条（节选）　有清真饮食习惯的少数民族人员较多，需要集体就餐的学校、养老机构及其他机关、团体、企业事业单位和组织，应当设立清真食堂或者清真灶。
适用语境与履行义务
-/
def check_ff8bfe264e50_13 : Rule :=
  ⟨"有清真饮食习惯的少数民族人员较多，需要集体就餐的学校、养老机构及其他机关、团体、企业事业单位和组织", "有清真饮食习惯的少数民族人员较多，需要集体就餐的学校、养老机构及其他机关、团体、企业事业单位和组织", "", "设立清真食堂或者清真灶", .duty⟩
theorem rule_ff8bfe264e50_13 (e : Evidence) :
    review check_ff8bfe264e50_13 e = outcome check_ff8bfe264e50_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff8bfe264e50_13.context = .yes ∧ e.party check_ff8bfe264e50_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff8bfe264e50_13.action = .yes ∧ qualification check_ff8bfe264e50_13 e = .yes :=
  review_iff check_ff8bfe264e50_13 e
example : tests check_ff8bfe264e50_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二十九条（节选）　建设工程的投资估算、初步设计概算、施工图预算、招标控制价，应当按照国家和本市建设工程造价计价依据进行编制。
适用语境与履行义务
-/
def check_11269947277d_29 : Rule :=
  ⟨"建设工程的投资估算、初步设计概算、施工图预算、招标控制价", "建设工程的投资估算、初步设计概算、施工图预算、招标控制价", "", "按照国家和本市建设工程造价计价依据进行编制", .duty⟩
theorem rule_11269947277d_29 (e : Evidence) :
    review check_11269947277d_29 e = outcome check_11269947277d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_11269947277d_29.context = .yes ∧ e.party check_11269947277d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11269947277d_29.action = .yes ∧ qualification check_11269947277d_29 e = .yes :=
  review_iff check_11269947277d_29 e
example : tests check_11269947277d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第九条（节选）　建设单位或者其委托的专业单位，应当在施工前对施工影响范围内建筑物、构筑物、管线、设施的倾斜、沉降、开裂及损坏情况进行现状调查，形成调查报告，并在施工过程中委托工程监测单位进行监测。
适用语境与履行义务
-/
def check_a0e88c5e36be_9 : Rule :=
  ⟨"建设单位或者其委托的专业单位", "建设单位或者其委托的专业单位", "", "在施工前对施工影响范围内建筑物、构筑物、管线、设施的倾斜、沉降、开裂及损坏情况进行现状调查，形成调查报告，并在施工过程中委托工程监测单位进行监测", .duty⟩
theorem rule_a0e88c5e36be_9 (e : Evidence) :
    review check_a0e88c5e36be_9 e = outcome check_a0e88c5e36be_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0e88c5e36be_9.context = .yes ∧ e.party check_a0e88c5e36be_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0e88c5e36be_9.action = .yes ∧ qualification check_a0e88c5e36be_9 e = .yes :=
  review_iff check_a0e88c5e36be_9 e
example : tests check_a0e88c5e36be_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第四条（节选）　公民应当自觉按照法律法规的规定接受征集。
适用语境与履行义务
-/
def check_944667664713_4 : Rule :=
  ⟨"公民", "公民", "", "自觉按照法律法规的规定接受征集", .duty⟩
theorem rule_944667664713_4 (e : Evidence) :
    review check_944667664713_4 e = outcome check_944667664713_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_944667664713_4.context = .yes ∧ e.party check_944667664713_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_944667664713_4.action = .yes ∧ qualification check_944667664713_4 e = .yes :=
  review_iff check_944667664713_4 e
example : tests check_944667664713_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第二十一条（节选）　市和区、县人民政府对控制吸烟工作监测评估、科学研究、宣传教育、行为干预、人员培训、监督管理等工作所需经费应当予以保障。
适用语境与履行义务
-/
def check_50f9571e3ab5_21 : Rule :=
  ⟨"市和区、县人民政府对控制吸烟工作监测评估、科学研究、宣传教育、行为干预、人员培训、监督管理等工作所需经费", "市和区、县人民政府对控制吸烟工作监测评估、科学研究、宣传教育、行为干预、人员培训、监督管理等工作所需经费", "", "予以保障", .duty⟩
theorem rule_50f9571e3ab5_21 (e : Evidence) :
    review check_50f9571e3ab5_21 e = outcome check_50f9571e3ab5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f9571e3ab5_21.context = .yes ∧ e.party check_50f9571e3ab5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f9571e3ab5_21.action = .yes ∧ qualification check_50f9571e3ab5_21 e = .yes :=
  review_iff check_50f9571e3ab5_21 e
example : tests check_50f9571e3ab5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十四条（节选）　项目建议书应当初步分析项目建设的必要性和依据、拟建地点、拟建规模、投资估算、资金筹措以及经济效益和社会效益。
适用语境与履行义务
-/
def check_b1a2fea0e82d_14 : Rule :=
  ⟨"项目建议书", "项目建议书", "", "初步分析项目建设的必要性和依据、拟建地点、拟建规模、投资估算、资金筹措以及经济效益和社会效益", .duty⟩
theorem rule_b1a2fea0e82d_14 (e : Evidence) :
    review check_b1a2fea0e82d_14 e = outcome check_b1a2fea0e82d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1a2fea0e82d_14.context = .yes ∧ e.party check_b1a2fea0e82d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1a2fea0e82d_14.action = .yes ∧ qualification check_b1a2fea0e82d_14 e = .yes :=
  review_iff check_b1a2fea0e82d_14 e
example : tests check_b1a2fea0e82d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十条（节选）　旅游资源丰富的区人民政府应当根据市旅游发展规划和本区发展全域旅游的实际需要，结合地方旅游资源状况和特色，组织编制本区旅游发展规划。
适用语境与履行义务
-/
def check_5945dc7423fb_10 : Rule :=
  ⟨"旅游资源丰富的区人民政府", "旅游资源丰富的区人民政府", "", "根据市旅游发展规划和本区发展全域旅游的实际需要，结合地方旅游资源状况和特色，组织编制本区旅游发展规划", .duty⟩
theorem rule_5945dc7423fb_10 (e : Evidence) :
    review check_5945dc7423fb_10 e = outcome check_5945dc7423fb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5945dc7423fb_10.context = .yes ∧ e.party check_5945dc7423fb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5945dc7423fb_10.action = .yes ∧ qualification check_5945dc7423fb_10 e = .yes :=
  review_iff check_5945dc7423fb_10 e
example : tests check_5945dc7423fb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第八条（节选）　有关部门接到涉及未成年人的检举、控告或者报告，应当依法及时受理、处置，并以适当方式将处理结果告知相关单位和人员。
适用语境与履行义务
-/
def check_e3984df81cb9_8 : Rule :=
  ⟨"有关部门接到涉及未成年人的检举、控告或者报告", "有关部门接到涉及未成年人的检举、控告或者报告", "", "依法及时受理、处置，并以适当方式将处理结果告知相关单位和人员", .duty⟩
theorem rule_e3984df81cb9_8 (e : Evidence) :
    review check_e3984df81cb9_8 e = outcome check_e3984df81cb9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3984df81cb9_8.context = .yes ∧ e.party check_e3984df81cb9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3984df81cb9_8.action = .yes ∧ qualification check_e3984df81cb9_8 e = .yes :=
  review_iff check_e3984df81cb9_8 e
example : tests check_e3984df81cb9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第八条（节选）　鼓励单位和个人对违反本条例的违法行为向生态环境等有关部门进行举报，查证属实的，生态环境等有关部门应当按照规定给予奖励。
适用语境与履行义务
-/
def check_2f951d25b636_8 : Rule :=
  ⟨"鼓励单位和个人对违反本条例的违法行为向生态环境等有关部门进行举报，查证属实的", "生态环境等有关部门", "", "按照规定给予奖励", .duty⟩
theorem rule_2f951d25b636_8 (e : Evidence) :
    review check_2f951d25b636_8 e = outcome check_2f951d25b636_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f951d25b636_8.context = .yes ∧ e.party check_2f951d25b636_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f951d25b636_8.action = .yes ∧ qualification check_2f951d25b636_8 e = .yes :=
  review_iff check_2f951d25b636_8 e
example : tests check_2f951d25b636_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第八条（节选）　因实施城乡建设规划确需占用监测预报站（点）或者影响监测环境的，建设单位应当事先征求市和区农业、林业行政主管部门意见，并承担迁建、改建或者补偿费用。
适用语境与履行义务
-/
def check_ecb1b01eda90_8 : Rule :=
  ⟨"因实施城乡建设规划确需占用监测预报站（点）或者影响监测环境的", "建设单位", "", "事先征求市和区农业、林业行政主管部门意见，并承担迁建、改建或者补偿费用", .duty⟩
theorem rule_ecb1b01eda90_8 (e : Evidence) :
    review check_ecb1b01eda90_8 e = outcome check_ecb1b01eda90_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecb1b01eda90_8.context = .yes ∧ e.party check_ecb1b01eda90_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecb1b01eda90_8.action = .yes ∧ qualification check_ecb1b01eda90_8 e = .yes :=
  review_iff check_ecb1b01eda90_8 e
example : tests check_ecb1b01eda90_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十条（节选）　对查封、扣押的涉案财物，应当妥善保管。
适用语境与履行义务
-/
def check_faf73ea8e947_60 : Rule :=
  ⟨"对查封、扣押的涉案财物", "对查封、扣押的涉案财物", "", "妥善保管", .duty⟩
theorem rule_faf73ea8e947_60 (e : Evidence) :
    review check_faf73ea8e947_60 e = outcome check_faf73ea8e947_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_faf73ea8e947_60.context = .yes ∧ e.party check_faf73ea8e947_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faf73ea8e947_60.action = .yes ∧ qualification check_faf73ea8e947_60 e = .yes :=
  review_iff check_faf73ea8e947_60 e
example : tests check_faf73ea8e947_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十八条（节选）　在市管河道以外的区界河或者跨区河道管理范围内，修建排水、阻水、引水、蓄水工程以及河道整治工程，应当经有关各方达成一致。
适用语境与履行义务
-/
def check_f3f9cd133403_18 : Rule :=
  ⟨"在市管河道以外的区界河或者跨区河道管理范围内，修建排水、阻水、引水、蓄水工程以及河道整治工程", "在市管河道以外的区界河或者跨区河道管理范围内，修建排水、阻水、引水、蓄水工程以及河道整治工程", "", "经有关各方达成一致", .duty⟩
theorem rule_f3f9cd133403_18 (e : Evidence) :
    review check_f3f9cd133403_18 e = outcome check_f3f9cd133403_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3f9cd133403_18.context = .yes ∧ e.party check_f3f9cd133403_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3f9cd133403_18.action = .yes ∧ qualification check_f3f9cd133403_18 e = .yes :=
  review_iff check_f3f9cd133403_18 e
example : tests check_f3f9cd133403_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十五条（节选）　市和区人民政府及其有关部门应当依法加强对地图编制、出版、展示、登载、生产、销售、进出口和互联网地图服务等活动的监督管理。
适用语境与履行义务
-/
def check_fdd73ddfb5d6_35 : Rule :=
  ⟨"市和区人民政府及其有关部门", "市和区人民政府及其有关部门", "", "依法加强对地图编制、出版、展示、登载、生产、销售、进出口和互联网地图服务等活动的监督管理", .duty⟩
theorem rule_fdd73ddfb5d6_35 (e : Evidence) :
    review check_fdd73ddfb5d6_35 e = outcome check_fdd73ddfb5d6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdd73ddfb5d6_35.context = .yes ∧ e.party check_fdd73ddfb5d6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdd73ddfb5d6_35.action = .yes ∧ qualification check_fdd73ddfb5d6_35 e = .yes :=
  review_iff check_fdd73ddfb5d6_35 e
example : tests check_fdd73ddfb5d6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十二条（节选）　招标、拍卖或者挂牌方式出让海域使用权，其出让底价不得低于国家规定的海域使用金标准。
适用语境与禁止行为
-/
def check_8d1b01266d62_32 : Rule :=
  ⟨"招标、拍卖或者挂牌方式出让海域使用权", "其出让底价", "", "低于国家规定的海域使用金标准", .ban⟩
theorem rule_8d1b01266d62_32 (e : Evidence) :
    review check_8d1b01266d62_32 e = outcome check_8d1b01266d62_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d1b01266d62_32.context = .yes ∧ e.party check_8d1b01266d62_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d1b01266d62_32.action = .yes ∧ qualification check_8d1b01266d62_32 e = .yes :=
  review_iff check_8d1b01266d62_32 e
example : tests check_8d1b01266d62_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十九条（节选）　经营者提供不违反法律强制性规定的瑕疵商品或者服务，应当事先明确告知消费者。
限定方式与履行义务
-/
def check_25aa9dd86caf_19 : Rule :=
  ⟨"经营者提供不违反法律强制性规定的瑕疵商品或者服务", "经营者提供不违反法律强制性规定的瑕疵商品或者服务", "事先", "明确告知消费者", .duty⟩
theorem rule_25aa9dd86caf_19 (e : Evidence) :
    review check_25aa9dd86caf_19 e = outcome check_25aa9dd86caf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_25aa9dd86caf_19.context = .yes ∧ e.party check_25aa9dd86caf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25aa9dd86caf_19.action = .yes ∧ qualification check_25aa9dd86caf_19 e = .yes :=
  review_iff check_25aa9dd86caf_19 e
example : tests check_25aa9dd86caf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二十三条（节选）　交纳用血互助金的公民，在规定期限内，本人、其家庭成员在本市献血的或者其所在单位完成年度组织献血任务的，可以退还其用血互助金。
适用语境与选择办理
-/
def check_56e5d664e1ad_23 : Rule :=
  ⟨"交纳用血互助金的公民，在规定期限内，本人、其家庭成员在本市献血的或者其所在单位完成年度组织献血任务的", "交纳用血互助金的公民，在规定期限内，本人、其家庭成员在本市献血的或者其所在单位完成年度组织献血任务的", "", "退还其用血互助金", .choice⟩
theorem rule_56e5d664e1ad_23 (e : Evidence) :
    review check_56e5d664e1ad_23 e = outcome check_56e5d664e1ad_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e5d664e1ad_23.context = .yes ∧ e.party check_56e5d664e1ad_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e5d664e1ad_23.action = .yes ∧ qualification check_56e5d664e1ad_23 e = .yes :=
  review_iff check_56e5d664e1ad_23 e
example : tests check_56e5d664e1ad_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第三十九条（节选）　本条例实施前在本市参加过无偿献血的公民，本人及其家庭成员可以按照本条例第五章的规定免费用血并免交用血互助金。
适用语境与选择办理
-/
def check_56e5d664e1ad_39 : Rule :=
  ⟨"本条例实施前在本市参加过无偿献血的公民", "本人及其家庭成员", "", "按照本条例第五章的规定免费用血并免交用血互助金", .choice⟩
theorem rule_56e5d664e1ad_39 (e : Evidence) :
    review check_56e5d664e1ad_39 e = outcome check_56e5d664e1ad_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e5d664e1ad_39.context = .yes ∧ e.party check_56e5d664e1ad_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e5d664e1ad_39.action = .yes ∧ qualification check_56e5d664e1ad_39 e = .yes :=
  review_iff check_56e5d664e1ad_39 e
example : tests check_56e5d664e1ad_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十九条（节选）　有关部门和单位应当保障生活垃圾收集、运输车辆作业通道畅通。
适用语境与履行义务
-/
def check_97e8557f0368_29 : Rule :=
  ⟨"有关部门和单位", "有关部门和单位", "", "保障生活垃圾收集、运输车辆作业通道畅通", .duty⟩
theorem rule_97e8557f0368_29 (e : Evidence) :
    review check_97e8557f0368_29 e = outcome check_97e8557f0368_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_97e8557f0368_29.context = .yes ∧ e.party check_97e8557f0368_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97e8557f0368_29.action = .yes ∧ qualification check_97e8557f0368_29 e = .yes :=
  review_iff check_97e8557f0368_29 e
example : tests check_97e8557f0368_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十五条（节选）　市和区级机关、人民团体等单位的工作人员应当按照规定参与村、社区的法治宣传、矛盾调处、网格巡查等工作，帮助协调解决实际困难和问题。
适用语境与履行义务
-/
def check_2aa8d306f41a_25 : Rule :=
  ⟨"市和区级机关、人民团体等单位的工作人员", "市和区级机关、人民团体等单位的工作人员", "", "按照规定参与村、社区的法治宣传、矛盾调处、网格巡查等工作，帮助协调解决实际困难和问题", .duty⟩
theorem rule_2aa8d306f41a_25 (e : Evidence) :
    review check_2aa8d306f41a_25 e = outcome check_2aa8d306f41a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_25.context = .yes ∧ e.party check_2aa8d306f41a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_25.action = .yes ∧ qualification check_2aa8d306f41a_25 e = .yes :=
  review_iff check_2aa8d306f41a_25 e
example : tests check_2aa8d306f41a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第三十一条（节选）　给土地或者设施的所有权人或者使用权人造成损失的，管道企业应当依法给予赔偿。
限定方式与履行义务
-/
def check_90dd59f693af_31 : Rule :=
  ⟨"给土地或者设施的所有权人或者使用权人造成损失的", "管道企业", "依法", "给予赔偿", .duty⟩
theorem rule_90dd59f693af_31 (e : Evidence) :
    review check_90dd59f693af_31 e = outcome check_90dd59f693af_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd59f693af_31.context = .yes ∧ e.party check_90dd59f693af_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd59f693af_31.action = .yes ∧ qualification check_90dd59f693af_31 e = .yes :=
  review_iff check_90dd59f693af_31 e
example : tests check_90dd59f693af_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第八条（节选）　探矿权人、采矿权人应当接受地质矿产主管部门的管理。
适用语境与履行义务
-/
def check_f9fb3963a707_8 : Rule :=
  ⟨"探矿权人、采矿权人", "探矿权人、采矿权人", "", "接受地质矿产主管部门的管理", .duty⟩
theorem rule_f9fb3963a707_8 (e : Evidence) :
    review check_f9fb3963a707_8 e = outcome check_f9fb3963a707_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fb3963a707_8.context = .yes ∧ e.party check_f9fb3963a707_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fb3963a707_8.action = .yes ∧ qualification check_f9fb3963a707_8 e = .yes :=
  review_iff check_f9fb3963a707_8 e
example : tests check_f9fb3963a707_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十五条（节选）　粮食经营者运输粮食应当严格执行国家粮食运输的技术规范，确保运输过程中粮食质量安全。
适用语境与履行义务
-/
def check_23a30bbbffe6_45 : Rule :=
  ⟨"粮食经营者运输粮食", "粮食经营者运输粮食", "", "严格执行国家粮食运输的技术规范，确保运输过程中粮食质量安全", .duty⟩
theorem rule_23a30bbbffe6_45 (e : Evidence) :
    review check_23a30bbbffe6_45 e = outcome check_23a30bbbffe6_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_23a30bbbffe6_45.context = .yes ∧ e.party check_23a30bbbffe6_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23a30bbbffe6_45.action = .yes ∧ qualification check_23a30bbbffe6_45 e = .yes :=
  review_iff check_23a30bbbffe6_45 e
example : tests check_23a30bbbffe6_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十二条（节选）　重要数据的网络数据处理者应当明确网络数据安全负责人和管理机构，依法履行网络数据安全保护责任。
适用语境与履行义务
-/
def check_b60a6dd5fd31_22 : Rule :=
  ⟨"重要数据的网络数据处理者", "重要数据的网络数据处理者", "", "明确网络数据安全负责人和管理机构，依法履行网络数据安全保护责任", .duty⟩
theorem rule_b60a6dd5fd31_22 (e : Evidence) :
    review check_b60a6dd5fd31_22 e = outcome check_b60a6dd5fd31_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b60a6dd5fd31_22.context = .yes ∧ e.party check_b60a6dd5fd31_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b60a6dd5fd31_22.action = .yes ∧ qualification check_b60a6dd5fd31_22 e = .yes :=
  review_iff check_b60a6dd5fd31_22 e
example : tests check_b60a6dd5fd31_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十二条（节选）　市和区人民政府及其有关部门应当大力完善新一代移动通信技术、高速光纤网络等通信网络基础设施，加快建设通用算力、超级算力、智能算力等协同发展的算力基础设施，支持工业互联网、人工智能、区块链、车联网等融合创新基础设施建设。
适用语境与履行义务
-/
def check_b60a6dd5fd31_32 : Rule :=
  ⟨"市和区人民政府及其有关部门", "市和区人民政府及其有关部门", "", "大力完善新一代移动通信技术、高速光纤网络等通信网络基础设施，加快建设通用算力、超级算力、智能算力等协同发展的算力基础设施，支持工业互联网、人工智能、区块链、车联网等融合创新基础设施建设", .duty⟩
theorem rule_b60a6dd5fd31_32 (e : Evidence) :
    review check_b60a6dd5fd31_32 e = outcome check_b60a6dd5fd31_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b60a6dd5fd31_32.context = .yes ∧ e.party check_b60a6dd5fd31_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b60a6dd5fd31_32.action = .yes ∧ qualification check_b60a6dd5fd31_32 e = .yes :=
  review_iff check_b60a6dd5fd31_32 e
example : tests check_b60a6dd5fd31_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十九条（节选）　在道路上进行日常绿化、养护、环卫等作业的，应当避开交通流量高峰期，避免引发道路交通拥堵。
适用语境与履行义务
-/
def check_a97898b6f428_29 : Rule :=
  ⟨"在道路上进行日常绿化、养护、环卫等作业的", "在道路上进行日常绿化、养护、环卫等作业的", "", "避开交通流量高峰期，避免引发道路交通拥堵", .duty⟩
theorem rule_a97898b6f428_29 (e : Evidence) :
    review check_a97898b6f428_29 e = outcome check_a97898b6f428_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97898b6f428_29.context = .yes ∧ e.party check_a97898b6f428_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97898b6f428_29.action = .yes ∧ qualification check_a97898b6f428_29 e = .yes :=
  review_iff check_a97898b6f428_29 e
example : tests check_a97898b6f428_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十七条（节选）　防洪抗旱资金必须专款专用，严格审计监督。
适用语境与履行义务
-/
def check_9a1738c56eb8_37 : Rule :=
  ⟨"防洪抗旱资金", "防洪抗旱资金", "", "专款专用，严格审计监督", .duty⟩
theorem rule_9a1738c56eb8_37 (e : Evidence) :
    review check_9a1738c56eb8_37 e = outcome check_9a1738c56eb8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a1738c56eb8_37.context = .yes ∧ e.party check_9a1738c56eb8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a1738c56eb8_37.action = .yes ∧ qualification check_9a1738c56eb8_37 e = .yes :=
  review_iff check_9a1738c56eb8_37 e
example : tests check_9a1738c56eb8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第七条（节选）　市和区共产主义青年团组织应当发挥职能作用，统筹协调有关部门、学校、居民委员会、村民委员会以及相关社会组织，建立监测预防、发现报告、评估转介、关爱帮扶、处置干预的联动反应机制，充分发挥社会工作者、基层治理网格员、志愿者等社会力量，依托学校、社区综合服务平台、社区矫正中心，全面掌握辖区内未成年人基本状况，对重点未成年人群体实行动态监测和动态管理。
适用语境与履行义务
-/
def check_7748fcb17c58_7 : Rule :=
  ⟨"市和区共产主义青年团组织", "市和区共产主义青年团组织", "", "发挥职能作用，统筹协调有关部门、学校、居民委员会、村民委员会以及相关社会组织，建立监测预防、发现报告、评估转介、关爱帮扶、处置干预的联动反应机制，充分发挥社会工作者、基层治理网格员、志愿者等社会力量，依托学校、社区综合服务平台、社区矫正中心，全面掌握辖区内未成年人基本状况，对重点未成年人群体实行动态监测和动态管理", .duty⟩
theorem rule_7748fcb17c58_7 (e : Evidence) :
    review check_7748fcb17c58_7 e = outcome check_7748fcb17c58_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_7.context = .yes ∧ e.party check_7748fcb17c58_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_7.action = .yes ∧ qualification check_7748fcb17c58_7 e = .yes :=
  review_iff check_7748fcb17c58_7 e
example : tests check_7748fcb17c58_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十三条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考。
适用语境与选择办理
-/
def check_7748fcb17c58_43 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考", .choice⟩
theorem rule_7748fcb17c58_43 (e : Evidence) :
    review check_7748fcb17c58_43 e = outcome check_7748fcb17c58_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_43.context = .yes ∧ e.party check_7748fcb17c58_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_43.action = .yes ∧ qualification check_7748fcb17c58_43 e = .yes :=
  review_iff check_7748fcb17c58_43 e
example : tests check_7748fcb17c58_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四十六条（节选）　校外配餐企业应当实施“互联网+明厨亮灶”工程，接受监督。
适用语境与履行义务
-/
def check_19272fb95564_46 : Rule :=
  ⟨"校外配餐企业", "校外配餐企业", "", "实施“互联网+明厨亮灶”工程，接受监督", .duty⟩
theorem rule_19272fb95564_46 (e : Evidence) :
    review check_19272fb95564_46 e = outcome check_19272fb95564_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_19272fb95564_46.context = .yes ∧ e.party check_19272fb95564_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19272fb95564_46.action = .yes ∧ qualification check_19272fb95564_46 e = .yes :=
  review_iff check_19272fb95564_46 e
example : tests check_19272fb95564_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第五条（节选）　滨海新区应当坚持以开放促改革、促发展，深化与高质量共建“一带一路”国家和地区的交流合作，完善高水平对外开放机制，提高通道型、平台型、海洋型、制度型、都市型开放水平，以高水平对外开放促进高质量发展。
适用语境与履行义务
-/
def check_3cc4e70e5bb8_5 : Rule :=
  ⟨"滨海新区", "滨海新区", "", "坚持以开放促改革、促发展，深化与高质量共建“一带一路”国家和地区的交流合作，完善高水平对外开放机制，提高通道型、平台型、海洋型、制度型、都市型开放水平，以高水平对外开放促进高质量发展", .duty⟩
theorem rule_3cc4e70e5bb8_5 (e : Evidence) :
    review check_3cc4e70e5bb8_5 e = outcome check_3cc4e70e5bb8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_5.context = .yes ∧ e.party check_3cc4e70e5bb8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_5.action = .yes ∧ qualification check_3cc4e70e5bb8_5 e = .yes :=
  review_iff check_3cc4e70e5bb8_5 e
example : tests check_3cc4e70e5bb8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十八条（节选）　滨海新区应当发挥产业聚集优势和辐射功能，完善产业转移利益共享机制，通过产业发展互补、资源要素对接等，创造条件带动其他区共同发展。
适用语境与履行义务
-/
def check_3cc4e70e5bb8_28 : Rule :=
  ⟨"滨海新区", "滨海新区", "", "发挥产业聚集优势和辐射功能，完善产业转移利益共享机制，通过产业发展互补、资源要素对接等，创造条件带动其他区共同发展", .duty⟩
theorem rule_3cc4e70e5bb8_28 (e : Evidence) :
    review check_3cc4e70e5bb8_28 e = outcome check_3cc4e70e5bb8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_28.context = .yes ∧ e.party check_3cc4e70e5bb8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_28.action = .yes ∧ qualification check_3cc4e70e5bb8_28 e = .yes :=
  review_iff check_3cc4e70e5bb8_28 e
example : tests check_3cc4e70e5bb8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
