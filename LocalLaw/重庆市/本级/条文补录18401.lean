import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十条（节选）　养老服务设施应当按照国家标准和本市规定进行建设，
首项明确行为的履行义务
-/
def check_d1e863f783fb_20 : Rule :=
  ⟨"本条适用范围与共同条件", "养老服务设施", "", "按照国家标准和本市规定进行建设", .duty⟩
theorem rule_d1e863f783fb_20 (e : Evidence) :
    review check_d1e863f783fb_20 e = outcome check_d1e863f783fb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1e863f783fb_20.context = .yes ∧ e.party check_d1e863f783fb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1e863f783fb_20.action = .yes ∧ qualification check_d1e863f783fb_20 e = .yes :=
  review_iff check_d1e863f783fb_20 e
example : tests check_d1e863f783fb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第九条（节选）　哲学社会科学工作主管部门应当组织哲学社会科学机构实施哲学社会科学创新工程，
首项明确行为的履行义务
-/
def check_c7dc6621b01a_9 : Rule :=
  ⟨"本条适用范围与共同条件", "哲学社会科学工作主管部门", "", "组织哲学社会科学机构实施哲学社会科学创新工程", .duty⟩
theorem rule_c7dc6621b01a_9 (e : Evidence) :
    review check_c7dc6621b01a_9 e = outcome check_c7dc6621b01a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7dc6621b01a_9.context = .yes ∧ e.party check_c7dc6621b01a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7dc6621b01a_9.action = .yes ∧ qualification check_c7dc6621b01a_9 e = .yes :=
  review_iff check_c7dc6621b01a_9 e
example : tests check_c7dc6621b01a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十五条（节选）　市和区县（自治县）教育考试机构、考点以及评卷场应当按规定建立试卷保密保管室，
首项明确行为的履行义务
-/
def check_dcc49163d979_35 : Rule :=
  ⟨"市和区县（自治县）教育考试机构、考点以及评卷场", "本分句依上下文确定的适用主体", "", "按规定建立试卷保密保管室", .duty⟩
theorem rule_dcc49163d979_35 (e : Evidence) :
    review check_dcc49163d979_35 e = outcome check_dcc49163d979_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc49163d979_35.context = .yes ∧ e.party check_dcc49163d979_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc49163d979_35.action = .yes ∧ qualification check_dcc49163d979_35 e = .yes :=
  review_iff check_dcc49163d979_35 e
example : tests check_dcc49163d979_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十七条（节选）　登记机构对各类申请材料目录应当予以公示，
首项明确行为的履行义务
-/
def check_093e81c0475a_17 : Rule :=
  ⟨"本条适用范围与共同条件", "登记机构对各类申请材料目录", "", "予以公示", .duty⟩
theorem rule_093e81c0475a_17 (e : Evidence) :
    review check_093e81c0475a_17 e = outcome check_093e81c0475a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_093e81c0475a_17.context = .yes ∧ e.party check_093e81c0475a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_093e81c0475a_17.action = .yes ∧ qualification check_093e81c0475a_17 e = .yes :=
  review_iff check_093e81c0475a_17 e
example : tests check_093e81c0475a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六十一条（节选）　城乡规划主管部门和乡（镇）人民政府、街道办事处应当依据依法批准的详细规划、乡规划、村规划作出规划许可，
首项明确行为的履行义务
-/
def check_be7bfb6ca5d0_61 : Rule :=
  ⟨"本条适用范围与共同条件", "城乡规划主管部门和乡（镇）人民政府、街道办事处", "", "依据依法批准的详细规划、乡规划、村规划作出规划许可", .duty⟩
theorem rule_be7bfb6ca5d0_61 (e : Evidence) :
    review check_be7bfb6ca5d0_61 e = outcome check_be7bfb6ca5d0_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_be7bfb6ca5d0_61.context = .yes ∧ e.party check_be7bfb6ca5d0_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be7bfb6ca5d0_61.action = .yes ∧ qualification check_be7bfb6ca5d0_61 e = .yes :=
  review_iff check_be7bfb6ca5d0_61 e
