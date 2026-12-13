import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十五条（节选）　任何单位或者个人提供中医养生保健服务，应当依法向市场监督管理或者民政部门申请登记。
适用语境与履行义务
-/
def check_d630eb2dfddc_25 : Rule :=
  ⟨"任何单位或者个人提供中医养生保健服务", "任何单位或者个人提供中医养生保健服务", "", "依法向市场监督管理或者民政部门申请登记", .duty⟩
theorem rule_d630eb2dfddc_25 (e : Evidence) :
    review check_d630eb2dfddc_25 e = outcome check_d630eb2dfddc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_25.context = .yes ∧ e.party check_d630eb2dfddc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_25.action = .yes ∧ qualification check_d630eb2dfddc_25 e = .yes :=
  review_iff check_d630eb2dfddc_25 e
example : tests check_d630eb2dfddc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十八条（节选）　市、区县（自治县）人民政府及其有关部门应当依法履行学校周边治理和学校安全监督管理职责，保护学生、教师、学校的合法权益，为学校提供安全保障。
适用语境与履行义务
-/
def check_309203bf7c3a_28 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", "市、区县（自治县）人民政府及其有关部门", "", "依法履行学校周边治理和学校安全监督管理职责，保护学生、教师、学校的合法权益，为学校提供安全保障", .duty⟩
theorem rule_309203bf7c3a_28 (e : Evidence) :
    review check_309203bf7c3a_28 e = outcome check_309203bf7c3a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_309203bf7c3a_28.context = .yes ∧ e.party check_309203bf7c3a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309203bf7c3a_28.action = .yes ∧ qualification check_309203bf7c3a_28 e = .yes :=
  review_iff check_309203bf7c3a_28 e
example : tests check_309203bf7c3a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第九条（节选）　代表建议、批评和意见应当注重反映实际情况和问题，做到条理清晰，内容明确具体，一事一议。
适用语境与履行义务
-/
def check_4dde4c1cf394_9 : Rule :=
  ⟨"代表建议、批评和意见", "代表建议、批评和意见", "", "注重反映实际情况和问题，做到条理清晰，内容明确具体，一事一议", .duty⟩
theorem rule_4dde4c1cf394_9 (e : Evidence) :
    review check_4dde4c1cf394_9 e = outcome check_4dde4c1cf394_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dde4c1cf394_9.context = .yes ∧ e.party check_4dde4c1cf394_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dde4c1cf394_9.action = .yes ∧ qualification check_4dde4c1cf394_9 e = .yes :=
  review_iff check_4dde4c1cf394_9 e
example : tests check_4dde4c1cf394_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十九条（节选）　对列入常委会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议决定，可以暂不交付表决，交市人大有关专门委员会或者常委会工作机构进一步审查或审议，提出报告。
适用语境与选择办理
-/
def check_e4757f3902c2_29 : Rule :=
  ⟨"对列入常委会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议决定", "对列入常委会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议决定", "", "暂不交付表决，交市人大有关专门委员会或者常委会工作机构进一步审查或审议，提出报告", .choice⟩
theorem rule_e4757f3902c2_29 (e : Evidence) :
    review check_e4757f3902c2_29 e = outcome check_e4757f3902c2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4757f3902c2_29.context = .yes ∧ e.party check_e4757f3902c2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4757f3902c2_29.action = .yes ∧ qualification check_e4757f3902c2_29 e = .yes :=
  review_iff check_e4757f3902c2_29 e
example : tests check_e4757f3902c2_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十七条（节选）　人民调解员调解纠纷受法律保护，任何单位和个人不得非法干涉、打击报复。
适用语境与禁止行为
-/
def check_d7c2c61d3d90_17 : Rule :=
  ⟨"人民调解员调解纠纷受法律保护", "任何单位和个人", "", "非法干涉、打击报复", .ban⟩
theorem rule_d7c2c61d3d90_17 (e : Evidence) :
    review check_d7c2c61d3d90_17 e = outcome check_d7c2c61d3d90_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7c2c61d3d90_17.context = .yes ∧ e.party check_d7c2c61d3d90_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7c2c61d3d90_17.action = .yes ∧ qualification check_d7c2c61d3d90_17 e = .yes :=
  review_iff check_d7c2c61d3d90_17 e
example : tests check_d7c2c61d3d90_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十五条（节选）　人民法院、人民检察院应当依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益。
适用语境与履行义务
-/
def check_f5a18c8da102_65 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益", .duty⟩
theorem rule_f5a18c8da102_65 (e : Evidence) :
    review check_f5a18c8da102_65 e = outcome check_f5a18c8da102_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5a18c8da102_65.context = .yes ∧ e.party check_f5a18c8da102_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5a18c8da102_65.action = .yes ∧ qualification check_f5a18c8da102_65 e = .yes :=
  review_iff check_f5a18c8da102_65 e
example : tests check_f5a18c8da102_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十条（节选）　修改本市控制性详细规划涉及电网专项规划变更的，应当征求电力行政主管部门和电力企业意见。
适用语境与履行义务
-/
def check_9b38fdc929af_10 : Rule :=
  ⟨"修改本市控制性详细规划涉及电网专项规划变更的", "修改本市控制性详细规划涉及电网专项规划变更的", "", "征求电力行政主管部门和电力企业意见", .duty⟩
theorem rule_9b38fdc929af_10 (e : Evidence) :
    review check_9b38fdc929af_10 e = outcome check_9b38fdc929af_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b38fdc929af_10.context = .yes ∧ e.party check_9b38fdc929af_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b38fdc929af_10.action = .yes ∧ qualification check_9b38fdc929af_10 e = .yes :=
  review_iff check_9b38fdc929af_10 e
example : tests check_9b38fdc929af_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十三条（节选）　国家机关及其工作人员、信访人应当共同维护信访秩序。
限定方式与履行义务
-/
def check_1c2cf33144fc_53 : Rule :=
  ⟨"国家机关及其工作人员、信访人", "国家机关及其工作人员、信访人", "共同", "维护信访秩序", .duty⟩
theorem rule_1c2cf33144fc_53 (e : Evidence) :
    review check_1c2cf33144fc_53 e = outcome check_1c2cf33144fc_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c2cf33144fc_53.context = .yes ∧ e.party check_1c2cf33144fc_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c2cf33144fc_53.action = .yes ∧ qualification check_1c2cf33144fc_53 e = .yes :=
  review_iff check_1c2cf33144fc_53 e
example : tests check_1c2cf33144fc_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第十二条（节选）　根据工作需要，对艰苦边远地区、特殊岗位和急需紧缺人才可以进行特殊招聘。
适用语境与选择办理
-/
def check_bbf1aaed97cc_12 : Rule :=
  ⟨"根据工作需要", "对艰苦边远地区、特殊岗位和急需紧缺人才", "", "进行特殊招聘", .choice⟩
theorem rule_bbf1aaed97cc_12 (e : Evidence) :
    review check_bbf1aaed97cc_12 e = outcome check_bbf1aaed97cc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf1aaed97cc_12.context = .yes ∧ e.party check_bbf1aaed97cc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf1aaed97cc_12.action = .yes ∧ qualification check_bbf1aaed97cc_12 e = .yes :=
  review_iff check_bbf1aaed97cc_12 e
example : tests check_bbf1aaed97cc_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二十四条（节选）　涉路施工活动应当尽量缩短施工周期，减少对道路安全和畅通的影响。
适用语境与履行义务
-/
def check_bd6e978d743a_24 : Rule :=
  ⟨"涉路施工活动", "涉路施工活动", "", "尽量缩短施工周期，减少对道路安全和畅通的影响", .duty⟩
