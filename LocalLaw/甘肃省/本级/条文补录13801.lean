import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第二十三条（节选）　任何单位和个人有权检举产品质量问题，对产品质量进行监督。
适用语境与行使权利
-/
def check_23e5babcda3f_23 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "检举产品质量问题，对产品质量进行监督", .right⟩
theorem rule_23e5babcda3f_23 (e : Evidence) :
    review check_23e5babcda3f_23 e = outcome check_23e5babcda3f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e5babcda3f_23.context = .yes ∧ e.party check_23e5babcda3f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e5babcda3f_23.action = .yes ∧ qualification check_23e5babcda3f_23 e = .yes :=
  review_iff check_23e5babcda3f_23 e
example : tests check_23e5babcda3f_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第九条（节选）　提请会议审议的主要文件，应当提前发给常务委员会组成人员。
适用语境与履行义务
-/
def check_98e040e8498d_9 : Rule :=
  ⟨"提请会议审议的主要文件", "提请会议审议的主要文件", "", "提前发给常务委员会组成人员", .duty⟩
theorem rule_98e040e8498d_9 (e : Evidence) :
    review check_98e040e8498d_9 e = outcome check_98e040e8498d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_98e040e8498d_9.context = .yes ∧ e.party check_98e040e8498d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98e040e8498d_9.action = .yes ∧ qualification check_98e040e8498d_9 e = .yes :=
  review_iff check_98e040e8498d_9 e
example : tests check_98e040e8498d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十七条（节选）　代表在省人民代表大会各种会议上有权充分发表意见，参加省人民代表大会的各项表决。
适用语境与行使权利
-/
def check_12b985e4e692_57 : Rule :=
  ⟨"代表在省人民代表大会各种会议上", "代表在省人民代表大会各种会议上", "", "充分发表意见，参加省人民代表大会的各项表决", .right⟩
theorem rule_12b985e4e692_57 (e : Evidence) :
    review check_12b985e4e692_57 e = outcome check_12b985e4e692_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_12b985e4e692_57.context = .yes ∧ e.party check_12b985e4e692_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12b985e4e692_57.action = .yes ∧ qualification check_12b985e4e692_57 e = .yes :=
  review_iff check_12b985e4e692_57 e
example : tests check_12b985e4e692_57 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十七条（节选）　市（州）、县（市、区）人民代表大会议事可以参照本规则。
适用语境与选择办理
-/
def check_12b985e4e692_67 : Rule :=
  ⟨"市（州）、县（市、区）人民代表大会议事", "市（州）、县（市、区）人民代表大会议事", "", "参照本规则", .choice⟩
theorem rule_12b985e4e692_67 (e : Evidence) :
    review check_12b985e4e692_67 e = outcome check_12b985e4e692_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_12b985e4e692_67.context = .yes ∧ e.party check_12b985e4e692_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12b985e4e692_67.action = .yes ∧ qualification check_12b985e4e692_67 e = .yes :=
  review_iff check_12b985e4e692_67 e
example : tests check_12b985e4e692_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十五条（节选）　任何单位和个人发现窃电行为，可以向县级以上人民政府电力管理部门举报。
适用语境与选择办理
-/
def check_ceb74e470c72_45 : Rule :=
  ⟨"任何单位和个人发现窃电行为", "任何单位和个人发现窃电行为", "", "向县级以上人民政府电力管理部门举报", .choice⟩
theorem rule_ceb74e470c72_45 (e : Evidence) :
    review check_ceb74e470c72_45 e = outcome check_ceb74e470c72_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ceb74e470c72_45.context = .yes ∧ e.party check_ceb74e470c72_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ceb74e470c72_45.action = .yes ∧ qualification check_ceb74e470c72_45 e = .yes :=
  review_iff check_ceb74e470c72_45 e
example : tests check_ceb74e470c72_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十五条（节选）　利用财政资金设立的科技项目，其承担者应当按照科技报告制度规定的程序和要求，及时向项目主管部门提交科技报告，并将科技成果和相关知识产权信息汇交到科技成果信息系统。
适用语境与履行义务
-/
def check_b231509666f4_15 : Rule :=
  ⟨"利用财政资金设立的科技项目", "其承担者", "", "按照科技报告制度规定的程序和要求，及时向项目主管部门提交科技报告，并将科技成果和相关知识产权信息汇交到科技成果信息系统", .duty⟩
