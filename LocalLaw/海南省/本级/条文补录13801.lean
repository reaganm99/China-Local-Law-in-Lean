import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二条（节选）　海南热带雨林国家公园建设应当坚持中国共产党的领导，践行绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持生态保护第一、统筹保护和发展，坚持国家代表性和全民公益性，注重文化和自然遗产的共同保护，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一。
适用语境与履行义务
-/
def check_498efbd5e64d_2 : Rule :=
  ⟨"海南热带雨林国家公园建设", "海南热带雨林国家公园建设", "", "坚持中国共产党的领导，践行绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持生态保护第一、统筹保护和发展，坚持国家代表性和全民公益性，注重文化和自然遗产的共同保护，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一", .duty⟩
theorem rule_498efbd5e64d_2 (e : Evidence) :
    review check_498efbd5e64d_2 e = outcome check_498efbd5e64d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_498efbd5e64d_2.context = .yes ∧ e.party check_498efbd5e64d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_498efbd5e64d_2.action = .yes ∧ qualification check_498efbd5e64d_2 e = .yes :=
  review_iff check_498efbd5e64d_2 e
example : tests check_498efbd5e64d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第二十九条（节选）　企业实行厂务公开应当遵循合法、及时、真实、有利于职工权益维护和企业发展的原则。
适用语境与履行义务
-/
def check_3d9a3046d31d_29 : Rule :=
  ⟨"企业实行厂务公开", "企业实行厂务公开", "", "遵循合法、及时、真实、有利于职工权益维护和企业发展的原则", .duty⟩
theorem rule_3d9a3046d31d_29 (e : Evidence) :
    review check_3d9a3046d31d_29 e = outcome check_3d9a3046d31d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d9a3046d31d_29.context = .yes ∧ e.party check_3d9a3046d31d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d9a3046d31d_29.action = .yes ∧ qualification check_3d9a3046d31d_29 e = .yes :=
  review_iff check_3d9a3046d31d_29 e
example : tests check_3d9a3046d31d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第三十二条（节选）　南繁单位和南繁建设运营单位劳务用工应当优先安排供地农民和相关国有土地承包人。
适用语境与履行义务
-/
def check_d9e6a14006ed_32 : Rule :=
  ⟨"南繁单位和南繁建设运营单位劳务用工", "南繁单位和南繁建设运营单位劳务用工", "", "优先安排供地农民和相关国有土地承包人", .duty⟩
theorem rule_d9e6a14006ed_32 (e : Evidence) :
    review check_d9e6a14006ed_32 e = outcome check_d9e6a14006ed_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9e6a14006ed_32.context = .yes ∧ e.party check_d9e6a14006ed_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9e6a14006ed_32.action = .yes ∧ qualification check_d9e6a14006ed_32 e = .yes :=
  review_iff check_d9e6a14006ed_32 e
example : tests check_d9e6a14006ed_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十二条（节选）　人民代表大会的代表，受选民的监督，选民有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_0c99e12c1a6d_52 : Rule :=
  ⟨"人民代表大会的代表，受选民的监督", "选民", "", "罢免自己选出的代表", .right⟩
theorem rule_0c99e12c1a6d_52 (e : Evidence) :
    review check_0c99e12c1a6d_52 e = outcome check_0c99e12c1a6d_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c99e12c1a6d_52.context = .yes ∧ e.party check_0c99e12c1a6d_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c99e12c1a6d_52.action = .yes ∧ qualification check_0c99e12c1a6d_52 e = .yes :=
  review_iff check_0c99e12c1a6d_52 e
example : tests check_0c99e12c1a6d_52 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第九条（节选）　对上级人大常委会交办的信访件，应当在3个月内或者在上级人大常委会规定的期限内办结并报告结果。
适用语境与履行义务
-/
def check_c556b32112ac_9 : Rule :=
  ⟨"对上级人大常委会交办的信访件", "对上级人大常委会交办的信访件", "", "在3个月内或者在上级人大常委会规定的期限内办结并报告结果", .duty⟩
theorem rule_c556b32112ac_9 (e : Evidence) :
    review check_c556b32112ac_9 e = outcome check_c556b32112ac_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c556b32112ac_9.context = .yes ∧ e.party check_c556b32112ac_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c556b32112ac_9.action = .yes ∧ qualification check_c556b32112ac_9 e = .yes :=
  review_iff check_c556b32112ac_9 e