theorem rule_bd6e978d743a_24 (e : Evidence) :
    review check_bd6e978d743a_24 e = outcome check_bd6e978d743a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6e978d743a_24.context = .yes ∧ e.party check_bd6e978d743a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6e978d743a_24.action = .yes ∧ qualification check_bd6e978d743a_24 e = .yes :=
  review_iff check_bd6e978d743a_24 e
example : tests check_bd6e978d743a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十六条（节选）　涉及村道的超限运输，应当征求村（居）民委员会的意见，并经乡镇人民政府、街道办事处同意。
适用语境与履行义务
-/
def check_bd6e978d743a_36 : Rule :=
  ⟨"涉及村道的超限运输", "涉及村道的超限运输", "", "征求村（居）民委员会的意见，并经乡镇人民政府、街道办事处同意", .duty⟩
theorem rule_bd6e978d743a_36 (e : Evidence) :
    review check_bd6e978d743a_36 e = outcome check_bd6e978d743a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6e978d743a_36.context = .yes ∧ e.party check_bd6e978d743a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6e978d743a_36.action = .yes ∧ qualification check_bd6e978d743a_36 e = .yes :=
  review_iff check_bd6e978d743a_36 e
example : tests check_bd6e978d743a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第十二条（节选）　饲养大型犬应当符合相关规定。
适用语境与履行义务
-/
def check_94ba3c592b64_12 : Rule :=
  ⟨"饲养大型犬", "饲养大型犬", "", "符合相关规定", .duty⟩
theorem rule_94ba3c592b64_12 (e : Evidence) :
    review check_94ba3c592b64_12 e = outcome check_94ba3c592b64_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_12.context = .yes ∧ e.party check_94ba3c592b64_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_12.action = .yes ∧ qualification check_94ba3c592b64_12 e = .yes :=
  review_iff check_94ba3c592b64_12 e
example : tests check_94ba3c592b64_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第十一条（节选）　国家安全机关应当依法给予指导。
限定方式与履行义务
-/
def check_60242b3cbdaf_11 : Rule :=
  ⟨"国家安全机关", "国家安全机关", "依法", "给予指导", .duty⟩
theorem rule_60242b3cbdaf_11 (e : Evidence) :
    review check_60242b3cbdaf_11 e = outcome check_60242b3cbdaf_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_60242b3cbdaf_11.context = .yes ∧ e.party check_60242b3cbdaf_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60242b3cbdaf_11.action = .yes ∧ qualification check_60242b3cbdaf_11 e = .yes :=
  review_iff check_60242b3cbdaf_11 e
example : tests check_60242b3cbdaf_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第三条（节选）　司法鉴定机构、司法鉴定人依法开展司法鉴定活动受法律保护，任何组织或者个人不得干涉。
适用语境与禁止行为
-/
def check_7ec003e486ca_3 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人依法开展司法鉴定活动受法律保护", "任何组织或者个人", "", "干涉", .ban⟩
theorem rule_7ec003e486ca_3 (e : Evidence) :
    review check_7ec003e486ca_3 e = outcome check_7ec003e486ca_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec003e486ca_3.context = .yes ∧ e.party check_7ec003e486ca_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec003e486ca_3.action = .yes ∧ qualification check_7ec003e486ca_3 e = .yes :=
  review_iff check_7ec003e486ca_3 e
example : tests check_7ec003e486ca_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第三十二条（节选）　接到征召通知的预备役人员应当按照通知要求，到指定地点报到。
适用语境与履行义务
-/
def check_b2f111a027c4_32 : Rule :=
  ⟨"接到征召通知的预备役人员", "接到征召通知的预备役人员", "", "按照通知要求，到指定地点报到", .duty⟩
theorem rule_b2f111a027c4_32 (e : Evidence) :
    review check_b2f111a027c4_32 e = outcome check_b2f111a027c4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2f111a027c4_32.context = .yes ∧ e.party check_b2f111a027c4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2f111a027c4_32.action = .yes ∧ qualification check_b2f111a027c4_32 e = .yes :=
  review_iff check_b2f111a027c4_32 e
example : tests check_b2f111a027c4_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第三条（节选）　土地管理应当贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，严格执行土地用途管制制度，坚持土地节约集约利用，维护土地所有权人和使用权人合法权益，加强生态保护和修复，推动绿色发展。
适用语境与履行义务
-/
def check_22e4e7aa1373_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，严格执行土地用途管制制度，坚持土地节约集约利用，维护土地所有权人和使用权人合法权益，加强生态保护和修复，推动绿色发展", .duty⟩
theorem rule_22e4e7aa1373_3 (e : Evidence) :
    review check_22e4e7aa1373_3 e = outcome check_22e4e7aa1373_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e4e7aa1373_3.context = .yes ∧ e.party check_22e4e7aa1373_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e4e7aa1373_3.action = .yes ∧ qualification check_22e4e7aa1373_3 e = .yes :=
  review_iff check_22e4e7aa1373_3 e
example : tests check_22e4e7aa1373_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十六条（节选）　修改地质灾害防治规划，应当报原批准机关批准。
适用语境与履行义务
-/
def check_f7dc296989df_16 : Rule :=
  ⟨"修改地质灾害防治规划", "修改地质灾害防治规划", "", "报原批准机关批准", .duty⟩
theorem rule_f7dc296989df_16 (e : Evidence) :
    review check_f7dc296989df_16 e = outcome check_f7dc296989df_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7dc296989df_16.context = .yes ∧ e.party check_f7dc296989df_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7dc296989df_16.action = .yes ∧ qualification check_f7dc296989df_16 e = .yes :=
  review_iff check_f7dc296989df_16 e
example : tests check_f7dc296989df_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十二条（节选）　地质灾害监测设施、标志受国家保护，任何单位和个人不得侵占、损毁、损坏和擅自移动。
适用语境与禁止行为
-/
def check_f7dc296989df_22 : Rule :=
  ⟨"地质灾害监测设施、标志受国家保护", "任何单位和个人", "", "侵占、损毁、损坏和擅自移动", .ban⟩
theorem rule_f7dc296989df_22 (e : Evidence) :
    review check_f7dc296989df_22 e = outcome check_f7dc296989df_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7dc296989df_22.context = .yes ∧ e.party check_f7dc296989df_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7dc296989df_22.action = .yes ∧ qualification check_f7dc296989df_22 e = .yes :=
  review_iff check_f7dc296989df_22 e
example : tests check_f7dc296989df_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十条（节选）　对经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程，应当配套建设地质灾害治理工程。
适用语境与履行义务
-/
def check_f7dc296989df_30 : Rule :=
  ⟨"对经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程", "对经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程", "", "配套建设地质灾害治理工程", .duty⟩
theorem rule_f7dc296989df_30 (e : Evidence) :
    review check_f7dc296989df_30 e = outcome check_f7dc296989df_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7dc296989df_30.context = .yes ∧ e.party check_f7dc296989df_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7dc296989df_30.action = .yes ∧ qualification check_f7dc296989df_30 e = .yes :=
  review_iff check_f7dc296989df_30 e
example : tests check_f7dc296989df_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十条（节选）　市、区县（自治县）人民政府应当妥善安置受灾群众，做好社会稳定工作，并根据地质灾害灾情和防治工作的需要，统筹规划、安排受灾地区的灾后重建工作。
适用语境与履行义务
-/
def check_f7dc296989df_40 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "妥善安置受灾群众，做好社会稳定工作，并根据地质灾害灾情和防治工作的需要，统筹规划、安排受灾地区的灾后重建工作", .duty⟩
theorem rule_f7dc296989df_40 (e : Evidence) :
    review check_f7dc296989df_40 e = outcome check_f7dc296989df_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7dc296989df_40.context = .yes ∧ e.party check_f7dc296989df_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7dc296989df_40.action = .yes ∧ qualification check_f7dc296989df_40 e = .yes :=
  review_iff check_f7dc296989df_40 e