theorem rule_b231509666f4_15 (e : Evidence) :
    review check_b231509666f4_15 e = outcome check_b231509666f4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b231509666f4_15.context = .yes ∧ e.party check_b231509666f4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b231509666f4_15.action = .yes ∧ qualification check_b231509666f4_15 e = .yes :=
  review_iff check_b231509666f4_15 e
example : tests check_b231509666f4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十五条（节选）　公共图书馆应当依托国家数字服务网络，建立数字阅读资源库，丰富数字资源，运用“互联网+阅读”新模式向读者提供远程查询、阅读、推送等现代信息服务。
适用语境与履行义务
-/
def check_096982c4a34c_35 : Rule :=
  ⟨"公共图书馆", "公共图书馆", "", "依托国家数字服务网络，建立数字阅读资源库，丰富数字资源，运用“互联网+阅读”新模式向读者提供远程查询、阅读、推送等现代信息服务", .duty⟩
theorem rule_096982c4a34c_35 (e : Evidence) :
    review check_096982c4a34c_35 e = outcome check_096982c4a34c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_096982c4a34c_35.context = .yes ∧ e.party check_096982c4a34c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_096982c4a34c_35.action = .yes ∧ qualification check_096982c4a34c_35 e = .yes :=
  review_iff check_096982c4a34c_35 e
example : tests check_096982c4a34c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十条（节选）　农业机械安全监督管理执法人员进行安全监督检查时，应当佩戴统一标志，出示行政执法证件。
适用语境与履行义务
-/
def check_34baffc9cf3a_30 : Rule :=
  ⟨"农业机械安全监督管理执法人员进行安全监督检查时", "农业机械安全监督管理执法人员进行安全监督检查时", "", "佩戴统一标志，出示行政执法证件", .duty⟩
theorem rule_34baffc9cf3a_30 (e : Evidence) :
    review check_34baffc9cf3a_30 e = outcome check_34baffc9cf3a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_34baffc9cf3a_30.context = .yes ∧ e.party check_34baffc9cf3a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34baffc9cf3a_30.action = .yes ∧ qualification check_34baffc9cf3a_30 e = .yes :=
  review_iff check_34baffc9cf3a_30 e
example : tests check_34baffc9cf3a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第二十条（节选）　经营者在单用途预付消费卡经营活动中收集、使用消费者个人信息，应当征得消费者的同意，遵循合法、正当、必要的原则，并明示收集、使用个人信息的目的、方式和范围。
适用语境与履行义务
-/
def check_15dd48d27e6a_20 : Rule :=
  ⟨"经营者在单用途预付消费卡经营活动中收集、使用消费者个人信息", "经营者在单用途预付消费卡经营活动中收集、使用消费者个人信息", "", "征得消费者的同意，遵循合法、正当、必要的原则，并明示收集、使用个人信息的目的、方式和范围", .duty⟩
theorem rule_15dd48d27e6a_20 (e : Evidence) :
    review check_15dd48d27e6a_20 e = outcome check_15dd48d27e6a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_15dd48d27e6a_20.context = .yes ∧ e.party check_15dd48d27e6a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15dd48d27e6a_20.action = .yes ∧ qualification check_15dd48d27e6a_20 e = .yes :=
  review_iff check_15dd48d27e6a_20 e
example : tests check_15dd48d27e6a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十三条（节选）　涉及人员死亡的举报事项，应当由县级以上人民政府组织核查处理。
适用语境与履行义务
-/
def check_2c9bd9d35166_53 : Rule :=
  ⟨"涉及人员死亡的举报事项", "涉及人员死亡的举报事项", "", "由县级以上人民政府组织核查处理", .duty⟩
theorem rule_2c9bd9d35166_53 (e : Evidence) :
    review check_2c9bd9d35166_53 e = outcome check_2c9bd9d35166_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_53.context = .yes ∧ e.party check_2c9bd9d35166_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_53.action = .yes ∧ qualification check_2c9bd9d35166_53 e = .yes :=
  review_iff check_2c9bd9d35166_53 e
example : tests check_2c9bd9d35166_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十五条（节选）　对已建成的不符合安全距离要求的建（构）筑物，应当依法拆除或者采取其他保障安全的措施。
适用语境与履行义务
-/
def check_2c9bd9d35166_55 : Rule :=
  ⟨"对已建成的不符合安全距离要求的建（构）筑物", "对已建成的不符合安全距离要求的建（构）筑物", "", "依法拆除或者采取其他保障安全的措施", .duty⟩