example : tests check_be7bfb6ca5d0_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十五条（节选）　离婚或丧偶妇女有权处理个人所有的财产，
首项明确行为的行使权利
-/
def check_9d665c54bbbc_45 : Rule :=
  ⟨"离婚或丧偶妇女", "本分句依上下文确定的适用主体", "", "处理个人所有的财产", .right⟩
theorem rule_9d665c54bbbc_45 (e : Evidence) :
    review check_9d665c54bbbc_45 e = outcome check_9d665c54bbbc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d665c54bbbc_45.context = .yes ∧ e.party check_9d665c54bbbc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d665c54bbbc_45.action = .yes ∧ qualification check_9d665c54bbbc_45 e = .yes :=
  review_iff check_9d665c54bbbc_45 e
example : tests check_9d665c54bbbc_45 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十三条（节选）　从事养殖生产应当保护水域生态环境，
首项明确行为的履行义务
-/
def check_d8770e9b5b00_13 : Rule :=
  ⟨"从事养殖生产", "本分句依上下文确定的适用主体", "", "保护水域生态环境", .duty⟩
theorem rule_d8770e9b5b00_13 (e : Evidence) :
    review check_d8770e9b5b00_13 e = outcome check_d8770e9b5b00_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8770e9b5b00_13.context = .yes ∧ e.party check_d8770e9b5b00_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8770e9b5b00_13.action = .yes ∧ qualification check_d8770e9b5b00_13 e = .yes :=
  review_iff check_d8770e9b5b00_13 e
example : tests check_d8770e9b5b00_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第九条（节选）　市、区县（自治县）红十字会应当依法参与、推动无偿献血工作，
首项明确行为的履行义务
-/
def check_19c49ad7ff09_9 : Rule :=
  ⟨"市、区县（自治县）红十字会", "本分句依上下文确定的适用主体", "依法", "参与、推动无偿献血工作", .duty⟩
theorem rule_19c49ad7ff09_9 (e : Evidence) :
    review check_19c49ad7ff09_9 e = outcome check_19c49ad7ff09_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c49ad7ff09_9.context = .yes ∧ e.party check_19c49ad7ff09_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c49ad7ff09_9.action = .yes ∧ qualification check_19c49ad7ff09_9 e = .yes :=
  review_iff check_19c49ad7ff09_9 e
example : tests check_19c49ad7ff09_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十一条（节选）　各级工会兴办的企业、事业单位，应当依法注册登记，
首项明确行为的履行义务
-/
def check_bbaa37f8d789_41 : Rule :=
  ⟨"各级工会兴办的企业、事业单位，", "本分句依上下文确定的适用主体", "依法", "注册登记", .duty⟩
theorem rule_bbaa37f8d789_41 (e : Evidence) :
    review check_bbaa37f8d789_41 e = outcome check_bbaa37f8d789_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbaa37f8d789_41.context = .yes ∧ e.party check_bbaa37f8d789_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbaa37f8d789_41.action = .yes ∧ qualification check_bbaa37f8d789_41 e = .yes :=
  review_iff check_bbaa37f8d789_41 e
example : tests check_bbaa37f8d789_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第四十八条（节选）　在主城区的城区道路上行驶的机动车辆应当保持整洁，
首项明确行为的履行义务
-/
def check_2d3be3925d68_48 : Rule :=
  ⟨"在主城区的城区道路上行驶的机动车辆", "本分句依上下文确定的适用主体", "", "保持整洁", .duty⟩
theorem rule_2d3be3925d68_48 (e : Evidence) :
    review check_2d3be3925d68_48 e = outcome check_2d3be3925d68_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d3be3925d68_48.context = .yes ∧ e.party check_2d3be3925d68_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d3be3925d68_48.action = .yes ∧ qualification check_2d3be3925d68_48 e = .yes :=
  review_iff check_2d3be3925d68_48 e