example : tests check_f7dc296989df_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第十二条（节选）　划定的城市绿线应当严格执行，及时向社会公布，接受社会监督。
适用语境与履行义务
-/
def check_11d468cecb90_12 : Rule :=
  ⟨"划定的城市绿线", "划定的城市绿线", "", "严格执行，及时向社会公布，接受社会监督", .duty⟩
theorem rule_11d468cecb90_12 (e : Evidence) :
    review check_11d468cecb90_12 e = outcome check_11d468cecb90_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_11d468cecb90_12.context = .yes ∧ e.party check_11d468cecb90_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11d468cecb90_12.action = .yes ∧ qualification check_11d468cecb90_12 e = .yes :=
  review_iff check_11d468cecb90_12 e
example : tests check_11d468cecb90_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十三条（节选）　园林绿化项目采用乡土植物的比例应当不低于该项目绿地植物总量的百分之七十。
适用语境与履行义务
-/
def check_11d468cecb90_23 : Rule :=
  ⟨"园林绿化项目采用乡土植物的比例", "园林绿化项目采用乡土植物的比例", "", "不低于该项目绿地植物总量的百分之七十", .duty⟩
theorem rule_11d468cecb90_23 (e : Evidence) :
    review check_11d468cecb90_23 e = outcome check_11d468cecb90_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_11d468cecb90_23.context = .yes ∧ e.party check_11d468cecb90_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11d468cecb90_23.action = .yes ∧ qualification check_11d468cecb90_23 e = .yes :=
  review_iff check_11d468cecb90_23 e
example : tests check_11d468cecb90_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十一条（节选）　预售人不得将已经预售的商品房设定抵押。
适用语境与禁止行为
-/
def check_5ac1555f3637_31 : Rule :=
  ⟨"预售人", "预售人", "", "将已经预售的商品房设定抵押", .ban⟩
theorem rule_5ac1555f3637_31 (e : Evidence) :
    review check_5ac1555f3637_31 e = outcome check_5ac1555f3637_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ac1555f3637_31.context = .yes ∧ e.party check_5ac1555f3637_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ac1555f3637_31.action = .yes ∧ qualification check_5ac1555f3637_31 e = .yes :=
  review_iff check_5ac1555f3637_31 e
example : tests check_5ac1555f3637_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十条（节选）　房地产相关行政管理部门，应当对房地产转让、中介、租赁行为进行监管，及时查处违法行为。
适用语境与履行义务
-/
def check_5ac1555f3637_50 : Rule :=
  ⟨"房地产相关行政管理部门", "房地产相关行政管理部门", "", "对房地产转让、中介、租赁行为进行监管，及时查处违法行为", .duty⟩
theorem rule_5ac1555f3637_50 (e : Evidence) :
    review check_5ac1555f3637_50 e = outcome check_5ac1555f3637_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ac1555f3637_50.context = .yes ∧ e.party check_5ac1555f3637_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ac1555f3637_50.action = .yes ∧ qualification check_5ac1555f3637_50 e = .yes :=
  review_iff check_5ac1555f3637_50 e
example : tests check_5ac1555f3637_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十四条（节选）　有关企业事业单位和其他生产经营者应当按照规定落实应对措施。
适用语境与履行义务
-/
def check_01c5111672d9_24 : Rule :=
  ⟨"有关企业事业单位和其他生产经营者", "有关企业事业单位和其他生产经营者", "", "按照规定落实应对措施", .duty⟩
theorem rule_01c5111672d9_24 (e : Evidence) :
    review check_01c5111672d9_24 e = outcome check_01c5111672d9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c5111672d9_24.context = .yes ∧ e.party check_01c5111672d9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c5111672d9_24.action = .yes ∧ qualification check_01c5111672d9_24 e = .yes :=
  review_iff check_01c5111672d9_24 e
example : tests check_01c5111672d9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十八条（节选）　区县（自治县）相关部门应当根据本级人民政府确定的职责对扬尘污染防治实施监督管理，督促施工单位、项目业主落实扬尘污染控制措施。
适用语境与履行义务
-/
def check_01c5111672d9_48 : Rule :=
  ⟨"区县（自治县）相关部门", "区县（自治县）相关部门", "", "根据本级人民政府确定的职责对扬尘污染防治实施监督管理，督促施工单位、项目业主落实扬尘污染控制措施", .duty⟩
theorem rule_01c5111672d9_48 (e : Evidence) :
    review check_01c5111672d9_48 e = outcome check_01c5111672d9_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c5111672d9_48.context = .yes ∧ e.party check_01c5111672d9_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c5111672d9_48.action = .yes ∧ qualification check_01c5111672d9_48 e = .yes :=
  review_iff check_01c5111672d9_48 e
example : tests check_01c5111672d9_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二十三条（节选）　天然气经营许可证有效期应当与特许经营协议期限一致。
适用语境与履行义务
-/
def check_bb459f0b56b4_23 : Rule :=
  ⟨"天然气经营许可证有效期", "天然气经营许可证有效期", "", "与特许经营协议期限一致", .duty⟩
theorem rule_bb459f0b56b4_23 (e : Evidence) :
    review check_bb459f0b56b4_23 e = outcome check_bb459f0b56b4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb459f0b56b4_23.context = .yes ∧ e.party check_bb459f0b56b4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb459f0b56b4_23.action = .yes ∧ qualification check_bb459f0b56b4_23 e = .yes :=
  review_iff check_bb459f0b56b4_23 e
example : tests check_bb459f0b56b4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三条（节选）　本市各级人民代表大会代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_a75e051f3c19_3 : Rule :=
  ⟨"本市各级人民代表大会代表", "本市各级人民代表大会代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_a75e051f3c19_3 (e : Evidence) :
    review check_a75e051f3c19_3 e = outcome check_a75e051f3c19_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a75e051f3c19_3.context = .yes ∧ e.party check_a75e051f3c19_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a75e051f3c19_3.action = .yes ∧ qualification check_a75e051f3c19_3 e = .yes :=
  review_iff check_a75e051f3c19_3 e
example : tests check_a75e051f3c19_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十七条（节选）　因适度规模经营，需要成片流转土地经营权的，在保障承包方合法权益并征得其同意的前提下，发包方可以依法为承包方调整承包地或者为其互换承包地提供便利。
适用语境与选择办理
-/
def check_209bd84f4ce5_27 : Rule :=
  ⟨"因适度规模经营，需要成片流转土地经营权的，在保障承包方合法权益并征得其同意的前提下", "发包方", "", "依法为承包方调整承包地或者为其互换承包地提供便利", .choice⟩
theorem rule_209bd84f4ce5_27 (e : Evidence) :
    review check_209bd84f4ce5_27 e = outcome check_209bd84f4ce5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_209bd84f4ce5_27.context = .yes ∧ e.party check_209bd84f4ce5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_209bd84f4ce5_27.action = .yes ∧ qualification check_209bd84f4ce5_27 e = .yes :=
  review_iff check_209bd84f4ce5_27 e
example : tests check_209bd84f4ce5_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十一条（节选）　有关职权机关对赔偿义务机关及其工作人员职权行为作出的调查认定意见，赔偿委员会可以作为证据审查使用。
适用语境与选择办理
-/
def check_c9128369c006_41 : Rule :=
  ⟨"有关职权机关对赔偿义务机关及其工作人员职权行为作出的调查认定意见", "赔偿委员会", "", "作为证据审查使用", .choice⟩