theorem rule_2c9bd9d35166_55 (e : Evidence) :
    review check_2c9bd9d35166_55 e = outcome check_2c9bd9d35166_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_55.context = .yes ∧ e.party check_2c9bd9d35166_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_55.action = .yes ∧ qualification check_2c9bd9d35166_55 e = .yes :=
  review_iff check_2c9bd9d35166_55 e
example : tests check_2c9bd9d35166_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第三十七条（节选）　常务委员会举行会议审查和批准决算草案，听取和审议国民经济和社会发展计划、预算的执行情况报告，听取和审议审计工作报告，审查和批准年度国民经济和社会发展计划、预算调整方案，审查和批准国民经济和社会发展五年规划纲要调整方案的十日前，人民政府应当向常务委员会提交相关报告材料。
适用语境与履行义务
-/
def check_e774851a4655_37 : Rule :=
  ⟨"常务委员会举行会议审查和批准决算草案，听取和审议国民经济和社会发展计划、预算的执行情况报告，听取和审议审计工作报告，审查和批准年度国民经济和社会发展计划、预算调整方案，审查和批准国民经济和社会发展五年规划纲要调整方案的十日前", "人民政府", "", "向常务委员会提交相关报告材料", .duty⟩
theorem rule_e774851a4655_37 (e : Evidence) :
    review check_e774851a4655_37 e = outcome check_e774851a4655_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e774851a4655_37.context = .yes ∧ e.party check_e774851a4655_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e774851a4655_37.action = .yes ∧ qualification check_e774851a4655_37 e = .yes :=
  review_iff check_e774851a4655_37 e
example : tests check_e774851a4655_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十八条（节选）　职工依法向人民法院提起诉讼的，工会应当给予支持和帮助。
适用语境与履行义务
-/
def check_78619d819541_28 : Rule :=
  ⟨"职工依法向人民法院提起诉讼的", "工会", "", "给予支持和帮助", .duty⟩
theorem rule_78619d819541_28 (e : Evidence) :
    review check_78619d819541_28 e = outcome check_78619d819541_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_78619d819541_28.context = .yes ∧ e.party check_78619d819541_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78619d819541_28.action = .yes ∧ qualification check_78619d819541_28 e = .yes :=
  review_iff check_78619d819541_28 e
example : tests check_78619d819541_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十一条（节选）　学校、幼儿园应当密切与未成年人父母或者其他监护人的联系，加强与居民委员会、村民委员会的协作，及时反映和了解未成年人的情况，共同做好未成年人的教育工作。
适用语境与履行义务
-/
def check_48f5db816f89_31 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "密切与未成年人父母或者其他监护人的联系，加强与居民委员会、村民委员会的协作，及时反映和了解未成年人的情况，共同做好未成年人的教育工作", .duty⟩
theorem rule_48f5db816f89_31 (e : Evidence) :
    review check_48f5db816f89_31 e = outcome check_48f5db816f89_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_31.context = .yes ∧ e.party check_48f5db816f89_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_31.action = .yes ∧ qualification check_48f5db816f89_31 e = .yes :=
  review_iff check_48f5db816f89_31 e
example : tests check_48f5db816f89_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十条（节选）　在不破坏生态的前提下，可以采取集约化经营措施，合理利用森林、林木、林地，提高商品林经济效益。
适用语境与选择办理
-/
def check_f705b04fed9c_40 : Rule :=
  ⟨"在不破坏生态的前提下", "在不破坏生态的前提下", "", "采取集约化经营措施，合理利用森林、林木、林地，提高商品林经济效益", .choice⟩
theorem rule_f705b04fed9c_40 (e : Evidence) :
    review check_f705b04fed9c_40 e = outcome check_f705b04fed9c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f705b04fed9c_40.context = .yes ∧ e.party check_f705b04fed9c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f705b04fed9c_40.action = .yes ∧ qualification check_f705b04fed9c_40 e = .yes :=
  review_iff check_f705b04fed9c_40 e