example : tests check_c556b32112ac_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十条（节选）　在人口集中地区和其他依法需要特殊保护的区域及其周边排放恶臭气体的企业事业单位和其他生产经营者，应当在市、县、自治县人民政府生态环境主管部门规定的期限内采用先进的技术、工艺和设备进行整改，防止恶臭气体排放。
适用语境与履行义务
-/
def check_2d7c3fc23df0_20 : Rule :=
  ⟨"在人口集中地区和其他依法需要特殊保护的区域及其周边排放恶臭气体的企业事业单位和其他生产经营者", "在人口集中地区和其他依法需要特殊保护的区域及其周边排放恶臭气体的企业事业单位和其他生产经营者", "", "在市、县、自治县人民政府生态环境主管部门规定的期限内采用先进的技术、工艺和设备进行整改，防止恶臭气体排放", .duty⟩
theorem rule_2d7c3fc23df0_20 (e : Evidence) :
    review check_2d7c3fc23df0_20 e = outcome check_2d7c3fc23df0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d7c3fc23df0_20.context = .yes ∧ e.party check_2d7c3fc23df0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d7c3fc23df0_20.action = .yes ∧ qualification check_2d7c3fc23df0_20 e = .yes :=
  review_iff check_2d7c3fc23df0_20 e
example : tests check_2d7c3fc23df0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十九条（节选）　特定问题调查委员会有权要求有关单位负责人汇报情况，调阅有关的案卷和材料，询问有关人员，组织听证、论证、专项审计和必要的鉴定。
适用语境与行使权利
-/
def check_2bb9efee1002_39 : Rule :=
  ⟨"特定问题调查委员会", "特定问题调查委员会", "", "要求有关单位负责人汇报情况，调阅有关的案卷和材料，询问有关人员，组织听证、论证、专项审计和必要的鉴定", .right⟩
theorem rule_2bb9efee1002_39 (e : Evidence) :
    review check_2bb9efee1002_39 e = outcome check_2bb9efee1002_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bb9efee1002_39.context = .yes ∧ e.party check_2bb9efee1002_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bb9efee1002_39.action = .yes ∧ qualification check_2bb9efee1002_39 e = .yes :=
  review_iff check_2bb9efee1002_39 e
example : tests check_2bb9efee1002_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十八条（节选）　已缴纳的海域使用金和填海成本应当予以抵减。
适用语境与履行义务
-/
def check_8cd26a304bbc_28 : Rule :=
  ⟨"已缴纳的海域使用金和填海成本", "已缴纳的海域使用金和填海成本", "", "予以抵减", .duty⟩
theorem rule_8cd26a304bbc_28 (e : Evidence) :
    review check_8cd26a304bbc_28 e = outcome check_8cd26a304bbc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cd26a304bbc_28.context = .yes ∧ e.party check_8cd26a304bbc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cd26a304bbc_28.action = .yes ∧ qualification check_8cd26a304bbc_28 e = .yes :=
  review_iff check_8cd26a304bbc_28 e
example : tests check_8cd26a304bbc_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第二十七条（节选）　设置出租汽车、校车临时停靠点（位）应当征求交通运输管理、教育等有关部门的意见。
适用语境与履行义务
-/
def check_e83476478a4d_27 : Rule :=
  ⟨"设置出租汽车、校车临时停靠点（位）", "设置出租汽车、校车临时停靠点（位）", "", "征求交通运输管理、教育等有关部门的意见", .duty⟩
theorem rule_e83476478a4d_27 (e : Evidence) :
    review check_e83476478a4d_27 e = outcome check_e83476478a4d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_27.context = .yes ∧ e.party check_e83476478a4d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_27.action = .yes ∧ qualification check_e83476478a4d_27 e = .yes :=
  review_iff check_e83476478a4d_27 e