example : tests check_2d3be3925d68_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五十八条（节选）　建设工地周围环境应当保持清洁，
首项明确行为的履行义务
-/
def check_2d3be3925d68_58 : Rule :=
  ⟨"建设工地周围环境", "本分句依上下文确定的适用主体", "", "保持清洁", .duty⟩
theorem rule_2d3be3925d68_58 (e : Evidence) :
    review check_2d3be3925d68_58 e = outcome check_2d3be3925d68_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d3be3925d68_58.context = .yes ∧ e.party check_2d3be3925d68_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d3be3925d68_58.action = .yes ∧ qualification check_2d3be3925d68_58 e = .yes :=
  review_iff check_2d3be3925d68_58 e
example : tests check_2d3be3925d68_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十四条（节选）　各级人民政府以及有关部门应当加强国家安全人民防线建设，
首项明确行为的履行义务
-/
def check_0efdf1de99bd_24 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府以及有关部门", "", "加强国家安全人民防线建设", .duty⟩
theorem rule_0efdf1de99bd_24 (e : Evidence) :
    review check_0efdf1de99bd_24 e = outcome check_0efdf1de99bd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efdf1de99bd_24.context = .yes ∧ e.party check_0efdf1de99bd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efdf1de99bd_24.action = .yes ∧ qualification check_0efdf1de99bd_24 e = .yes :=
  review_iff check_0efdf1de99bd_24 e
example : tests check_0efdf1de99bd_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十八条（节选）　设计开发、运行维护单位应当严格按照约定依法处理数据，
首项明确行为的履行义务
-/
def check_6bd4072b5580_28 : Rule :=
  ⟨"本条适用范围与共同条件", "设计开发、运行维护单位", "严格", "按照约定依法处理数据", .duty⟩
theorem rule_6bd4072b5580_28 (e : Evidence) :
    review check_6bd4072b5580_28 e = outcome check_6bd4072b5580_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd4072b5580_28.context = .yes ∧ e.party check_6bd4072b5580_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd4072b5580_28.action = .yes ∧ qualification check_6bd4072b5580_28 e = .yes :=
  review_iff check_6bd4072b5580_28 e
example : tests check_6bd4072b5580_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二十九条（节选）　有条件的地方应当实行多水源、多水厂联网供水，
首项明确行为的履行义务
-/
def check_c4c5ea623b58_29 : Rule :=
  ⟨"有条件的地方", "本分句依上下文确定的适用主体", "", "实行多水源、多水厂联网供水", .duty⟩
theorem rule_c4c5ea623b58_29 (e : Evidence) :
    review check_c4c5ea623b58_29 e = outcome check_c4c5ea623b58_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4c5ea623b58_29.context = .yes ∧ e.party check_c4c5ea623b58_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4c5ea623b58_29.action = .yes ∧ qualification check_c4c5ea623b58_29 e = .yes :=
  review_iff check_c4c5ea623b58_29 e
example : tests check_c4c5ea623b58_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当制定完善疫区、疫点管理制度，
首项明确行为的履行义务
-/
def check_bc3a952aa0f2_14 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县（自治县）人民政府", "", "制定完善疫区、疫点管理制度", .duty⟩
theorem rule_bc3a952aa0f2_14 (e : Evidence) :
    review check_bc3a952aa0f2_14 e = outcome check_bc3a952aa0f2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3a952aa0f2_14.context = .yes ∧ e.party check_bc3a952aa0f2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3a952aa0f2_14.action = .yes ∧ qualification check_bc3a952aa0f2_14 e = .yes :=
  review_iff check_bc3a952aa0f2_14 e
example : tests check_bc3a952aa0f2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五十六条（节选）　单一水源供水的区县（自治县）人民政府应当建设应急水源或者备用水源，
首项明确行为的履行义务
-/
def check_a2ce1adef102_56 : Rule :=
  ⟨"本条适用范围与共同条件", "单一水源供水的区县（自治县）人民政府", "", "建设应急水源或者备用水源", .duty⟩