example : tests check_f705b04fed9c_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十四条（节选）　负责接生的人员应当认真填写孕产妇保健卡和分娩记录。
适用语境与履行义务
-/
def check_27584b7c4922_14 : Rule :=
  ⟨"负责接生的人员", "负责接生的人员", "", "认真填写孕产妇保健卡和分娩记录", .duty⟩
theorem rule_27584b7c4922_14 (e : Evidence) :
    review check_27584b7c4922_14 e = outcome check_27584b7c4922_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_27584b7c4922_14.context = .yes ∧ e.party check_27584b7c4922_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27584b7c4922_14.action = .yes ∧ qualification check_27584b7c4922_14 e = .yes :=
  review_iff check_27584b7c4922_14 e
example : tests check_27584b7c4922_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十九条（节选）　用于渔业并兼有调蓄、灌溉等功能的水体，有关主管部门应当确定渔业生产所需的最低水位线。
适用语境与履行义务
-/
def check_390c586843c6_19 : Rule :=
  ⟨"用于渔业并兼有调蓄、灌溉等功能的水体", "有关主管部门", "", "确定渔业生产所需的最低水位线", .duty⟩
theorem rule_390c586843c6_19 (e : Evidence) :
    review check_390c586843c6_19 e = outcome check_390c586843c6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_390c586843c6_19.context = .yes ∧ e.party check_390c586843c6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390c586843c6_19.action = .yes ∧ qualification check_390c586843c6_19 e = .yes :=
  review_iff check_390c586843c6_19 e
example : tests check_390c586843c6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第九条（节选）　省人民政府林业草原、标准化主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门，可以依法对湿地保护相关国家标准未作规定的事项制定地方标准并备案。
限定方式与选择办理
-/
def check_33c0bf768101_9 : Rule :=
  ⟨"省人民政府林业草原、标准化主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门", "省人民政府林业草原、标准化主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门", "依法", "对湿地保护相关国家标准未作规定的事项制定地方标准并备案", .choice⟩
theorem rule_33c0bf768101_9 (e : Evidence) :
    review check_33c0bf768101_9 e = outcome check_33c0bf768101_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_33c0bf768101_9.context = .yes ∧ e.party check_33c0bf768101_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33c0bf768101_9.action = .yes ∧ qualification check_33c0bf768101_9 e = .yes :=
  review_iff check_33c0bf768101_9 e
example : tests check_33c0bf768101_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第十六条（节选）　选举工作人员应当通过设立登记站、上门逐户登记、电话联系、信息技术手段联络等多种方式开展选民登记。
适用语境与履行义务
-/
def check_844369fb9bf6_16 : Rule :=
  ⟨"选举工作人员", "选举工作人员", "", "通过设立登记站、上门逐户登记、电话联系、信息技术手段联络等多种方式开展选民登记", .duty⟩
theorem rule_844369fb9bf6_16 (e : Evidence) :
    review check_844369fb9bf6_16 e = outcome check_844369fb9bf6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_844369fb9bf6_16.context = .yes ∧ e.party check_844369fb9bf6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_844369fb9bf6_16.action = .yes ∧ qualification check_844369fb9bf6_16 e = .yes :=
  review_iff check_844369fb9bf6_16 e
example : tests check_844369fb9bf6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第四条（节选）　开展平安建设，应当坚持和发展新时代“枫桥经验”，推动平安建设工作理念、工作体系、工作能力现代化，构建服务、防范、治理、打击、塑造于一体的主动创稳工作新格局，以高水平安全保障高质量发展。
适用语境与履行义务
-/
def check_977271dc10d2_4 : Rule :=
  ⟨"开展平安建设", "开展平安建设", "", "坚持和发展新时代“枫桥经验”，推动平安建设工作理念、工作体系、工作能力现代化，构建服务、防范、治理、打击、塑造于一体的主动创稳工作新格局，以高水平安全保障高质量发展", .duty⟩
theorem rule_977271dc10d2_4 (e : Evidence) :
    review check_977271dc10d2_4 e = outcome check_977271dc10d2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_4.context = .yes ∧ e.party check_977271dc10d2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_4.action = .yes ∧ qualification check_977271dc10d2_4 e = .yes :=
  review_iff check_977271dc10d2_4 e