example : tests check_e83476478a4d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第二十九条（节选）　道路主管部门在批准占用道路施工作业时，应当充分考虑正常通行的需要，严格控制施工路段和时间，公示已批准的大修、中修和改建工程的施工时间和工期并加强监督管理，督促按时完成。
适用语境与履行义务
-/
def check_e83476478a4d_29 : Rule :=
  ⟨"道路主管部门在批准占用道路施工作业时", "道路主管部门在批准占用道路施工作业时", "", "充分考虑正常通行的需要，严格控制施工路段和时间，公示已批准的大修、中修和改建工程的施工时间和工期并加强监督管理，督促按时完成", .duty⟩
theorem rule_e83476478a4d_29 (e : Evidence) :
    review check_e83476478a4d_29 e = outcome check_e83476478a4d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_29.context = .yes ∧ e.party check_e83476478a4d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_29.action = .yes ∧ qualification check_e83476478a4d_29 e = .yes :=
  review_iff check_e83476478a4d_29 e
example : tests check_e83476478a4d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十八条（节选）　当事人提供相应的合法证明或者补办相应手续的，应当及时退还机动车。
限定方式与履行义务
-/
def check_e83476478a4d_78 : Rule :=
  ⟨"当事人提供相应的合法证明或者补办相应手续的", "当事人提供相应的合法证明或者补办相应手续的", "及时", "退还机动车", .duty⟩
theorem rule_e83476478a4d_78 (e : Evidence) :
    review check_e83476478a4d_78 e = outcome check_e83476478a4d_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_78.context = .yes ∧ e.party check_e83476478a4d_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_78.action = .yes ∧ qualification check_e83476478a4d_78 e = .yes :=
  review_iff check_e83476478a4d_78 e
example : tests check_e83476478a4d_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第五条（节选）　适龄公民应当积极报名应征。
适用语境与履行义务
-/
def check_01ae8465a5f7_5 : Rule :=
  ⟨"适龄公民", "适龄公民", "", "积极报名应征", .duty⟩
theorem rule_01ae8465a5f7_5 (e : Evidence) :
    review check_01ae8465a5f7_5 e = outcome check_01ae8465a5f7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_5.context = .yes ∧ e.party check_01ae8465a5f7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_5.action = .yes ∧ qualification check_01ae8465a5f7_5 e = .yes :=
  review_iff check_01ae8465a5f7_5 e
example : tests check_01ae8465a5f7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第六条（节选）　应征公民为维持家庭生活的唯一劳动力的，可以缓征。
适用语境与选择办理
-/
def check_01ae8465a5f7_6 : Rule :=
  ⟨"应征公民为维持家庭生活的唯一劳动力的", "应征公民为维持家庭生活的唯一劳动力的", "", "缓征", .choice⟩
theorem rule_01ae8465a5f7_6 (e : Evidence) :
    review check_01ae8465a5f7_6 e = outcome check_01ae8465a5f7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_6.context = .yes ∧ e.party check_01ae8465a5f7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_6.action = .yes ∧ qualification check_01ae8465a5f7_6 e = .yes :=
  review_iff check_01ae8465a5f7_6 e
example : tests check_01ae8465a5f7_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十五条（节选）　政治审查工作人员必须严格执行国家有关征集公民服现役政治条件的规定，重点查清应征公民的户籍、文化程度、职业、现实表现等情况。
适用语境与履行义务
-/
def check_01ae8465a5f7_25 : Rule :=
  ⟨"政治审查工作人员", "政治审查工作人员", "", "严格执行国家有关征集公民服现役政治条件的规定，重点查清应征公民的户籍、文化程度、职业、现实表现等情况", .duty⟩
theorem rule_01ae8465a5f7_25 (e : Evidence) :
    review check_01ae8465a5f7_25 e = outcome check_01ae8465a5f7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_25.context = .yes ∧ e.party check_01ae8465a5f7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_25.action = .yes ∧ qualification check_01ae8465a5f7_25 e = .yes :=
  review_iff check_01ae8465a5f7_25 e
example : tests check_01ae8465a5f7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十二条（节选）　无障碍设施的所有权人或者管理人应当在明显位置设置符合标准的无障碍标志标识，并及时对损毁、脱落的无障碍标志标识进行修复，确保无障碍标志标识正常使用。
适用语境与履行义务
-/
def check_a5a87b670d7f_22 : Rule :=
  ⟨"无障碍设施的所有权人或者管理人", "无障碍设施的所有权人或者管理人", "", "在明显位置设置符合标准的无障碍标志标识，并及时对损毁、脱落的无障碍标志标识进行修复，确保无障碍标志标识正常使用", .duty⟩