theorem rule_a2ce1adef102_56 (e : Evidence) :
    review check_a2ce1adef102_56 e = outcome check_a2ce1adef102_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_56.context = .yes ∧ e.party check_a2ce1adef102_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_56.action = .yes ∧ qualification check_a2ce1adef102_56 e = .yes :=
  review_iff check_a2ce1adef102_56 e
example : tests check_a2ce1adef102_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十六条（节选）　国家规定的特殊建设工程，建设单位应当向住房城乡建设部门申请消防设计审查，
首项明确行为的履行义务
-/
def check_e044c29a15fc_26 : Rule :=
  ⟨"国家规定的特殊建设工程", "建设单位", "", "向住房城乡建设部门申请消防设计审查", .duty⟩
theorem rule_e044c29a15fc_26 (e : Evidence) :
    review check_e044c29a15fc_26 e = outcome check_e044c29a15fc_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_26.context = .yes ∧ e.party check_e044c29a15fc_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_26.action = .yes ∧ qualification check_e044c29a15fc_26 e = .yes :=
  review_iff check_e044c29a15fc_26 e
example : tests check_e044c29a15fc_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十一条（节选）　瓶装气体销售单位不得使用未取得许可生产的气瓶，
首项明确行为的禁止行为
-/
def check_27101f8a98b3_31 : Rule :=
  ⟨"本条适用范围与共同条件", "瓶装气体销售单位", "", "使用未取得许可生产的气瓶", .ban⟩
theorem rule_27101f8a98b3_31 (e : Evidence) :
    review check_27101f8a98b3_31 e = outcome check_27101f8a98b3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_27101f8a98b3_31.context = .yes ∧ e.party check_27101f8a98b3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27101f8a98b3_31.action = .yes ∧ qualification check_27101f8a98b3_31 e = .yes :=
  review_iff check_27101f8a98b3_31 e
example : tests check_27101f8a98b3_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第二十四条（节选）　企业、高等学校、科研机构等可以采取股权、期权、分红等方式激励科学技术人员开展科技成果研发、转化，
首项明确行为的选择办理
-/
def check_cadb0a146849_24 : Rule :=
  ⟨"企业、高等学校、科研机构等", "本分句依上下文确定的适用主体", "", "采取股权、期权、分红等方式激励科学技术人员开展科技成果研发、转化", .choice⟩
theorem rule_cadb0a146849_24 (e : Evidence) :
    review check_cadb0a146849_24 e = outcome check_cadb0a146849_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadb0a146849_24.context = .yes ∧ e.party check_cadb0a146849_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadb0a146849_24.action = .yes ∧ qualification check_cadb0a146849_24 e = .yes :=
  review_iff check_cadb0a146849_24 e
example : tests check_cadb0a146849_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当根据禁毒工作需要组织公安、林业、农业等相关部门，
首项明确行为的履行义务
-/
def check_ed1e06f43f4a_19 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县（自治县）人民政府", "", "根据禁毒工作需要组织公安、林业、农业等相关部门", .duty⟩
theorem rule_ed1e06f43f4a_19 (e : Evidence) :
    review check_ed1e06f43f4a_19 e = outcome check_ed1e06f43f4a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_19.context = .yes ∧ e.party check_ed1e06f43f4a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_19.action = .yes ∧ qualification check_ed1e06f43f4a_19 e = .yes :=
  review_iff check_ed1e06f43f4a_19 e
example : tests check_ed1e06f43f4a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第二十七条（节选）　汽车租赁企业应当加强对租赁汽车的管理，
首项明确行为的履行义务
-/
def check_ed1e06f43f4a_27 : Rule :=
  ⟨"本条适用范围与共同条件", "汽车租赁企业", "", "加强对租赁汽车的管理", .duty⟩