example : tests check_977271dc10d2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第二十三条（节选）　未经注册的建设工程造价咨询人员，不得以注册执业人员的名义从事建设工程造价咨询活动。
适用语境与禁止行为
-/
def check_e2086a87a87f_23 : Rule :=
  ⟨"未经注册的建设工程造价咨询人员", "未经注册的建设工程造价咨询人员", "", "以注册执业人员的名义从事建设工程造价咨询活动", .ban⟩
theorem rule_e2086a87a87f_23 (e : Evidence) :
    review check_e2086a87a87f_23 e = outcome check_e2086a87a87f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2086a87a87f_23.context = .yes ∧ e.party check_e2086a87a87f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2086a87a87f_23.action = .yes ∧ qualification check_e2086a87a87f_23 e = .yes :=
  review_iff check_e2086a87a87f_23 e
example : tests check_e2086a87a87f_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十条（节选）　有征兵任务的单位，可以安排一定经费用于保障本单位的征兵工作。
适用语境与选择办理
-/
def check_f9888a05829f_10 : Rule :=
  ⟨"有征兵任务的单位", "有征兵任务的单位", "", "安排一定经费用于保障本单位的征兵工作", .choice⟩
theorem rule_f9888a05829f_10 (e : Evidence) :
    review check_f9888a05829f_10 e = outcome check_f9888a05829f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_10.context = .yes ∧ e.party check_f9888a05829f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_10.action = .yes ∧ qualification check_f9888a05829f_10 e = .yes :=
  review_iff check_f9888a05829f_10 e
example : tests check_f9888a05829f_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第二十一条（节选）　有关部门和普通高等学校应当予以配合。
适用语境与履行义务
-/
def check_f9888a05829f_21 : Rule :=
  ⟨"有关部门和普通高等学校", "有关部门和普通高等学校", "", "予以配合", .duty⟩
theorem rule_f9888a05829f_21 (e : Evidence) :
    review check_f9888a05829f_21 e = outcome check_f9888a05829f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_21.context = .yes ∧ e.party check_f9888a05829f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_21.action = .yes ∧ qualification check_f9888a05829f_21 e = .yes :=
  review_iff check_f9888a05829f_21 e
example : tests check_f9888a05829f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第二十三条（节选）　新兵作退回处理的，省、市（州）人民政府征兵办公室应当按照规定办理新兵退回相关事项。
适用语境与履行义务
-/
def check_f9888a05829f_23 : Rule :=
  ⟨"新兵作退回处理的", "省、市（州）人民政府征兵办公室", "", "按照规定办理新兵退回相关事项", .duty⟩
theorem rule_f9888a05829f_23 (e : Evidence) :
    review check_f9888a05829f_23 e = outcome check_f9888a05829f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_23.context = .yes ∧ e.party check_f9888a05829f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_23.action = .yes ∧ qualification check_f9888a05829f_23 e = .yes :=
  review_iff check_f9888a05829f_23 e
example : tests check_f9888a05829f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第十六条（节选）　选举工作人员应当通过设立登记站、上门逐户登记、电话联系、信息技术手段联络等多种方式开展选民登记。
适用语境与履行义务
-/
def check_6171613955d9_16 : Rule :=
  ⟨"选举工作人员", "选举工作人员", "", "通过设立登记站、上门逐户登记、电话联系、信息技术手段联络等多种方式开展选民登记", .duty⟩
theorem rule_6171613955d9_16 (e : Evidence) :
    review check_6171613955d9_16 e = outcome check_6171613955d9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6171613955d9_16.context = .yes ∧ e.party check_6171613955d9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6171613955d9_16.action = .yes ∧ qualification check_6171613955d9_16 e = .yes :=
  review_iff check_6171613955d9_16 e
example : tests check_6171613955d9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第三条（节选）　气象工作应当把公益性气象服务放在首位，遵循保障生命安全、生产发展、生活富裕、生态良好的方针，做到监测精密、预报精准、服务精细，充分发挥为社会公众、政府决策和经济发展提供服务的功能。
适用语境与履行义务
-/
def check_5b1655f14cd9_3 : Rule :=
  ⟨"气象工作", "气象工作", "", "把公益性气象服务放在首位，遵循保障生命安全、生产发展、生活富裕、生态良好的方针，做到监测精密、预报精准、服务精细，充分发挥为社会公众、政府决策和经济发展提供服务的功能", .duty⟩