theorem rule_a5a87b670d7f_22 (e : Evidence) :
    review check_a5a87b670d7f_22 e = outcome check_a5a87b670d7f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5a87b670d7f_22.context = .yes ∧ e.party check_a5a87b670d7f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5a87b670d7f_22.action = .yes ∧ qualification check_a5a87b670d7f_22 e = .yes :=
  review_iff check_a5a87b670d7f_22 e
example : tests check_a5a87b670d7f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十三条（节选）　无障碍设施的所有权人或者管理人应当加强对无障碍设施的维护、管理，及时对损毁或者有故障的无障碍设施进行维修、改造，确保无障碍设施正常使用。
适用语境与履行义务
-/
def check_a5a87b670d7f_23 : Rule :=
  ⟨"无障碍设施的所有权人或者管理人", "无障碍设施的所有权人或者管理人", "", "加强对无障碍设施的维护、管理，及时对损毁或者有故障的无障碍设施进行维修、改造，确保无障碍设施正常使用", .duty⟩
theorem rule_a5a87b670d7f_23 (e : Evidence) :
    review check_a5a87b670d7f_23 e = outcome check_a5a87b670d7f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5a87b670d7f_23.context = .yes ∧ e.party check_a5a87b670d7f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5a87b670d7f_23.action = .yes ∧ qualification check_a5a87b670d7f_23 e = .yes :=
  review_iff check_a5a87b670d7f_23 e
example : tests check_a5a87b670d7f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第十七条（节选）　重要生态区域和生态脆弱区域、乡镇（街道）、村（社区）林长应当根据工作需要增加巡林频次，并做好巡林记录。
适用语境与履行义务
-/
def check_6da3d22aaf0e_17 : Rule :=
  ⟨"重要生态区域和生态脆弱区域、乡镇（街道）、村（社区）林长", "重要生态区域和生态脆弱区域、乡镇（街道）、村（社区）林长", "", "根据工作需要增加巡林频次，并做好巡林记录", .duty⟩
theorem rule_6da3d22aaf0e_17 (e : Evidence) :
    review check_6da3d22aaf0e_17 e = outcome check_6da3d22aaf0e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6da3d22aaf0e_17.context = .yes ∧ e.party check_6da3d22aaf0e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6da3d22aaf0e_17.action = .yes ∧ qualification check_6da3d22aaf0e_17 e = .yes :=
  review_iff check_6da3d22aaf0e_17 e
example : tests check_6da3d22aaf0e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第十九条（节选）　森林防火期内，经省人民政府批准，林业主管部门可以设立临时性的森林防火检查站，对进入森林防火区的车辆和人员进行森林防火检查。
适用语境与选择办理
-/
def check_e9152350f818_19 : Rule :=
  ⟨"森林防火期内，经省人民政府批准", "林业主管部门", "", "设立临时性的森林防火检查站，对进入森林防火区的车辆和人员进行森林防火检查", .choice⟩
theorem rule_e9152350f818_19 (e : Evidence) :
    review check_e9152350f818_19 e = outcome check_e9152350f818_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_19.context = .yes ∧ e.party check_e9152350f818_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_19.action = .yes ∧ qualification check_e9152350f818_19 e = .yes :=
  review_iff check_e9152350f818_19 e
example : tests check_e9152350f818_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十三条（节选）　对自然保护区、风景名胜区、森林公园、重点生态公益林区，县级以上人民政府可以划定常年禁火区，实行用火管制。
适用语境与选择办理
-/
def check_e9152350f818_23 : Rule :=
  ⟨"对自然保护区、风景名胜区、森林公园、重点生态公益林区", "县级以上人民政府", "", "划定常年禁火区，实行用火管制", .choice⟩
theorem rule_e9152350f818_23 (e : Evidence) :
    review check_e9152350f818_23 e = outcome check_e9152350f818_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_23.context = .yes ∧ e.party check_e9152350f818_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_23.action = .yes ∧ qualification check_e9152350f818_23 e = .yes :=
  review_iff check_e9152350f818_23 e