theorem rule_c9128369c006_41 (e : Evidence) :
    review check_c9128369c006_41 e = outcome check_c9128369c006_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9128369c006_41.context = .yes ∧ e.party check_c9128369c006_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9128369c006_41.action = .yes ∧ qualification check_c9128369c006_41 e = .yes :=
  review_iff check_c9128369c006_41 e
example : tests check_c9128369c006_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十七条（节选）　有关主管部门或司法机关对涉侨案件应当及时、优先受理。
适用语境与履行义务
-/
def check_9c2f813d52fd_27 : Rule :=
  ⟨"有关主管部门或司法机关对涉侨案件", "有关主管部门或司法机关对涉侨案件", "", "及时、优先受理", .duty⟩
theorem rule_9c2f813d52fd_27 (e : Evidence) :
    review check_9c2f813d52fd_27 e = outcome check_9c2f813d52fd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2f813d52fd_27.context = .yes ∧ e.party check_9c2f813d52fd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2f813d52fd_27.action = .yes ∧ qualification check_9c2f813d52fd_27 e = .yes :=
  review_iff check_9c2f813d52fd_27 e
example : tests check_9c2f813d52fd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第十七条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_ec5f7c1f0bbc_17 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_ec5f7c1f0bbc_17 (e : Evidence) :
    review check_ec5f7c1f0bbc_17 e = outcome check_ec5f7c1f0bbc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec5f7c1f0bbc_17.context = .yes ∧ e.party check_ec5f7c1f0bbc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec5f7c1f0bbc_17.action = .yes ∧ qualification check_ec5f7c1f0bbc_17 e = .yes :=
  review_iff check_ec5f7c1f0bbc_17 e
example : tests check_ec5f7c1f0bbc_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十条（节选）　村民委员会主任的补贴标准应当不低于本村村民上一年度的人均纯收入水平。
适用语境与履行义务
-/
def check_ec5f7c1f0bbc_20 : Rule :=
  ⟨"村民委员会主任的补贴标准", "村民委员会主任的补贴标准", "", "不低于本村村民上一年度的人均纯收入水平", .duty⟩
theorem rule_ec5f7c1f0bbc_20 (e : Evidence) :
    review check_ec5f7c1f0bbc_20 e = outcome check_ec5f7c1f0bbc_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec5f7c1f0bbc_20.context = .yes ∧ e.party check_ec5f7c1f0bbc_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec5f7c1f0bbc_20.action = .yes ∧ qualification check_ec5f7c1f0bbc_20 e = .yes :=
  review_iff check_ec5f7c1f0bbc_20 e
example : tests check_ec5f7c1f0bbc_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十八条（节选）　在坡耕地集中的区域，应当按照有关水土保持规划，采取坡耕地改梯田为主的水土流失治理措施。
适用语境与履行义务
-/
def check_8216a44c56b8_28 : Rule :=
  ⟨"在坡耕地集中的区域", "在坡耕地集中的区域", "", "按照有关水土保持规划，采取坡耕地改梯田为主的水土流失治理措施", .duty⟩
theorem rule_8216a44c56b8_28 (e : Evidence) :
    review check_8216a44c56b8_28 e = outcome check_8216a44c56b8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8216a44c56b8_28.context = .yes ∧ e.party check_8216a44c56b8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8216a44c56b8_28.action = .yes ∧ qualification check_8216a44c56b8_28 e = .yes :=
  review_iff check_8216a44c56b8_28 e
example : tests check_8216a44c56b8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第四条（节选）　市和区县（自治县）人民政府渔业行政主管部门可以在重要渔业水域、渔港设立渔政渔港监督管理机构，负责该渔业水域、渔港的监督管理工作。
适用语境与选择办理
-/
def check_d8770e9b5b00_4 : Rule :=
  ⟨"市和区县（自治县）人民政府渔业行政主管部门", "市和区县（自治县）人民政府渔业行政主管部门", "", "在重要渔业水域、渔港设立渔政渔港监督管理机构，负责该渔业水域、渔港的监督管理工作", .choice⟩
theorem rule_d8770e9b5b00_4 (e : Evidence) :
    review check_d8770e9b5b00_4 e = outcome check_d8770e9b5b00_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8770e9b5b00_4.context = .yes ∧ e.party check_d8770e9b5b00_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8770e9b5b00_4.action = .yes ∧ qualification check_d8770e9b5b00_4 e = .yes :=
  review_iff check_d8770e9b5b00_4 e
example : tests check_d8770e9b5b00_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十条（节选）　区县（自治县）和乡（镇）人民政府、街道办事处应当加强移民计划生育管理，严格控制库区人口增长。
适用语境与履行义务
-/
def check_540e00300e52_40 : Rule :=
  ⟨"区县（自治县）和乡（镇）人民政府、街道办事处", "区县（自治县）和乡（镇）人民政府、街道办事处", "", "加强移民计划生育管理，严格控制库区人口增长", .duty⟩
theorem rule_540e00300e52_40 (e : Evidence) :
    review check_540e00300e52_40 e = outcome check_540e00300e52_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_540e00300e52_40.context = .yes ∧ e.party check_540e00300e52_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_540e00300e52_40.action = .yes ∧ qualification check_540e00300e52_40 e = .yes :=
  review_iff check_540e00300e52_40 e
example : tests check_540e00300e52_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十条（节选）　机动车通过城市桥涵设施必须遵守限重、限高、限宽和限速规定。
适用语境与履行义务
-/
def check_c13323a40263_40 : Rule :=
  ⟨"机动车通过城市桥涵设施", "机动车通过城市桥涵设施", "", "遵守限重、限高、限宽和限速规定", .duty⟩
theorem rule_c13323a40263_40 (e : Evidence) :
    review check_c13323a40263_40 e = outcome check_c13323a40263_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_c13323a40263_40.context = .yes ∧ e.party check_c13323a40263_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c13323a40263_40.action = .yes ∧ qualification check_c13323a40263_40 e = .yes :=
  review_iff check_c13323a40263_40 e
example : tests check_c13323a40263_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第五十二条（节选）　有关部门和单位受到挂牌督办的，其主要负责人、分管负责人和直接责任人在整改期限内不得评优评先。
适用语境与禁止行为
-/
def check_0efdf1de99bd_52 : Rule :=
  ⟨"有关部门和单位受到挂牌督办的", "其主要负责人、分管负责人和直接责任人在整改期限内", "", "评优评先", .ban⟩
theorem rule_0efdf1de99bd_52 (e : Evidence) :
    review check_0efdf1de99bd_52 e = outcome check_0efdf1de99bd_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efdf1de99bd_52.context = .yes ∧ e.party check_0efdf1de99bd_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efdf1de99bd_52.action = .yes ∧ qualification check_0efdf1de99bd_52 e = .yes :=
  review_iff check_0efdf1de99bd_52 e
example : tests check_0efdf1de99bd_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四条（节选）　任何国家机关及其工作人员都不得违反规定利用职权参与建筑活动，谋取私利。
适用语境与禁止行为
-/
def check_9502480e74c6_4 : Rule :=
  ⟨"任何国家机关及其工作人员都", "任何国家机关及其工作人员都", "", "违反规定利用职权参与建筑活动，谋取私利", .ban⟩
theorem rule_9502480e74c6_4 (e : Evidence) :
    review check_9502480e74c6_4 e = outcome check_9502480e74c6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9502480e74c6_4.context = .yes ∧ e.party check_9502480e74c6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9502480e74c6_4.action = .yes ∧ qualification check_9502480e74c6_4 e = .yes :=
  review_iff check_9502480e74c6_4 e