theorem rule_5b1655f14cd9_3 (e : Evidence) :
    review check_5b1655f14cd9_3 e = outcome check_5b1655f14cd9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b1655f14cd9_3.context = .yes ∧ e.party check_5b1655f14cd9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b1655f14cd9_3.action = .yes ∧ qualification check_5b1655f14cd9_3 e = .yes :=
  review_iff check_5b1655f14cd9_3 e
example : tests check_5b1655f14cd9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第四条（节选）　气象灾害防御工作应当坚持以人为本、科学防御、政府主导、部门联动、分级负责、社会参与的原则，发挥气象防灾减灾第一道防线作用。
适用语境与履行义务
-/
def check_fbe069d32dbf_4 : Rule :=
  ⟨"气象灾害防御工作", "气象灾害防御工作", "", "坚持以人为本、科学防御、政府主导、部门联动、分级负责、社会参与的原则，发挥气象防灾减灾第一道防线作用", .duty⟩
theorem rule_fbe069d32dbf_4 (e : Evidence) :
    review check_fbe069d32dbf_4 e = outcome check_fbe069d32dbf_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_4.context = .yes ∧ e.party check_fbe069d32dbf_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_4.action = .yes ∧ qualification check_fbe069d32dbf_4 e = .yes :=
  review_iff check_fbe069d32dbf_4 e
example : tests check_fbe069d32dbf_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十三条（节选）　气象灾害防御工程的设计、施工和验收应当与主体工程的设计、施工、验收同时进行。
适用语境与履行义务
-/
def check_fbe069d32dbf_23 : Rule :=
  ⟨"气象灾害防御工程的设计、施工和验收", "气象灾害防御工程的设计、施工和验收", "", "与主体工程的设计、施工、验收同时进行", .duty⟩
theorem rule_fbe069d32dbf_23 (e : Evidence) :
    review check_fbe069d32dbf_23 e = outcome check_fbe069d32dbf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_23.context = .yes ∧ e.party check_fbe069d32dbf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_23.action = .yes ∧ qualification check_fbe069d32dbf_23 e = .yes :=
  review_iff check_fbe069d32dbf_23 e
example : tests check_fbe069d32dbf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十八条（节选）　对可能造成严重水土流失的大、中型生产建设项目，生产建设单位应当按照国家有关技术标准、规范和规程要求，自行或者委托具备相应技术能力的单位对生产建设活动造成的水土流失进行监测，及时定量掌握水土流失及防治状况，科学评价防治成效，并将监测情况定期报送当地人民政府水行政主管部门。
适用语境与履行义务
-/
def check_bf5fd5d5fa35_38 : Rule :=
  ⟨"对可能造成严重水土流失的大、中型生产建设项目", "生产建设单位", "", "按照国家有关技术标准、规范和规程要求，自行或者委托具备相应技术能力的单位对生产建设活动造成的水土流失进行监测，及时定量掌握水土流失及防治状况，科学评价防治成效，并将监测情况定期报送当地人民政府水行政主管部门", .duty⟩
theorem rule_bf5fd5d5fa35_38 (e : Evidence) :
    review check_bf5fd5d5fa35_38 e = outcome check_bf5fd5d5fa35_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf5fd5d5fa35_38.context = .yes ∧ e.party check_bf5fd5d5fa35_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf5fd5d5fa35_38.action = .yes ∧ qualification check_bf5fd5d5fa35_38 e = .yes :=
  review_iff check_bf5fd5d5fa35_38 e
example : tests check_bf5fd5d5fa35_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十三条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
适用语境与禁止行为
-/
def check_e2029201b2bb_13 : Rule :=
  ⟨"在堤防和护堤地", "在堤防和护堤地", "", "建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动", .ban⟩
theorem rule_e2029201b2bb_13 (e : Evidence) :
    review check_e2029201b2bb_13 e = outcome check_e2029201b2bb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2029201b2bb_13.context = .yes ∧ e.party check_e2029201b2bb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2029201b2bb_13.action = .yes ∧ qualification check_e2029201b2bb_13 e = .yes :=
  review_iff check_e2029201b2bb_13 e
example : tests check_e2029201b2bb_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第十八条（节选）　网络服务提供者应当结合平台内违法信息的监测处置，向用户针对性开展法治宣传教育，引导用户依法上网、文明互动、理性表达。
适用语境与履行义务
-/
def check_6c35e2814077_18 : Rule :=
  ⟨"网络服务提供者", "网络服务提供者", "", "结合平台内违法信息的监测处置，向用户针对性开展法治宣传教育，引导用户依法上网、文明互动、理性表达", .duty⟩