example : tests check_e9152350f818_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十二条（节选）　编制国土空间规划和区域、流域的建设开发利用规划，以及农业、林业、能源、环境保护、海洋渔业、水利、交通运输、旅游等专项规划，应当考虑气象灾害防御的要求。
适用语境与履行义务
-/
def check_8dff7c4621df_12 : Rule :=
  ⟨"编制国土空间规划和区域、流域的建设开发利用规划，以及农业、林业、能源、环境保护、海洋渔业、水利、交通运输、旅游等专项规划", "编制国土空间规划和区域、流域的建设开发利用规划，以及农业、林业、能源、环境保护、海洋渔业、水利、交通运输、旅游等专项规划", "", "考虑气象灾害防御的要求", .duty⟩
theorem rule_8dff7c4621df_12 (e : Evidence) :
    review check_8dff7c4621df_12 e = outcome check_8dff7c4621df_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dff7c4621df_12.context = .yes ∧ e.party check_8dff7c4621df_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dff7c4621df_12.action = .yes ∧ qualification check_8dff7c4621df_12 e = .yes :=
  review_iff check_8dff7c4621df_12 e
example : tests check_8dff7c4621df_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第五条（节选）　省和沿海市、县、自治县人民政府应当逐步加大对海洋环境保护、海洋生态建设和海洋环境监测能力建设的资金投入，所需经费纳入同级财政预算，给予资金保障。
适用语境与履行义务
-/
def check_cf28889c0d39_5 : Rule :=
  ⟨"省和沿海市、县、自治县人民政府", "省和沿海市、县、自治县人民政府", "", "逐步加大对海洋环境保护、海洋生态建设和海洋环境监测能力建设的资金投入，所需经费纳入同级财政预算，给予资金保障", .duty⟩
theorem rule_cf28889c0d39_5 (e : Evidence) :
    review check_cf28889c0d39_5 e = outcome check_cf28889c0d39_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf28889c0d39_5.context = .yes ∧ e.party check_cf28889c0d39_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf28889c0d39_5.action = .yes ∧ qualification check_cf28889c0d39_5 e = .yes :=
  review_iff check_cf28889c0d39_5 e
example : tests check_cf28889c0d39_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十九条（节选）　因气候变化、自然灾害、历史原因或者公共利益等造成湿地生态功能退化或者破坏，经科学论证需要恢复的，县级以上人民政府应当采取封育、禁牧、退耕、截污、恢复植被等措施，进行重建或者修复改造，逐步恢复湿地生态和碳汇功能。
适用语境与履行义务
-/
def check_5ff4e28f3b90_19 : Rule :=
  ⟨"因气候变化、自然灾害、历史原因或者公共利益等造成湿地生态功能退化或者破坏，经科学论证需要恢复的", "县级以上人民政府", "", "采取封育、禁牧、退耕、截污、恢复植被等措施，进行重建或者修复改造，逐步恢复湿地生态和碳汇功能", .duty⟩
theorem rule_5ff4e28f3b90_19 (e : Evidence) :
    review check_5ff4e28f3b90_19 e = outcome check_5ff4e28f3b90_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ff4e28f3b90_19.context = .yes ∧ e.party check_5ff4e28f3b90_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ff4e28f3b90_19.action = .yes ∧ qualification check_5ff4e28f3b90_19 e = .yes :=
  review_iff check_5ff4e28f3b90_19 e
example : tests check_5ff4e28f3b90_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二条（节选）　爱国卫生工作应当倡导文明健康绿色环保的生活方式，开展健康知识普及，树立良好饮食风尚，推广文明健康生活习惯。
适用语境与履行义务
-/
def check_1e8dbf9f5a46_2 : Rule :=
  ⟨"爱国卫生工作", "爱国卫生工作", "", "倡导文明健康绿色环保的生活方式，开展健康知识普及，树立良好饮食风尚，推广文明健康生活习惯", .duty⟩
theorem rule_1e8dbf9f5a46_2 (e : Evidence) :
    review check_1e8dbf9f5a46_2 e = outcome check_1e8dbf9f5a46_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_2.context = .yes ∧ e.party check_1e8dbf9f5a46_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_2.action = .yes ∧ qualification check_1e8dbf9f5a46_2 e = .yes :=
  review_iff check_1e8dbf9f5a46_2 e