example : tests check_9502480e74c6_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十四条（节选）　建筑工程安全生产管理应当坚持“安全第一，预防为主”的方针，建立安全生产责任制，并贯穿于建设工程的设计、施工、竣工验收的全过程。
适用语境与履行义务
-/
def check_9502480e74c6_44 : Rule :=
  ⟨"建筑工程安全生产管理", "建筑工程安全生产管理", "", "坚持“安全第一，预防为主”的方针，建立安全生产责任制，并贯穿于建设工程的设计、施工、竣工验收的全过程", .duty⟩
theorem rule_9502480e74c6_44 (e : Evidence) :
    review check_9502480e74c6_44 e = outcome check_9502480e74c6_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9502480e74c6_44.context = .yes ∧ e.party check_9502480e74c6_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9502480e74c6_44.action = .yes ∧ qualification check_9502480e74c6_44 e = .yes :=
  review_iff check_9502480e74c6_44 e
example : tests check_9502480e74c6_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十五条（节选）　对被解救的妇女、儿童，不得歧视。
适用语境与禁止行为
-/
def check_bf225a005086_15 : Rule :=
  ⟨"对被解救的妇女、儿童", "对被解救的妇女、儿童", "", "歧视", .ban⟩
theorem rule_bf225a005086_15 (e : Evidence) :
    review check_bf225a005086_15 e = outcome check_bf225a005086_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf225a005086_15.context = .yes ∧ e.party check_bf225a005086_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf225a005086_15.action = .yes ∧ qualification check_bf225a005086_15 e = .yes :=
  review_iff check_bf225a005086_15 e
example : tests check_bf225a005086_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十二条（节选）　鼓励国有资金占控股或者主导地位的依法必须进行招标的项目，实行无标底招标并设置最高限价，采取资格后审方式对投标人进行资格审查。
适用语境与履行义务
-/
def check_52e643524797_22 : Rule :=
  ⟨"鼓励国有资金占控股或者主导地位的依法", "鼓励国有资金占控股或者主导地位的依法", "", "进行招标的项目，实行无标底招标并设置最高限价，采取资格后审方式对投标人进行资格审查", .duty⟩
theorem rule_52e643524797_22 (e : Evidence) :
    review check_52e643524797_22 e = outcome check_52e643524797_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e643524797_22.context = .yes ∧ e.party check_52e643524797_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e643524797_22.action = .yes ∧ qualification check_52e643524797_22 e = .yes :=
  review_iff check_52e643524797_22 e
example : tests check_52e643524797_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十一条（节选）　技术特别复杂、专业要求高或者国家有特殊要求的招标项目，采取随机抽取方式确定的评标委员会的专家成员难以胜任的，可以由招标人直接确定。
适用语境与选择办理
-/
def check_52e643524797_41 : Rule :=
  ⟨"技术特别复杂、专业要求高或者国家有特殊要求的招标项目，采取随机抽取方式确定的评标委员会的专家成员难以胜任的", "技术特别复杂、专业要求高或者国家有特殊要求的招标项目，采取随机抽取方式确定的评标委员会的专家成员难以胜任的", "", "由招标人直接确定", .choice⟩
theorem rule_52e643524797_41 (e : Evidence) :
    review check_52e643524797_41 e = outcome check_52e643524797_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e643524797_41.context = .yes ∧ e.party check_52e643524797_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e643524797_41.action = .yes ∧ qualification check_52e643524797_41 e = .yes :=
  review_iff check_52e643524797_41 e
example : tests check_52e643524797_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十七条（节选）　对不文明行为引起的民事纠纷，可以由乡镇人民政府、街道办事处、村（居）民委员会协调解决或者人民调解委员会依法调解。
适用语境与选择办理
-/
def check_5d1e7e210deb_37 : Rule :=
  ⟨"对不文明行为引起的民事纠纷", "对不文明行为引起的民事纠纷", "", "由乡镇人民政府、街道办事处、村（居）民委员会协调解决或者人民调解委员会依法调解", .choice⟩
theorem rule_5d1e7e210deb_37 (e : Evidence) :
    review check_5d1e7e210deb_37 e = outcome check_5d1e7e210deb_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d1e7e210deb_37.context = .yes ∧ e.party check_5d1e7e210deb_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d1e7e210deb_37.action = .yes ∧ qualification check_5d1e7e210deb_37 e = .yes :=
  review_iff check_5d1e7e210deb_37 e
example : tests check_5d1e7e210deb_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十一条（节选）　智能网联汽车生产企业应当依法履行产品质量安全主体责任，建立全生命周期质量安全追溯机制，确保产品符合相关强制性标准和准入管理要求。
适用语境与履行义务
-/
def check_9b47cd5a9146_31 : Rule :=
  ⟨"智能网联汽车生产企业", "智能网联汽车生产企业", "", "依法履行产品质量安全主体责任，建立全生命周期质量安全追溯机制，确保产品符合相关强制性标准和准入管理要求", .duty⟩
theorem rule_9b47cd5a9146_31 (e : Evidence) :
    review check_9b47cd5a9146_31 e = outcome check_9b47cd5a9146_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b47cd5a9146_31.context = .yes ∧ e.party check_9b47cd5a9146_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b47cd5a9146_31.action = .yes ∧ qualification check_9b47cd5a9146_31 e = .yes :=
  review_iff check_9b47cd5a9146_31 e
example : tests check_9b47cd5a9146_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十一条（节选）　解除羁押、服刑期满、解除强制性教育措施的未成年人，在复学、升学、就业等方面与其他未成年人享有同等的权利，任何组织和个人不得歧视或者阻挠。
适用语境与禁止行为
-/
def check_3319b6f498f7_41 : Rule :=
  ⟨"解除羁押、服刑期满、解除强制性教育措施的未成年人，在复学、升学、就业等方面与其他未成年人享有同等的权利", "任何组织和个人", "", "歧视或者阻挠", .ban⟩
theorem rule_3319b6f498f7_41 (e : Evidence) :
    review check_3319b6f498f7_41 e = outcome check_3319b6f498f7_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3319b6f498f7_41.context = .yes ∧ e.party check_3319b6f498f7_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3319b6f498f7_41.action = .yes ∧ qualification check_3319b6f498f7_41 e = .yes :=
  review_iff check_3319b6f498f7_41 e
example : tests check_3319b6f498f7_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十一条（节选）　因特殊需要征收、征用的，应征得有权批准、划定机关的同意。
适用语境与行使权利
-/
def check_2e959ad86fb5_21 : Rule :=
  ⟨"因特殊需要征收、征用的", "应征得", "", "批准、划定机关的同意", .right⟩
theorem rule_2e959ad86fb5_21 (e : Evidence) :
    review check_2e959ad86fb5_21 e = outcome check_2e959ad86fb5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e959ad86fb5_21.context = .yes ∧ e.party check_2e959ad86fb5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e959ad86fb5_21.action = .yes ∧ qualification check_2e959ad86fb5_21 e = .yes :=
  review_iff check_2e959ad86fb5_21 e
example : tests check_2e959ad86fb5_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十五条（节选）　经批准征收、征用林地的单位和个人，应当向林地所有权单位、森林经营权单位或个人依法支付林地补偿费、林木及附着物补偿费和安置补助费，并向县级以上林业行政主管部门缴纳森林植被恢复费。
适用语境与履行义务
-/
def check_2e959ad86fb5_25 : Rule :=
  ⟨"经批准征收、征用林地的单位和个人", "经批准征收、征用林地的单位和个人", "", "向林地所有权单位、森林经营权单位或个人依法支付林地补偿费、林木及附着物补偿费和安置补助费，并向县级以上林业行政主管部门缴纳森林植被恢复费", .duty⟩