theorem rule_6c35e2814077_18 (e : Evidence) :
    review check_6c35e2814077_18 e = outcome check_6c35e2814077_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c35e2814077_18.context = .yes ∧ e.party check_6c35e2814077_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c35e2814077_18.action = .yes ∧ qualification check_6c35e2814077_18 e = .yes :=
  review_iff check_6c35e2814077_18 e
example : tests check_6c35e2814077_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十八条（节选）　中标的测绘单位不得向他人转让测绘项目。
适用语境与禁止行为
-/
def check_7426b1d4b6c0_18 : Rule :=
  ⟨"中标的测绘单位", "中标的测绘单位", "", "向他人转让测绘项目", .ban⟩
theorem rule_7426b1d4b6c0_18 (e : Evidence) :
    review check_7426b1d4b6c0_18 e = outcome check_7426b1d4b6c0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7426b1d4b6c0_18.context = .yes ∧ e.party check_7426b1d4b6c0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7426b1d4b6c0_18.action = .yes ∧ qualification check_7426b1d4b6c0_18 e = .yes :=
  review_iff check_7426b1d4b6c0_18 e
example : tests check_7426b1d4b6c0_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十三条（节选）　住宅装修应当符合防火要求。
适用语境与履行义务
-/
def check_94c68ecf1065_23 : Rule :=
  ⟨"住宅装修", "住宅装修", "", "符合防火要求", .duty⟩
theorem rule_94c68ecf1065_23 (e : Evidence) :
    review check_94c68ecf1065_23 e = outcome check_94c68ecf1065_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_23.context = .yes ∧ e.party check_94c68ecf1065_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_23.action = .yes ∧ qualification check_94c68ecf1065_23 e = .yes :=
  review_iff check_94c68ecf1065_23 e
example : tests check_94c68ecf1065_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第八条（节选）　在非专营清真食品区域内，清真食品的摊位、柜台，应当与非清真食品的摊位、柜台保持适当距离或者设置明显的隔离设施。
适用语境与履行义务
-/
def check_feaacc421ac2_8 : Rule :=
  ⟨"在非专营清真食品区域内，清真食品的摊位、柜台", "在非专营清真食品区域内，清真食品的摊位、柜台", "", "与非清真食品的摊位、柜台保持适当距离或者设置明显的隔离设施", .duty⟩
theorem rule_feaacc421ac2_8 (e : Evidence) :
    review check_feaacc421ac2_8 e = outcome check_feaacc421ac2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_feaacc421ac2_8.context = .yes ∧ e.party check_feaacc421ac2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feaacc421ac2_8.action = .yes ∧ qualification check_feaacc421ac2_8 e = .yes :=
  review_iff check_feaacc421ac2_8 e
example : tests check_feaacc421ac2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第九条（节选）　县级以上人民政府有关部门、省电信管理机构、电信业务经营者和新闻媒体等应当通过多种形式和渠道，宣传普及电信设施建设和保护的法律法规、国家政策以及电磁辐射等方面的知识。
适用语境与履行义务
-/
def check_2b94c47f8c63_9 : Rule :=
  ⟨"县级以上人民政府有关部门、省电信管理机构、电信业务经营者和新闻媒体等", "县级以上人民政府有关部门、省电信管理机构、电信业务经营者和新闻媒体等", "", "通过多种形式和渠道，宣传普及电信设施建设和保护的法律法规、国家政策以及电磁辐射等方面的知识", .duty⟩
theorem rule_2b94c47f8c63_9 (e : Evidence) :
    review check_2b94c47f8c63_9 e = outcome check_2b94c47f8c63_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b94c47f8c63_9.context = .yes ∧ e.party check_2b94c47f8c63_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b94c47f8c63_9.action = .yes ∧ qualification check_2b94c47f8c63_9 e = .yes :=
  review_iff check_2b94c47f8c63_9 e
example : tests check_2b94c47f8c63_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十条（节选）　对电离辐射、电磁辐射等辐射污染违法行为，任何单位和个人都有权向生态环境主管部门或者其他负有环境保护监督管理职责的部门举报、投诉。
适用语境与行使权利
-/
def check_45366ff3a45e_10 : Rule :=
  ⟨"对电离辐射、电磁辐射等辐射污染违法行为", "任何单位和个人都", "", "向生态环境主管部门或者其他负有环境保护监督管理职责的部门举报、投诉", .right⟩