example : tests check_1e8dbf9f5a46_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第九条（节选）　国家公园、自然保护区、自然公园等经调整优化后的自然保护地和未划入自然保护地的红树林湿地应当划入生态保护红线。
适用语境与履行义务
-/
def check_5b94af03ea2b_9 : Rule :=
  ⟨"国家公园、自然保护区、自然公园等经调整优化后的自然保护地和未划入自然保护地的红树林湿地", "国家公园、自然保护区、自然公园等经调整优化后的自然保护地和未划入自然保护地的红树林湿地", "", "划入生态保护红线", .duty⟩
theorem rule_5b94af03ea2b_9 (e : Evidence) :
    review check_5b94af03ea2b_9 e = outcome check_5b94af03ea2b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b94af03ea2b_9.context = .yes ∧ e.party check_5b94af03ea2b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b94af03ea2b_9.action = .yes ∧ qualification check_5b94af03ea2b_9 e = .yes :=
  review_iff check_5b94af03ea2b_9 e
example : tests check_5b94af03ea2b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第十三条（节选）　持卡人应当妥善保管社会保障卡及其密码。
适用语境与履行义务
-/
def check_9df6b84a995e_13 : Rule :=
  ⟨"持卡人", "持卡人", "", "妥善保管社会保障卡及其密码", .duty⟩
theorem rule_9df6b84a995e_13 (e : Evidence) :
    review check_9df6b84a995e_13 e = outcome check_9df6b84a995e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9df6b84a995e_13.context = .yes ∧ e.party check_9df6b84a995e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9df6b84a995e_13.action = .yes ∧ qualification check_9df6b84a995e_13 e = .yes :=
  review_iff check_9df6b84a995e_13 e
example : tests check_9df6b84a995e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十六条（节选）　科协可以向有关单位举荐科技人才，推荐科学技术成果，促进科学技术成果的转化。
适用语境与选择办理
-/
def check_6ad3129aa173_16 : Rule :=
  ⟨"科协", "科协", "", "向有关单位举荐科技人才，推荐科学技术成果，促进科学技术成果的转化", .choice⟩
theorem rule_6ad3129aa173_16 (e : Evidence) :
    review check_6ad3129aa173_16 e = outcome check_6ad3129aa173_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ad3129aa173_16.context = .yes ∧ e.party check_6ad3129aa173_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ad3129aa173_16.action = .yes ∧ qualification check_6ad3129aa173_16 e = .yes :=
  review_iff check_6ad3129aa173_16 e
example : tests check_6ad3129aa173_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十三条（节选）　以红十字命名、冠名的单位，应当依法使用红十字标志和名称，承担红十字相关义务。
适用语境与履行义务
-/
def check_71b23470f524_23 : Rule :=
  ⟨"以红十字命名、冠名的单位", "以红十字命名、冠名的单位", "", "依法使用红十字标志和名称，承担红十字相关义务", .duty⟩
theorem rule_71b23470f524_23 (e : Evidence) :
    review check_71b23470f524_23 e = outcome check_71b23470f524_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_71b23470f524_23.context = .yes ∧ e.party check_71b23470f524_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71b23470f524_23.action = .yes ∧ qualification check_71b23470f524_23 e = .yes :=
  review_iff check_71b23470f524_23 e
example : tests check_71b23470f524_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第九条（节选）　各级人民政府、政府统计机构和有关部门可以根据统计工作需要，依法委托社会调查机构或者其他组织进行统计调查。
适用语境与选择办理
-/
def check_e80af3bbafce_9 : Rule :=
  ⟨"各级人民政府、政府统计机构和有关部门", "各级人民政府、政府统计机构和有关部门", "", "根据统计工作需要，依法委托社会调查机构或者其他组织进行统计调查", .choice⟩
theorem rule_e80af3bbafce_9 (e : Evidence) :
    review check_e80af3bbafce_9 e = outcome check_e80af3bbafce_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e80af3bbafce_9.context = .yes ∧ e.party check_e80af3bbafce_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e80af3bbafce_9.action = .yes ∧ qualification check_e80af3bbafce_9 e = .yes :=
  review_iff check_e80af3bbafce_9 e