theorem rule_2e959ad86fb5_25 (e : Evidence) :
    review check_2e959ad86fb5_25 e = outcome check_2e959ad86fb5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e959ad86fb5_25.context = .yes ∧ e.party check_2e959ad86fb5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e959ad86fb5_25.action = .yes ∧ qualification check_2e959ad86fb5_25 e = .yes :=
  review_iff check_2e959ad86fb5_25 e
example : tests check_2e959ad86fb5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十一条（节选）　客运船舶应当对住宿的旅客进行登记。
适用语境与履行义务
-/
def check_52985f94780a_21 : Rule :=
  ⟨"客运船舶", "客运船舶", "", "对住宿的旅客进行登记", .duty⟩
theorem rule_52985f94780a_21 (e : Evidence) :
    review check_52985f94780a_21 e = outcome check_52985f94780a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_21.context = .yes ∧ e.party check_52985f94780a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_21.action = .yes ∧ qualification check_52985f94780a_21 e = .yes :=
  review_iff check_52985f94780a_21 e
example : tests check_52985f94780a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十四条（节选）　从事水文监测的单位应当在每年三月底之前将上一年度的水文监测资料向市水文机构汇交。
适用语境与履行义务
-/
def check_0a720ed8e961_24 : Rule :=
  ⟨"从事水文监测的单位", "从事水文监测的单位", "", "在每年三月底之前将上一年度的水文监测资料向市水文机构汇交", .duty⟩
theorem rule_0a720ed8e961_24 (e : Evidence) :
    review check_0a720ed8e961_24 e = outcome check_0a720ed8e961_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a720ed8e961_24.context = .yes ∧ e.party check_0a720ed8e961_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a720ed8e961_24.action = .yes ∧ qualification check_0a720ed8e961_24 e = .yes :=
  review_iff check_0a720ed8e961_24 e
example : tests check_0a720ed8e961_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第八条（节选）　市、区县（自治县）人民政府应当加强与周边地区的协作配合，完善水生态环境监测设施设备，共享水生态环境保护相关信息，共同预防和治理水污染、保护水生态环境。
适用语境与履行义务
-/
def check_a2ce1adef102_8 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "加强与周边地区的协作配合，完善水生态环境监测设施设备，共享水生态环境保护相关信息，共同预防和治理水污染、保护水生态环境", .duty⟩
theorem rule_a2ce1adef102_8 (e : Evidence) :
    review check_a2ce1adef102_8 e = outcome check_a2ce1adef102_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_8.context = .yes ∧ e.party check_a2ce1adef102_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_8.action = .yes ∧ qualification check_a2ce1adef102_8 e = .yes :=
  review_iff check_a2ce1adef102_8 e
example : tests check_a2ce1adef102_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十条（节选）　市、区县（自治县）人民政府应当在港口、码头、装卸站和船舶修造厂统筹规划建设船舶污染物、废弃物的接收、转运和处理处置设施，组织相关部门建立船舶水污染物处置联合监管制度。
适用语境与履行义务
-/
def check_a2ce1adef102_40 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "在港口、码头、装卸站和船舶修造厂统筹规划建设船舶污染物、废弃物的接收、转运和处理处置设施，组织相关部门建立船舶水污染物处置联合监管制度", .duty⟩
theorem rule_a2ce1adef102_40 (e : Evidence) :
    review check_a2ce1adef102_40 e = outcome check_a2ce1adef102_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_40.context = .yes ∧ e.party check_a2ce1adef102_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_40.action = .yes ∧ qualification check_a2ce1adef102_40 e = .yes :=
  review_iff check_a2ce1adef102_40 e
example : tests check_a2ce1adef102_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十四条（节选）　载客十二人以下客运船舶运输经营者的自有船舶运力应当不少于三十六客位。
适用语境与履行义务
-/
def check_fe14586dbbc0_34 : Rule :=
  ⟨"载客十二人以下客运船舶运输经营者的自有船舶运力", "载客十二人以下客运船舶运输经营者的自有船舶运力", "", "不少于三十六客位", .duty⟩
theorem rule_fe14586dbbc0_34 (e : Evidence) :
    review check_fe14586dbbc0_34 e = outcome check_fe14586dbbc0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe14586dbbc0_34.context = .yes ∧ e.party check_fe14586dbbc0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe14586dbbc0_34.action = .yes ∧ qualification check_fe14586dbbc0_34 e = .yes :=
  review_iff check_fe14586dbbc0_34 e
example : tests check_fe14586dbbc0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十九条（节选）　市、区县（自治县）总河长可以签发总河长令，部署河长制重点工作，解决河流管理保护中的全域性、流域性的重大问题。
适用语境与选择办理
-/
def check_f39c581669da_19 : Rule :=
  ⟨"市、区县（自治县）总河长", "市、区县（自治县）总河长", "", "签发总河长令，部署河长制重点工作，解决河流管理保护中的全域性、流域性的重大问题", .choice⟩
theorem rule_f39c581669da_19 (e : Evidence) :
    review check_f39c581669da_19 e = outcome check_f39c581669da_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f39c581669da_19.context = .yes ∧ e.party check_f39c581669da_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f39c581669da_19.action = .yes ∧ qualification check_f39c581669da_19 e = .yes :=
  review_iff check_f39c581669da_19 e
example : tests check_f39c581669da_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十二条（节选）　进行航空摄影测绘的，应当告知市规划自然资源主管部门，并遵守国家和本市航空飞行管制有关规定，报国家有权部门批准。
适用语境与履行义务
-/
def check_df27ece25c7e_22 : Rule :=
  ⟨"进行航空摄影测绘的", "进行航空摄影测绘的", "", "告知市规划自然资源主管部门，并遵守国家和本市航空飞行管制有关规定，报国家有权部门批准", .duty⟩
theorem rule_df27ece25c7e_22 (e : Evidence) :
    review check_df27ece25c7e_22 e = outcome check_df27ece25c7e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_df27ece25c7e_22.context = .yes ∧ e.party check_df27ece25c7e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df27ece25c7e_22.action = .yes ∧ qualification check_df27ece25c7e_22 e = .yes :=
  review_iff check_df27ece25c7e_22 e
example : tests check_df27ece25c7e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第十二条（节选）　居民、村民和业主应当遵守公约。
适用语境与履行义务
-/
def check_2ec2ddb23cfc_12 : Rule :=
  ⟨"居民、村民和业主", "居民、村民和业主", "", "遵守公约", .duty⟩
theorem rule_2ec2ddb23cfc_12 (e : Evidence) :
    review check_2ec2ddb23cfc_12 e = outcome check_2ec2ddb23cfc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec2ddb23cfc_12.context = .yes ∧ e.party check_2ec2ddb23cfc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec2ddb23cfc_12.action = .yes ∧ qualification check_2ec2ddb23cfc_12 e = .yes :=
  review_iff check_2ec2ddb23cfc_12 e
example : tests check_2ec2ddb23cfc_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第九十五条（节选）　设立了综合执法机构的，可以由综合执法机构统一查处。
适用语境与选择办理
-/
def check_53b44a05d5c7_95 : Rule :=
  ⟨"设立了综合执法机构的", "设立了综合执法机构的", "", "由综合执法机构统一查处", .choice⟩
theorem rule_53b44a05d5c7_95 (e : Evidence) :
    review check_53b44a05d5c7_95 e = outcome check_53b44a05d5c7_95.mode true ↔ e.sameEvent = true ∧
    e.applies check_53b44a05d5c7_95.context = .yes ∧ e.party check_53b44a05d5c7_95.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53b44a05d5c7_95.action = .yes ∧ qualification check_53b44a05d5c7_95 e = .yes :=
  review_iff check_53b44a05d5c7_95 e