theorem rule_45366ff3a45e_10 (e : Evidence) :
    review check_45366ff3a45e_10 e = outcome check_45366ff3a45e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_45366ff3a45e_10.context = .yes ∧ e.party check_45366ff3a45e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45366ff3a45e_10.action = .yes ∧ qualification check_45366ff3a45e_10 e = .yes :=
  review_iff check_45366ff3a45e_10 e
example : tests check_45366ff3a45e_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十九条（节选）　尚未登记的机动车，需要临时上道路行驶的，应当取得临时通行牌证。
适用语境与履行义务
-/
def check_00d78b626194_19 : Rule :=
  ⟨"尚未登记的机动车，需要临时上道路行驶的", "尚未登记的机动车，需要临时上道路行驶的", "", "取得临时通行牌证", .duty⟩
theorem rule_00d78b626194_19 (e : Evidence) :
    review check_00d78b626194_19 e = outcome check_00d78b626194_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_19.context = .yes ∧ e.party check_00d78b626194_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_19.action = .yes ∧ qualification check_00d78b626194_19 e = .yes :=
  review_iff check_00d78b626194_19 e
example : tests check_00d78b626194_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十六条（节选）　道路沿线的机动车出入口应当设置在交通流量相对较小的路段上，并设置让行交通标志、标线。
适用语境与履行义务
-/
def check_00d78b626194_46 : Rule :=
  ⟨"道路沿线的机动车出入口", "道路沿线的机动车出入口", "", "设置在交通流量相对较小的路段上，并设置让行交通标志、标线", .duty⟩
theorem rule_00d78b626194_46 (e : Evidence) :
    review check_00d78b626194_46 e = outcome check_00d78b626194_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_46.context = .yes ∧ e.party check_00d78b626194_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_46.action = .yes ∧ qualification check_00d78b626194_46 e = .yes :=
  review_iff check_00d78b626194_46 e
example : tests check_00d78b626194_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十二条（节选）　赔偿权利人可以按本条例第九十一条的规定追偿死亡人员被扶养人的生活费。
适用语境与选择办理
-/
def check_00d78b626194_92 : Rule :=
  ⟨"赔偿权利人", "赔偿权利人", "", "按本条例第九十一条的规定追偿死亡人员被扶养人的生活费", .choice⟩
theorem rule_00d78b626194_92 (e : Evidence) :
    review check_00d78b626194_92 e = outcome check_00d78b626194_92.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_92.context = .yes ∧ e.party check_00d78b626194_92.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_92.action = .yes ∧ qualification check_00d78b626194_92 e = .yes :=
  review_iff check_00d78b626194_92 e
example : tests check_00d78b626194_92 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零三条（节选）　收到检举、控告的机关，应当依据职责及时查处。
适用语境与履行义务
-/
def check_00d78b626194_103 : Rule :=
  ⟨"收到检举、控告的机关", "收到检举、控告的机关", "", "依据职责及时查处", .duty⟩
theorem rule_00d78b626194_103 (e : Evidence) :
    review check_00d78b626194_103 e = outcome check_00d78b626194_103.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_103.context = .yes ∧ e.party check_00d78b626194_103.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_103.action = .yes ∧ qualification check_00d78b626194_103 e = .yes :=
  review_iff check_00d78b626194_103 e
example : tests check_00d78b626194_103 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第五条（节选）　集体合同约定的劳动报酬、劳动条件等标准不得低于当地人民政府规定的最低标准。
适用语境与禁止行为
-/
def check_b260650b176f_5 : Rule :=
  ⟨"集体合同约定的劳动报酬、劳动条件等标准", "集体合同约定的劳动报酬、劳动条件等标准", "", "低于当地人民政府规定的最低标准", .ban⟩
theorem rule_b260650b176f_5 (e : Evidence) :
    review check_b260650b176f_5 e = outcome check_b260650b176f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b260650b176f_5.context = .yes ∧ e.party check_b260650b176f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b260650b176f_5.action = .yes ∧ qualification check_b260650b176f_5 e = .yes :=
  review_iff check_b260650b176f_5 e
example : tests check_b260650b176f_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