theorem rule_ed1e06f43f4a_27 (e : Evidence) :
    review check_ed1e06f43f4a_27 e = outcome check_ed1e06f43f4a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed1e06f43f4a_27.context = .yes ∧ e.party check_ed1e06f43f4a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed1e06f43f4a_27.action = .yes ∧ qualification check_ed1e06f43f4a_27 e = .yes :=
  review_iff check_ed1e06f43f4a_27 e
example : tests check_ed1e06f43f4a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十二条（节选）　市农业农村、林业主管部门应当加强种业数字化建设，
首项明确行为的履行义务
-/
def check_a6e075c21a58_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市农业农村、林业主管部门", "", "加强种业数字化建设", .duty⟩
theorem rule_a6e075c21a58_22 (e : Evidence) :
    review check_a6e075c21a58_22 e = outcome check_a6e075c21a58_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6e075c21a58_22.context = .yes ∧ e.party check_a6e075c21a58_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6e075c21a58_22.action = .yes ∧ qualification check_a6e075c21a58_22 e = .yes :=
  review_iff check_a6e075c21a58_22 e
example : tests check_a6e075c21a58_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当建立健全突发事件应对管理培训制度，
首项明确行为的履行义务
-/
def check_423c1931157d_37 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县（自治县）人民政府", "", "建立健全突发事件应对管理培训制度", .duty⟩
theorem rule_423c1931157d_37 (e : Evidence) :
    review check_423c1931157d_37 e = outcome check_423c1931157d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_37.context = .yes ∧ e.party check_423c1931157d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_37.action = .yes ∧ qualification check_423c1931157d_37 e = .yes :=
  review_iff check_423c1931157d_37 e
example : tests check_423c1931157d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十条（节选）　市、区县（自治县）人民政府及其有关部门应当建立健全突发事件监测制度，
首项明确行为的履行义务
-/
def check_423c1931157d_40 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县（自治县）人民政府及其有关部门", "", "建立健全突发事件监测制度", .duty⟩
theorem rule_423c1931157d_40 (e : Evidence) :
    review check_423c1931157d_40 e = outcome check_423c1931157d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_40.context = .yes ∧ e.party check_423c1931157d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_40.action = .yes ∧ qualification check_423c1931157d_40 e = .yes :=
  review_iff check_423c1931157d_40 e
example : tests check_423c1931157d_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第二十二条（节选）　市和区县（自治县）人大常委会应当对本级人民政府及其所属部门建立和执行行政执法责任制的情况进行检查，
首项明确行为的履行义务
-/
def check_a1cf67ed8b99_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区县（自治县）人大常委会", "", "对本级人民政府及其所属部门建立和执行行政执法责任制的情况进行检查", .duty⟩
theorem rule_a1cf67ed8b99_22 (e : Evidence) :
    review check_a1cf67ed8b99_22 e = outcome check_a1cf67ed8b99_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1cf67ed8b99_22.context = .yes ∧ e.party check_a1cf67ed8b99_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1cf67ed8b99_22.action = .yes ∧ qualification check_a1cf67ed8b99_22 e = .yes :=
  review_iff check_a1cf67ed8b99_22 e
example : tests check_a1cf67ed8b99_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十九条（节选）　编制风景名胜区规划，应当广泛征求有关部门、公众和专家的意见，
首项明确行为的履行义务
-/
def check_582f013a7e63_19 : Rule :=
  ⟨"编制风景名胜区规划，", "本分句依上下文确定的适用主体", "", "广泛征求有关部门、公众和专家的意见", .duty⟩
theorem rule_582f013a7e63_19 (e : Evidence) :
    review check_582f013a7e63_19 e = outcome check_582f013a7e63_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_582f013a7e63_19.context = .yes ∧ e.party check_582f013a7e63_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_582f013a7e63_19.action = .yes ∧ qualification check_582f013a7e63_19 e = .yes :=
  review_iff check_582f013a7e63_19 e
example : tests check_582f013a7e63_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