example : tests check_53b44a05d5c7_95 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百一十一条（节选）　其业主大会、业主委员会及物业使用与维护的相关事项可以参照本条例执行。
适用语境与选择办理
-/
def check_53b44a05d5c7_111 : Rule :=
  ⟨"其业主大会、业主委员会及物业使用与维护的相关事项", "其业主大会、业主委员会及物业使用与维护的相关事项", "", "参照本条例执行", .choice⟩
theorem rule_53b44a05d5c7_111 (e : Evidence) :
    review check_53b44a05d5c7_111 e = outcome check_53b44a05d5c7_111.mode true ↔ e.sameEvent = true ∧
    e.applies check_53b44a05d5c7_111.context = .yes ∧ e.party check_53b44a05d5c7_111.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53b44a05d5c7_111.action = .yes ∧ qualification check_53b44a05d5c7_111 e = .yes :=
  review_iff check_53b44a05d5c7_111 e
example : tests check_53b44a05d5c7_111 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十二条（节选）　报刊、广播、电视、网络等新闻媒体应当每年有计划地开展献血公益宣传，免费刊播献血公益广告，普及献血科学知识，宣传献血先进事迹、典型人物。
适用语境与履行义务
-/
def check_fb96d22bf72a_12 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", "报刊、广播、电视、网络等新闻媒体", "", "每年有计划地开展献血公益宣传，免费刊播献血公益广告，普及献血科学知识，宣传献血先进事迹、典型人物", .duty⟩
theorem rule_fb96d22bf72a_12 (e : Evidence) :
    review check_fb96d22bf72a_12 e = outcome check_fb96d22bf72a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb96d22bf72a_12.context = .yes ∧ e.party check_fb96d22bf72a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb96d22bf72a_12.action = .yes ∧ qualification check_fb96d22bf72a_12 e = .yes :=
  review_iff check_fb96d22bf72a_12 e
example : tests check_fb96d22bf72a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第三条（节选）　生态文明宣传教育应当坚持党的领导，全面贯彻习近平生态文明思想，遵循政府主导、统筹规划、分类实施、全民行动的原则。
适用语境与履行义务
-/
def check_37dd5b3ab33a_3 : Rule :=
  ⟨"生态文明宣传教育", "生态文明宣传教育", "", "坚持党的领导，全面贯彻习近平生态文明思想，遵循政府主导、统筹规划、分类实施、全民行动的原则", .duty⟩
theorem rule_37dd5b3ab33a_3 (e : Evidence) :
    review check_37dd5b3ab33a_3 e = outcome check_37dd5b3ab33a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_37dd5b3ab33a_3.context = .yes ∧ e.party check_37dd5b3ab33a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37dd5b3ab33a_3.action = .yes ∧ qualification check_37dd5b3ab33a_3 e = .yes :=
  review_iff check_37dd5b3ab33a_3 e
example : tests check_37dd5b3ab33a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十八条（节选）　对符合受理条件的调解申请，行政机关应当受理，并按照相关规定开展调解工作。
适用语境与履行义务
-/
def check_1200e13e8daf_28 : Rule :=
  ⟨"对符合受理条件的调解申请", "行政机关", "", "受理，并按照相关规定开展调解工作", .duty⟩
theorem rule_1200e13e8daf_28 (e : Evidence) :
    review check_1200e13e8daf_28 e = outcome check_1200e13e8daf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1200e13e8daf_28.context = .yes ∧ e.party check_1200e13e8daf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1200e13e8daf_28.action = .yes ∧ qualification check_1200e13e8daf_28 e = .yes :=
  review_iff check_1200e13e8daf_28 e
example : tests check_1200e13e8daf_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十九条（节选）　企业负担监督机构和监察、审计、财政、物价、计划等部门应当设立企业负担监督举报电话、举报信箱。
适用语境与履行义务
-/
def check_e2af3ded93f5_19 : Rule :=
  ⟨"企业负担监督机构和监察、审计、财政、物价、计划等部门", "企业负担监督机构和监察、审计、财政、物价、计划等部门", "", "设立企业负担监督举报电话、举报信箱", .duty⟩
theorem rule_e2af3ded93f5_19 (e : Evidence) :
    review check_e2af3ded93f5_19 e = outcome check_e2af3ded93f5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af3ded93f5_19.context = .yes ∧ e.party check_e2af3ded93f5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af3ded93f5_19.action = .yes ∧ qualification check_e2af3ded93f5_19 e = .yes :=
  review_iff check_e2af3ded93f5_19 e
example : tests check_e2af3ded93f5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第六条（节选）　工会、共青团、妇联等群团组织应当结合各自优势，组织开展红色资源保护传承相关工作。
适用语境与履行义务
-/
def check_460a103c8bc2_6 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "工会、共青团、妇联等群团组织", "", "结合各自优势，组织开展红色资源保护传承相关工作", .duty⟩
theorem rule_460a103c8bc2_6 (e : Evidence) :
    review check_460a103c8bc2_6 e = outcome check_460a103c8bc2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_460a103c8bc2_6.context = .yes ∧ e.party check_460a103c8bc2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_460a103c8bc2_6.action = .yes ∧ qualification check_460a103c8bc2_6 e = .yes :=
  review_iff check_460a103c8bc2_6 e
example : tests check_460a103c8bc2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第二十九条（节选）　劳动合同到期后，用工单位继续使用被派遣职工的，应及时与劳务派遣单位续签劳务派遣协议，劳务派遣单位应当在一个月内与该职工续签劳动合同。
适用语境与履行义务
-/
def check_a8a6f7291199_29 : Rule :=
  ⟨"劳动合同到期后，用工单位继续使用被派遣职工的，应及时与劳务派遣单位续签劳务派遣协议", "劳务派遣单位", "", "在一个月内与该职工续签劳动合同", .duty⟩
theorem rule_a8a6f7291199_29 (e : Evidence) :
    review check_a8a6f7291199_29 e = outcome check_a8a6f7291199_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a6f7291199_29.context = .yes ∧ e.party check_a8a6f7291199_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a6f7291199_29.action = .yes ∧ qualification check_a8a6f7291199_29 e = .yes :=
  review_iff check_a8a6f7291199_29 e
example : tests check_a8a6f7291199_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十四条（节选）　经审定合格的新蚕品种，可以实行有偿转让。
适用语境与选择办理
-/
def check_bc4b0a915e8e_14 : Rule :=
  ⟨"经审定合格的新蚕品种", "经审定合格的新蚕品种", "", "实行有偿转让", .choice⟩
theorem rule_bc4b0a915e8e_14 (e : Evidence) :
    review check_bc4b0a915e8e_14 e = outcome check_bc4b0a915e8e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc4b0a915e8e_14.context = .yes ∧ e.party check_bc4b0a915e8e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc4b0a915e8e_14.action = .yes ∧ qualification check_bc4b0a915e8e_14 e = .yes :=
  review_iff check_bc4b0a915e8e_14 e
example : tests check_bc4b0a915e8e_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第五条（节选）　工会、共青团、妇联、残联等人民团体和基层群众性自治组织应当协助开展见义勇为相关工作。
适用语境与履行义务
-/
def check_96d0ed89e8f3_5 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体和基层群众性自治组织", "工会、共青团、妇联、残联等人民团体和基层群众性自治组织", "", "协助开展见义勇为相关工作", .duty⟩
theorem rule_96d0ed89e8f3_5 (e : Evidence) :
    review check_96d0ed89e8f3_5 e = outcome check_96d0ed89e8f3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_96d0ed89e8f3_5.context = .yes ∧ e.party check_96d0ed89e8f3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96d0ed89e8f3_5.action = .yes ∧ qualification check_96d0ed89e8f3_5 e = .yes :=
  review_iff check_96d0ed89e8f3_5 e