example : tests check_e80af3bbafce_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第五条（节选）　任何单位和个人有权对船舶污染环境的行为，及船舶污染防治监督管理人员的违法失职行为进行监督和检举。
适用语境与行使权利
-/
def check_3ea86ae5dc84_5 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对船舶污染环境的行为，及船舶污染防治监督管理人员的违法失职行为进行监督和检举", .right⟩
theorem rule_3ea86ae5dc84_5 (e : Evidence) :
    review check_3ea86ae5dc84_5 e = outcome check_3ea86ae5dc84_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea86ae5dc84_5.context = .yes ∧ e.party check_3ea86ae5dc84_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea86ae5dc84_5.action = .yes ∧ qualification check_3ea86ae5dc84_5 e = .yes :=
  review_iff check_3ea86ae5dc84_5 e
example : tests check_3ea86ae5dc84_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十六条（节选）　船舶污染物接收、转运单位应当将船舶污染物移交具有相应资质的处置单位依法处置。
适用语境与履行义务
-/
def check_3ea86ae5dc84_16 : Rule :=
  ⟨"船舶污染物接收、转运单位", "船舶污染物接收、转运单位", "", "将船舶污染物移交具有相应资质的处置单位依法处置", .duty⟩
theorem rule_3ea86ae5dc84_16 (e : Evidence) :
    review check_3ea86ae5dc84_16 e = outcome check_3ea86ae5dc84_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea86ae5dc84_16.context = .yes ∧ e.party check_3ea86ae5dc84_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea86ae5dc84_16.action = .yes ∧ qualification check_3ea86ae5dc84_16 e = .yes :=
  review_iff check_3ea86ae5dc84_16 e
example : tests check_3ea86ae5dc84_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第五条（节选）　集体合同约定的劳动报酬、劳动条件等标准不得低于当地人民政府规定的最低标准。
适用语境与禁止行为
-/
def check_c4ae13643224_5 : Rule :=
  ⟨"集体合同约定的劳动报酬、劳动条件等标准", "集体合同约定的劳动报酬、劳动条件等标准", "", "低于当地人民政府规定的最低标准", .ban⟩
theorem rule_c4ae13643224_5 (e : Evidence) :
    review check_c4ae13643224_5 e = outcome check_c4ae13643224_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4ae13643224_5.context = .yes ∧ e.party check_c4ae13643224_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4ae13643224_5.action = .yes ∧ qualification check_c4ae13643224_5 e = .yes :=
  review_iff check_c4ae13643224_5 e
example : tests check_c4ae13643224_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十一条（节选）　用人单位与本单位职工签订的集体合同，其劳动报酬和劳动条件等标准不得低于区域性、行业性集体合同的规定。
适用语境与禁止行为
-/
def check_c4ae13643224_41 : Rule :=
  ⟨"用人单位与本单位职工签订的集体合同", "其劳动报酬和劳动条件等标准", "", "低于区域性、行业性集体合同的规定", .ban⟩
theorem rule_c4ae13643224_41 (e : Evidence) :
    review check_c4ae13643224_41 e = outcome check_c4ae13643224_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4ae13643224_41.context = .yes ∧ e.party check_c4ae13643224_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4ae13643224_41.action = .yes ∧ qualification check_c4ae13643224_41 e = .yes :=
  review_iff check_c4ae13643224_41 e
example : tests check_c4ae13643224_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第九条（节选）　游泳场所、水上游乐场应当按照规定采取相应安全措施。
适用语境与履行义务
-/
def check_9eab14b58129_9 : Rule :=
  ⟨"游泳场所、水上游乐场", "游泳场所、水上游乐场", "", "按照规定采取相应安全措施", .duty⟩
theorem rule_9eab14b58129_9 (e : Evidence) :
    review check_9eab14b58129_9 e = outcome check_9eab14b58129_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eab14b58129_9.context = .yes ∧ e.party check_9eab14b58129_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eab14b58129_9.action = .yes ∧ qualification check_9eab14b58129_9 e = .yes :=
  review_iff check_9eab14b58129_9 e
example : tests check_9eab14b58129_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