example : tests check_96d0ed89e8f3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第四十二条（节选）　对尚未达到见义勇为认定标准的善举、义举，所在单位、村（居）民委员会以及有关组织应当给予奖励。
适用语境与履行义务
-/
def check_96d0ed89e8f3_42 : Rule :=
  ⟨"对尚未达到见义勇为认定标准的善举、义举", "所在单位、村（居）民委员会以及有关组织", "", "给予奖励", .duty⟩
theorem rule_96d0ed89e8f3_42 (e : Evidence) :
    review check_96d0ed89e8f3_42 e = outcome check_96d0ed89e8f3_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_96d0ed89e8f3_42.context = .yes ∧ e.party check_96d0ed89e8f3_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96d0ed89e8f3_42.action = .yes ∧ qualification check_96d0ed89e8f3_42 e = .yes :=
  review_iff check_96d0ed89e8f3_42 e
example : tests check_96d0ed89e8f3_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十条（节选）　市城市管理部门应当协调区县（自治县）人民政府解决轨道交通建设施工土石方出渣需求。
适用语境与履行义务
-/
def check_ffbbccced29c_20 : Rule :=
  ⟨"市城市管理部门", "市城市管理部门", "", "协调区县（自治县）人民政府解决轨道交通建设施工土石方出渣需求", .duty⟩
theorem rule_ffbbccced29c_20 (e : Evidence) :
    review check_ffbbccced29c_20 e = outcome check_ffbbccced29c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffbbccced29c_20.context = .yes ∧ e.party check_ffbbccced29c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffbbccced29c_20.action = .yes ∧ qualification check_ffbbccced29c_20 e = .yes :=
  review_iff check_ffbbccced29c_20 e
example : tests check_ffbbccced29c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十五条（节选）　学校、幼儿园自备或者租用的专门用于接送学生和学龄前儿童的车辆应当符合国家安全技术标准规定，保持车况良好，喷涂或者放置校车标识。
适用语境与履行义务
-/
def check_01e10a361e8c_15 : Rule :=
  ⟨"学校、幼儿园自备或者租用的专门用于接送学生和学龄前儿童的车辆", "学校、幼儿园自备或者租用的专门用于接送学生和学龄前儿童的车辆", "", "符合国家安全技术标准规定，保持车况良好，喷涂或者放置校车标识", .duty⟩
theorem rule_01e10a361e8c_15 (e : Evidence) :
    review check_01e10a361e8c_15 e = outcome check_01e10a361e8c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_15.context = .yes ∧ e.party check_01e10a361e8c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_15.action = .yes ∧ qualification check_01e10a361e8c_15 e = .yes :=
  review_iff check_01e10a361e8c_15 e
example : tests check_01e10a361e8c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十八条（节选）　申请非机动车登记，应当提交车辆所有人身份证明、车辆来历证明和产品合格证。
适用语境与履行义务
-/
def check_01e10a361e8c_18 : Rule :=
  ⟨"申请非机动车登记", "申请非机动车登记", "", "提交车辆所有人身份证明、车辆来历证明和产品合格证", .duty⟩
theorem rule_01e10a361e8c_18 (e : Evidence) :
    review check_01e10a361e8c_18 e = outcome check_01e10a361e8c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_18.context = .yes ∧ e.party check_01e10a361e8c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_18.action = .yes ∧ qualification check_01e10a361e8c_18 e = .yes :=
  review_iff check_01e10a361e8c_18 e
example : tests check_01e10a361e8c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六条（节选）　市、区县（自治县）人民政府制定道路运输发展规划时，应当统筹考虑区域协作，促进成渝地区双城经济圈道路运输协调发展。
适用语境与履行义务
-/
def check_054a00526d21_6 : Rule :=
  ⟨"市、区县（自治县）人民政府制定道路运输发展规划时", "市、区县（自治县）人民政府制定道路运输发展规划时", "", "统筹考虑区域协作，促进成渝地区双城经济圈道路运输协调发展", .duty⟩
theorem rule_054a00526d21_6 (e : Evidence) :
    review check_054a00526d21_6 e = outcome check_054a00526d21_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_054a00526d21_6.context = .yes ∧ e.party check_054a00526d21_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_054a00526d21_6.action = .yes ∧ qualification check_054a00526d21_6 e = .yes :=
  review_iff check_054a00526d21_6 e
example : tests check_054a00526d21_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十二条（节选）　网络预约出租汽车客运经营者或者车辆所有人应当向机动车行驶证登记的车辆所有人住址所属区县（自治县）交通主管部门申请车辆道路运输证。
适用语境与履行义务
-/
def check_054a00526d21_22 : Rule :=
  ⟨"网络预约出租汽车客运经营者或者车辆所有人", "网络预约出租汽车客运经营者或者车辆所有人", "", "向机动车行驶证登记的车辆所有人住址所属区县（自治县）交通主管部门申请车辆道路运输证", .duty⟩
theorem rule_054a00526d21_22 (e : Evidence) :
    review check_054a00526d21_22 e = outcome check_054a00526d21_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_054a00526d21_22.context = .yes ∧ e.party check_054a00526d21_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_054a00526d21_22.action = .yes ∧ qualification check_054a00526d21_22 e = .yes :=
  review_iff check_054a00526d21_22 e
example : tests check_054a00526d21_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十九条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当责成有关部门和单位加强对水库、水电站、电灌站、堤防、水闸、堰坝等水工程的运行管理，落实安全管理责任。
适用语境与履行义务
-/
def check_fc6ab9ce9327_19 : Rule :=
  ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构", "市、区县（自治县）人民政府防汛抗旱指挥机构", "", "责成有关部门和单位加强对水库、水电站、电灌站、堤防、水闸、堰坝等水工程的运行管理，落实安全管理责任", .duty⟩
theorem rule_fc6ab9ce9327_19 (e : Evidence) :
    review check_fc6ab9ce9327_19 e = outcome check_fc6ab9ce9327_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_19.context = .yes ∧ e.party check_fc6ab9ce9327_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_19.action = .yes ∧ qualification check_fc6ab9ce9327_19 e = .yes :=
  review_iff check_fc6ab9ce9327_19 e
example : tests check_fc6ab9ce9327_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十八条（节选）　防汛抗旱经费必须专款专用，严格审计监督。
适用语境与履行义务
-/
def check_fc6ab9ce9327_48 : Rule :=
  ⟨"防汛抗旱经费", "防汛抗旱经费", "", "专款专用，严格审计监督", .duty⟩
theorem rule_fc6ab9ce9327_48 (e : Evidence) :
    review check_fc6ab9ce9327_48 e = outcome check_fc6ab9ce9327_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_48.context = .yes ∧ e.party check_fc6ab9ce9327_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_48.action = .yes ∧ qualification check_fc6ab9ce9327_48 e = .yes :=
  review_iff check_fc6ab9ce9327_48 e
example : tests check_fc6ab9ce9327_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第四十三条（节选）　任何组织和个人有权举报食品小作坊和食品摊贩生产经营活动中的违法行为，依法向有关部门了解食品安全信息，对食品安全监督管理工作提出意见和建议。
适用语境与行使权利
-/
def check_979be1d2888f_43 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "举报食品小作坊和食品摊贩生产经营活动中的违法行为，依法向有关部门了解食品安全信息，对食品安全监督管理工作提出意见和建议", .right⟩
theorem rule_979be1d2888f_43 (e : Evidence) :
    review check_979be1d2888f_43 e = outcome check_979be1d2888f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_979be1d2888f_43.context = .yes ∧ e.party check_979be1d2888f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979be1d2888f_43.action = .yes ∧ qualification check_979be1d2888f_43 e = .yes :=
  review_iff check_979be1d2888f_43 e
example : tests check_979be1d2888f_43 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
