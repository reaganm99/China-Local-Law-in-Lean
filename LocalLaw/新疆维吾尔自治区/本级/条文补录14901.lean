import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当建立专利人才培养机制，将专利知识培训纳入相关公务员和专业技术人员继续教育内容。
明示主体的整句履行义务
-/
def check_eed0a35e25bf_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立专利人才培养机制，将专利知识培训纳入相关公务员和专业技术人员继续教育内容", .duty⟩
theorem rule_eed0a35e25bf_36 (e : Evidence) :
    review check_eed0a35e25bf_36 e = outcome check_eed0a35e25bf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed0a35e25bf_36.context = .yes ∧ e.party check_eed0a35e25bf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed0a35e25bf_36.action = .yes ∧ qualification check_eed0a35e25bf_36 e = .yes :=
  review_iff check_eed0a35e25bf_36 e
example : tests check_eed0a35e25bf_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第八条（节选）　举办中医医疗机构应当依法办理审批手续，遵守医疗机构管理的有关规定。
明示主体的整句履行义务
-/
def check_731d4972a73f_8 : Rule :=
  ⟨"举办中医医疗机构", "举办中医医疗机构", "", "依法办理审批手续，遵守医疗机构管理的有关规定", .duty⟩
theorem rule_731d4972a73f_8 (e : Evidence) :
    review check_731d4972a73f_8 e = outcome check_731d4972a73f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_8.context = .yes ∧ e.party check_731d4972a73f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_8.action = .yes ∧ qualification check_731d4972a73f_8 e = .yes :=
  review_iff check_731d4972a73f_8 e
example : tests check_731d4972a73f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十八条（节选）　自治区人民政府医疗保障主管部门应当依法合理制定中医医疗服务的收费项目和标准，并实行动态调整。
明示主体的整句履行义务
-/
def check_731d4972a73f_48 : Rule :=
  ⟨"自治区人民政府医疗保障主管部门", "自治区人民政府医疗保障主管部门", "", "依法合理制定中医医疗服务的收费项目和标准，并实行动态调整", .duty⟩
theorem rule_731d4972a73f_48 (e : Evidence) :
    review check_731d4972a73f_48 e = outcome check_731d4972a73f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_48.context = .yes ∧ e.party check_731d4972a73f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_48.action = .yes ∧ qualification check_731d4972a73f_48 e = .yes :=
  review_iff check_731d4972a73f_48 e
example : tests check_731d4972a73f_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第四条（节选）　常委会组成人员应当紧紧围绕以习近平同志为核心的党中央治疆方略，特别是社会稳定和长治久安总目标，把维护稳定作为压倒一切的政治任务，重于泰山的政治责任，在自治区党委领导下，以踏石留印、抓铁有痕的精神，以求真务实、真抓实干的作风，确保自治区党委决策部署在人大工作中得到不折不扣的贯彻落实。
明示主体的整句履行义务
-/
def check_d9ce1acfd9b9_4 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "紧紧围绕以习近平同志为核心的党中央治疆方略，特别是社会稳定和长治久安总目标，把维护稳定作为压倒一切的政治任务，重于泰山的政治责任，在自治区党委领导下，以踏石留印、抓铁有痕的精神，以求真务实、真抓实干的作风，确保自治区党委决策部署在人大工作中得到不折不扣的贯彻落实", .duty⟩
theorem rule_d9ce1acfd9b9_4 (e : Evidence) :
    review check_d9ce1acfd9b9_4 e = outcome check_d9ce1acfd9b9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_4.context = .yes ∧ e.party check_d9ce1acfd9b9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_4.action = .yes ∧ qualification check_d9ce1acfd9b9_4 e = .yes :=
  review_iff check_d9ce1acfd9b9_4 e
example : tests check_d9ce1acfd9b9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第六条（节选）　各级人民政府应当重视发展少数民族体育事业，鼓励和支持少数民族传统体育竞赛活动，挖掘整理民族、民间传统体育项目，培养和选拔少数民族体育人才。
明示主体的整句履行义务
-/
def check_bd907d978046_6 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "重视发展少数民族体育事业，鼓励和支持少数民族传统体育竞赛活动，挖掘整理民族、民间传统体育项目，培养和选拔少数民族体育人才", .duty⟩
theorem rule_bd907d978046_6 (e : Evidence) :
    review check_bd907d978046_6 e = outcome check_bd907d978046_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_6.context = .yes ∧ e.party check_bd907d978046_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_6.action = .yes ∧ qualification check_bd907d978046_6 e = .yes :=
  review_iff check_bd907d978046_6 e
example : tests check_bd907d978046_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十一条（节选）　机关、单位组织人事部门应当对涉密人员进行岗前审查、定期复审和变动复审。
明示主体的整句履行义务
-/
def check_9e7a6b658a8c_31 : Rule :=
  ⟨"机关、单位组织人事部门", "机关、单位组织人事部门", "", "对涉密人员进行岗前审查、定期复审和变动复审", .duty⟩
theorem rule_9e7a6b658a8c_31 (e : Evidence) :
    review check_9e7a6b658a8c_31 e = outcome check_9e7a6b658a8c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_31.context = .yes ∧ e.party check_9e7a6b658a8c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_31.action = .yes ∧ qualification check_9e7a6b658a8c_31 e = .yes :=
  review_iff check_9e7a6b658a8c_31 e
example : tests check_9e7a6b658a8c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十八条（节选）　县级以上人民政府应当加强本行政区域内少数民族语言文字信息资源的开发与应用，培养少数民族语言文字信息系统开发、管理和服务人才。
明示主体的整句履行义务
-/
def check_1ac8ba9c4060_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强本行政区域内少数民族语言文字信息资源的开发与应用，培养少数民族语言文字信息系统开发、管理和服务人才", .duty⟩
theorem rule_1ac8ba9c4060_28 (e : Evidence) :
    review check_1ac8ba9c4060_28 e = outcome check_1ac8ba9c4060_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_28.context = .yes ∧ e.party check_1ac8ba9c4060_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_28.action = .yes ∧ qualification check_1ac8ba9c4060_28 e = .yes :=
  review_iff check_1ac8ba9c4060_28 e
example : tests check_1ac8ba9c4060_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十四条（节选）　县（市、区）人民政府应当组织交通运输、公安、应急管理、农业农村等部门，建立农村客运协同监管机制，按照职责分工加强农村客运监管，强化部门执法协作，依法严厉打击非法营运、违规行驶等违法行为，保障运营安全。
明示主体的整句履行义务
-/
def check_2cee74f49287_44 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "组织交通运输、公安、应急管理、农业农村等部门，建立农村客运协同监管机制，按照职责分工加强农村客运监管，强化部门执法协作，依法严厉打击非法营运、违规行驶等违法行为，保障运营安全", .duty⟩
theorem rule_2cee74f49287_44 (e : Evidence) :
    review check_2cee74f49287_44 e = outcome check_2cee74f49287_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_44.context = .yes ∧ e.party check_2cee74f49287_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_44.action = .yes ∧ qualification check_2cee74f49287_44 e = .yes :=
  review_iff check_2cee74f49287_44 e
example : tests check_2cee74f49287_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十五条（节选）　口岸所在地县级以上人民政府应当优化口岸以及沿边地区基本公共服务，建设住房、医院、学校等民生配套设施，为口岸经济发展提供基本保障。
明示主体的整句履行义务
-/
def check_a60e4d438bfa_15 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "口岸所在地县级以上人民政府", "", "优化口岸以及沿边地区基本公共服务，建设住房、医院、学校等民生配套设施，为口岸经济发展提供基本保障", .duty⟩
theorem rule_a60e4d438bfa_15 (e : Evidence) :
    review check_a60e4d438bfa_15 e = outcome check_a60e4d438bfa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_15.context = .yes ∧ e.party check_a60e4d438bfa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_15.action = .yes ∧ qualification check_a60e4d438bfa_15 e = .yes :=
  review_iff check_a60e4d438bfa_15 e
example : tests check_a60e4d438bfa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十七条（节选）　口岸所在地县级以上人民政府应当建立健全人才引进、培养、使用和激励机制，搭建人才就业创业服务平台，鼓励和吸引国际贸易、科技、金融、法律服务等方面的人才参与口岸经济发展促进工作。
明示主体的整句履行义务
-/
def check_a60e4d438bfa_37 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "口岸所在地县级以上人民政府", "", "建立健全人才引进、培养、使用和激励机制，搭建人才就业创业服务平台，鼓励和吸引国际贸易、科技、金融、法律服务等方面的人才参与口岸经济发展促进工作", .duty⟩
theorem rule_a60e4d438bfa_37 (e : Evidence) :
    review check_a60e4d438bfa_37 e = outcome check_a60e4d438bfa_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_37.context = .yes ∧ e.party check_a60e4d438bfa_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_37.action = .yes ∧ qualification check_a60e4d438bfa_37 e = .yes :=
  review_iff check_a60e4d438bfa_37 e
example : tests check_a60e4d438bfa_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十五条（节选）　公安机关应当加强对市场的治安管理。
明示主体的整句履行义务
-/
def check_d1a373923578_35 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强对市场的治安管理", .duty⟩
theorem rule_d1a373923578_35 (e : Evidence) :
    review check_d1a373923578_35 e = outcome check_d1a373923578_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_35.context = .yes ∧ e.party check_d1a373923578_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_35.action = .yes ∧ qualification check_d1a373923578_35 e = .yes :=
  review_iff check_d1a373923578_35 e
example : tests check_d1a373923578_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十条（节选）　县级以上人民政府应急管理部门应当会同同级人民政府自然资源等有关部门对地质灾害风险进行评估。
明示主体的整句履行义务
-/
def check_0f91cdb3f4e2_10 : Rule :=
  ⟨"县级以上人民政府应急管理部门", "县级以上人民政府应急管理部门", "", "会同同级人民政府自然资源等有关部门对地质灾害风险进行评估", .duty⟩
theorem rule_0f91cdb3f4e2_10 (e : Evidence) :
    review check_0f91cdb3f4e2_10 e = outcome check_0f91cdb3f4e2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_10.context = .yes ∧ e.party check_0f91cdb3f4e2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_10.action = .yes ∧ qualification check_0f91cdb3f4e2_10 e = .yes :=
  review_iff check_0f91cdb3f4e2_10 e
example : tests check_0f91cdb3f4e2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十九条（节选）　地质灾害危险性评估单位应当对工程建设等人为活动引发或者遭受地质灾害危害的可能性做出评估，提出具体预防治理措施，并对评估结果负责。
明示主体的整句履行义务
-/
def check_0f91cdb3f4e2_19 : Rule :=
  ⟨"地质灾害危险性评估单位", "地质灾害危险性评估单位", "", "对工程建设等人为活动引发或者遭受地质灾害危害的可能性做出评估，提出具体预防治理措施，并对评估结果负责", .duty⟩
theorem rule_0f91cdb3f4e2_19 (e : Evidence) :
    review check_0f91cdb3f4e2_19 e = outcome check_0f91cdb3f4e2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_19.context = .yes ∧ e.party check_0f91cdb3f4e2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_19.action = .yes ∧ qualification check_0f91cdb3f4e2_19 e = .yes :=
  review_iff check_0f91cdb3f4e2_19 e
example : tests check_0f91cdb3f4e2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十四条（节选）　县级以上人民政府供热主管部门应当加强供热应急队伍和应急能力建设，制定应急预案，定期组织开展应急演练，有效处置供热突发事件。
明示主体的整句履行义务
-/
def check_ce80f8961a30_34 : Rule :=
  ⟨"县级以上人民政府供热主管部门", "县级以上人民政府供热主管部门", "", "加强供热应急队伍和应急能力建设，制定应急预案，定期组织开展应急演练，有效处置供热突发事件", .duty⟩
theorem rule_ce80f8961a30_34 (e : Evidence) :
    review check_ce80f8961a30_34 e = outcome check_ce80f8961a30_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce80f8961a30_34.context = .yes ∧ e.party check_ce80f8961a30_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce80f8961a30_34.action = .yes ∧ qualification check_ce80f8961a30_34 e = .yes :=
  review_iff check_ce80f8961a30_34 e
example : tests check_ce80f8961a30_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十一条（节选）　设区的市、县（市、区）人民政府环境卫生主管部门应当会同有关部门制定城镇生活垃圾清扫、收集、运输和处理应急预案。
明示主体的整句履行义务
-/
def check_75d4392dc205_41 : Rule :=
  ⟨"设区的市、县（市、区）人民政府环境卫生主管部门", "设区的市、县（市、区）人民政府环境卫生主管部门", "", "会同有关部门制定城镇生活垃圾清扫、收集、运输和处理应急预案", .duty⟩
theorem rule_75d4392dc205_41 (e : Evidence) :
    review check_75d4392dc205_41 e = outcome check_75d4392dc205_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d4392dc205_41.context = .yes ∧ e.party check_75d4392dc205_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d4392dc205_41.action = .yes ∧ qualification check_75d4392dc205_41 e = .yes :=
  review_iff check_75d4392dc205_41 e
example : tests check_75d4392dc205_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十四条（节选）　各级人民政府应当推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、电力、邮政、机场通勤等行业用车和公务用车使用节能与新能源汽车。
明示主体的整句履行义务
-/
def check_651d17aa03ad_34 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、电力、邮政、机场通勤等行业用车和公务用车使用节能与新能源汽车", .duty⟩
theorem rule_651d17aa03ad_34 (e : Evidence) :
    review check_651d17aa03ad_34 e = outcome check_651d17aa03ad_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_34.context = .yes ∧ e.party check_651d17aa03ad_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_34.action = .yes ∧ qualification check_651d17aa03ad_34 e = .yes :=
  review_iff check_651d17aa03ad_34 e
example : tests check_651d17aa03ad_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十二条（节选）　重点排污单位应当根据所在地重污染天气应急预案，编制本单位重污染天气应急响应方案。
明示主体的整句履行义务
-/
def check_651d17aa03ad_52 : Rule :=
  ⟨"重点排污单位", "重点排污单位", "", "根据所在地重污染天气应急预案，编制本单位重污染天气应急响应方案", .duty⟩
theorem rule_651d17aa03ad_52 (e : Evidence) :
    review check_651d17aa03ad_52 e = outcome check_651d17aa03ad_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_52.context = .yes ∧ e.party check_651d17aa03ad_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_52.action = .yes ∧ qualification check_651d17aa03ad_52 e = .yes :=
  review_iff check_651d17aa03ad_52 e
example : tests check_651d17aa03ad_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第四条（节选）　县级以上人民政府教育、民政、公安、司法行政、人力资源和社会保障、卫生健康、医疗保障等部门应当在各自职责范围内做好妇女权益保障工作。
明示主体的整句履行义务
-/
def check_6f3e0f6994b1_4 : Rule :=
  ⟨"县级以上人民政府教育、民政、公安、司法行政、人力资源和社会保障、卫生健康、医疗保障等部门", "县级以上人民政府教育、民政、公安、司法行政、人力资源和社会保障、卫生健康、医疗保障等部门", "", "在各自职责范围内做好妇女权益保障工作", .duty⟩
theorem rule_6f3e0f6994b1_4 (e : Evidence) :
    review check_6f3e0f6994b1_4 e = outcome check_6f3e0f6994b1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_4.context = .yes ∧ e.party check_6f3e0f6994b1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_4.action = .yes ∧ qualification check_6f3e0f6994b1_4 e = .yes :=
  review_iff check_6f3e0f6994b1_4 e
example : tests check_6f3e0f6994b1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十一条（节选）　县级以上人民政府应当加强女性人才的培养、引进，完善评价激励机制和服务保障措施，建设高水平女性人才队伍。
明示主体的整句履行义务
-/
def check_6f3e0f6994b1_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强女性人才的培养、引进，完善评价激励机制和服务保障措施，建设高水平女性人才队伍", .duty⟩
theorem rule_6f3e0f6994b1_21 (e : Evidence) :
    review check_6f3e0f6994b1_21 e = outcome check_6f3e0f6994b1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_21.context = .yes ∧ e.party check_6f3e0f6994b1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_21.action = .yes ∧ qualification check_6f3e0f6994b1_21 e = .yes :=
  review_iff check_6f3e0f6994b1_21 e
example : tests check_6f3e0f6994b1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十一条（节选）　县级以上人民政府应急管理部门应当按照分类分级监督管理的要求，制定安全生产年度监督检查计划，并按照年度监督检查计划进行监督检查。
明示主体的整句履行义务
-/
def check_f852ae56985f_31 : Rule :=
  ⟨"县级以上人民政府应急管理部门", "县级以上人民政府应急管理部门", "", "按照分类分级监督管理的要求，制定安全生产年度监督检查计划，并按照年度监督检查计划进行监督检查", .duty⟩
theorem rule_f852ae56985f_31 (e : Evidence) :
    review check_f852ae56985f_31 e = outcome check_f852ae56985f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_31.context = .yes ∧ e.party check_f852ae56985f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_31.action = .yes ∧ qualification check_f852ae56985f_31 e = .yes :=
  review_iff check_f852ae56985f_31 e
example : tests check_f852ae56985f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第九条（节选）　县级以上人民政府应当建立中小企业应急援助机制，发生自然灾害、公共卫生事件等突发事件或者其他影响中小企业生产经营的重大事件时，及时出台稳定就业、融资纾困、房租减免、资金支持等方面的政策措施，帮助企业恢复正常的生产经营活动。
明示主体的整句履行义务
-/
def check_161f631e2ab9_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立中小企业应急援助机制，发生自然灾害、公共卫生事件等突发事件或者其他影响中小企业生产经营的重大事件时，及时出台稳定就业、融资纾困、房租减免、资金支持等方面的政策措施，帮助企业恢复正常的生产经营活动", .duty⟩
theorem rule_161f631e2ab9_9 (e : Evidence) :
    review check_161f631e2ab9_9 e = outcome check_161f631e2ab9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_161f631e2ab9_9.context = .yes ∧ e.party check_161f631e2ab9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161f631e2ab9_9.action = .yes ∧ qualification check_161f631e2ab9_9 e = .yes :=
  review_iff check_161f631e2ab9_9 e
example : tests check_161f631e2ab9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十二条（节选）　县级以上人民政府应当组织交通运输、发展和改革、公安、自然资源、市场监督管理、应急管理、监察等部门建立完善治理超载、超限运输工作机制，建立货运源头治超工作责任制，加强超载、超限运输综合治理。
明示主体的整句履行义务
-/
def check_abedd4760fa5_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织交通运输、发展和改革、公安、自然资源、市场监督管理、应急管理、监察等部门建立完善治理超载、超限运输工作机制，建立货运源头治超工作责任制，加强超载、超限运输综合治理", .duty⟩
theorem rule_abedd4760fa5_22 (e : Evidence) :
    review check_abedd4760fa5_22 e = outcome check_abedd4760fa5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_22.context = .yes ∧ e.party check_abedd4760fa5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_22.action = .yes ∧ qualification check_abedd4760fa5_22 e = .yes :=
  review_iff check_abedd4760fa5_22 e
example : tests check_abedd4760fa5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十八条（节选）　县级以上人民政府农产品质量安全监管部门应当建立农产品质量安全预警制度和应急机制，对本行政区域内可能影响农产品质量安全的潜在危险进行分析、预测、评估，并采取有效措施，防止农产品质量安全事故的发生。
明示主体的整句履行义务
-/
def check_45f2a7fda67e_28 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "县级以上人民政府农产品质量安全监管部门", "", "建立农产品质量安全预警制度和应急机制，对本行政区域内可能影响农产品质量安全的潜在危险进行分析、预测、评估，并采取有效措施，防止农产品质量安全事故的发生", .duty⟩
theorem rule_45f2a7fda67e_28 (e : Evidence) :
    review check_45f2a7fda67e_28 e = outcome check_45f2a7fda67e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_28.context = .yes ∧ e.party check_45f2a7fda67e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_28.action = .yes ∧ qualification check_45f2a7fda67e_28 e = .yes :=
  review_iff check_45f2a7fda67e_28 e
example : tests check_45f2a7fda67e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十六条（节选）　公安机关应当将告诫书及有关档案信息录入执法办案信息系统。
明示主体的整句履行义务
-/
def check_52977c5b15ff_16 : Rule :=
  ⟨"公安机关", "公安机关", "", "将告诫书及有关档案信息录入执法办案信息系统", .duty⟩
theorem rule_52977c5b15ff_16 (e : Evidence) :
    review check_52977c5b15ff_16 e = outcome check_52977c5b15ff_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_16.context = .yes ∧ e.party check_52977c5b15ff_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_16.action = .yes ∧ qualification check_52977c5b15ff_16 e = .yes :=
  review_iff check_52977c5b15ff_16 e
example : tests check_52977c5b15ff_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十七条（节选）　公安机关应当将告诫书送交加害人、受害人，并通知其居住地的村民委员会、居民委员会等有关组织。
明示主体的整句履行义务
-/
def check_52977c5b15ff_17 : Rule :=
  ⟨"公安机关", "公安机关", "", "将告诫书送交加害人、受害人，并通知其居住地的村民委员会、居民委员会等有关组织", .duty⟩
theorem rule_52977c5b15ff_17 (e : Evidence) :
    review check_52977c5b15ff_17 e = outcome check_52977c5b15ff_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_17.context = .yes ∧ e.party check_52977c5b15ff_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_17.action = .yes ∧ qualification check_52977c5b15ff_17 e = .yes :=
  review_iff check_52977c5b15ff_17 e
example : tests check_52977c5b15ff_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十条（节选）　县级以上人民政府应当建立失业预警制度，制定应对失业的应急预案，对可能出现的较大规模失业状况，及时采取措施进行预防、调节和控制，保持就业稳定。
明示主体的整句履行义务
-/
def check_b55d1ba6d076_40 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立失业预警制度，制定应对失业的应急预案，对可能出现的较大规模失业状况，及时采取措施进行预防、调节和控制，保持就业稳定", .duty⟩
theorem rule_b55d1ba6d076_40 (e : Evidence) :
    review check_b55d1ba6d076_40 e = outcome check_b55d1ba6d076_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b55d1ba6d076_40.context = .yes ∧ e.party check_b55d1ba6d076_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b55d1ba6d076_40.action = .yes ∧ qualification check_b55d1ba6d076_40 e = .yes :=
  review_iff check_b55d1ba6d076_40 e
example : tests check_b55d1ba6d076_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十七条（节选）　公安机关应当在规定的时间内依法办理。
明示主体的整句履行义务
-/
def check_cd8a871ed4fa_17 : Rule :=
  ⟨"公安机关", "公安机关", "", "在规定的时间内依法办理", .duty⟩
theorem rule_cd8a871ed4fa_17 (e : Evidence) :
    review check_cd8a871ed4fa_17 e = outcome check_cd8a871ed4fa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_17.context = .yes ∧ e.party check_cd8a871ed4fa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_17.action = .yes ∧ qualification check_cd8a871ed4fa_17 e = .yes :=
  review_iff check_cd8a871ed4fa_17 e
example : tests check_cd8a871ed4fa_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十六条（节选）　县级以上人民政府应当组织国土资源、水行政、住房和城乡建设、交通运输等主管部门划定崩塌、滑坡危险区和泥石流易发区，并予以公告。
明示主体的整句履行义务
-/
def check_8e3612cdba1d_16 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织国土资源、水行政、住房和城乡建设、交通运输等主管部门划定崩塌、滑坡危险区和泥石流易发区，并予以公告", .duty⟩
theorem rule_8e3612cdba1d_16 (e : Evidence) :
    review check_8e3612cdba1d_16 e = outcome check_8e3612cdba1d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_16.context = .yes ∧ e.party check_8e3612cdba1d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_16.action = .yes ∧ qualification check_8e3612cdba1d_16 e = .yes :=
  review_iff check_8e3612cdba1d_16 e
example : tests check_8e3612cdba1d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十六条（节选）　县级以上人民政府应当将应急测绘纳入突发事件应急体系建设，制定应急测绘保障预案，建立应急测绘保障机制。
明示主体的整句履行义务
-/
def check_4b95d4548d2d_16 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将应急测绘纳入突发事件应急体系建设，制定应急测绘保障预案，建立应急测绘保障机制", .duty⟩
theorem rule_4b95d4548d2d_16 (e : Evidence) :
    review check_4b95d4548d2d_16 e = outcome check_4b95d4548d2d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_16.context = .yes ∧ e.party check_4b95d4548d2d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_16.action = .yes ∧ qualification check_4b95d4548d2d_16 e = .yes :=
  review_iff check_4b95d4548d2d_16 e
example : tests check_4b95d4548d2d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第七条（节选）　县级以上人民政府农业农村、林业草原等部门和新闻媒体等单位应当加强种子科学知识的普及和相关法律、法规的宣传，提高种子生产经营者、使用者的科学素养和法律意识，营造现代种业发展的良好环境。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_7 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原等部门和新闻媒体等单位", "县级以上人民政府农业农村、林业草原等部门和新闻媒体等单位", "", "加强种子科学知识的普及和相关法律、法规的宣传，提高种子生产经营者、使用者的科学素养和法律意识，营造现代种业发展的良好环境", .duty⟩
theorem rule_4d2536d2ddb1_7 (e : Evidence) :
    review check_4d2536d2ddb1_7 e = outcome check_4d2536d2ddb1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_7.context = .yes ∧ e.party check_4d2536d2ddb1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_7.action = .yes ∧ qualification check_4d2536d2ddb1_7 e = .yes :=
  review_iff check_4d2536d2ddb1_7 e
example : tests check_4d2536d2ddb1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第九条（节选）　县级以上人民政府农业农村、林业草原主管部门应当对所在区域内的种质资源库（圃）、种质资源保护区和种质资源保护地加强监督管理，保障种质资源安全。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_9 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门", "县级以上人民政府农业农村、林业草原主管部门", "", "对所在区域内的种质资源库（圃）、种质资源保护区和种质资源保护地加强监督管理，保障种质资源安全", .duty⟩
theorem rule_4d2536d2ddb1_9 (e : Evidence) :
    review check_4d2536d2ddb1_9 e = outcome check_4d2536d2ddb1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_9.context = .yes ∧ e.party check_4d2536d2ddb1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_9.action = .yes ∧ qualification check_4d2536d2ddb1_9 e = .yes :=
  review_iff check_4d2536d2ddb1_9 e
example : tests check_4d2536d2ddb1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十一条（节选）　自治区人民政府农业农村、林业草原主管部门应当按照国家有关规定，组织开展种质资源普查、收集、整理、鉴定、登记、保存、交流和利用等工作，建立健全种质资源档案，定期公布可供利用的种质资源目录。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_11 : Rule :=
  ⟨"自治区人民政府农业农村、林业草原主管部门", "自治区人民政府农业农村、林业草原主管部门", "", "按照国家有关规定，组织开展种质资源普查、收集、整理、鉴定、登记、保存、交流和利用等工作，建立健全种质资源档案，定期公布可供利用的种质资源目录", .duty⟩
theorem rule_4d2536d2ddb1_11 (e : Evidence) :
    review check_4d2536d2ddb1_11 e = outcome check_4d2536d2ddb1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_11.context = .yes ∧ e.party check_4d2536d2ddb1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_11.action = .yes ∧ qualification check_4d2536d2ddb1_11 e = .yes :=
  review_iff check_4d2536d2ddb1_11 e
example : tests check_4d2536d2ddb1_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十四条（节选）　种子生产经营者应当按批次保存所生产经营的种子样品。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_24 : Rule :=
  ⟨"种子生产经营者", "种子生产经营者", "", "按批次保存所生产经营的种子样品", .duty⟩
theorem rule_4d2536d2ddb1_24 (e : Evidence) :
    review check_4d2536d2ddb1_24 e = outcome check_4d2536d2ddb1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_24.context = .yes ∧ e.party check_4d2536d2ddb1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_24.action = .yes ∧ qualification check_4d2536d2ddb1_24 e = .yes :=
  review_iff check_4d2536d2ddb1_24 e
example : tests check_4d2536d2ddb1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十条（节选）　电子商务平台经营者应当对平台内种子经营者的身份、联系方式、种子生产经营许可证或者备案信息等进行核验、登记，建立经营者档案，并定期核验更新。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_30 : Rule :=
  ⟨"电子商务平台经营者", "电子商务平台经营者", "", "对平台内种子经营者的身份、联系方式、种子生产经营许可证或者备案信息等进行核验、登记，建立经营者档案，并定期核验更新", .duty⟩
theorem rule_4d2536d2ddb1_30 (e : Evidence) :
    review check_4d2536d2ddb1_30 e = outcome check_4d2536d2ddb1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_30.context = .yes ∧ e.party check_4d2536d2ddb1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_30.action = .yes ∧ qualification check_4d2536d2ddb1_30 e = .yes :=
  review_iff check_4d2536d2ddb1_30 e
example : tests check_4d2536d2ddb1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十二条（节选）　县级以上人民政府农业农村、林业草原主管部门应当加强对种质资源保护、品种选育和种子生产经营等活动的监督管理，建立完善种子质量追溯体系，依法规范市场秩序，维护种子使用者合法权益。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_32 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门", "县级以上人民政府农业农村、林业草原主管部门", "", "加强对种质资源保护、品种选育和种子生产经营等活动的监督管理，建立完善种子质量追溯体系，依法规范市场秩序，维护种子使用者合法权益", .duty⟩
theorem rule_4d2536d2ddb1_32 (e : Evidence) :
    review check_4d2536d2ddb1_32 e = outcome check_4d2536d2ddb1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_32.context = .yes ∧ e.party check_4d2536d2ddb1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_32.action = .yes ∧ qualification check_4d2536d2ddb1_32 e = .yes :=
  review_iff check_4d2536d2ddb1_32 e
example : tests check_4d2536d2ddb1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十六条（节选）　县级以上人民政府农业农村、林业草原主管部门应当建立种子违法行为投诉举报制度，公开投诉和举报方式，并对接到的投诉和举报依法及时处理。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_36 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门", "县级以上人民政府农业农村、林业草原主管部门", "", "建立种子违法行为投诉举报制度，公开投诉和举报方式，并对接到的投诉和举报依法及时处理", .duty⟩
theorem rule_4d2536d2ddb1_36 (e : Evidence) :
    review check_4d2536d2ddb1_36 e = outcome check_4d2536d2ddb1_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_36.context = .yes ∧ e.party check_4d2536d2ddb1_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_36.action = .yes ∧ qualification check_4d2536d2ddb1_36 e = .yes :=
  review_iff check_4d2536d2ddb1_36 e
example : tests check_4d2536d2ddb1_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十七条（节选）　自治区人民政府应当制定并完善扶持现代种业发展的相关政策，对种质资源保护与利用、品种选育、植物新品种权保护、品种示范推广、种子储备，以及对制种大县给予扶持。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_37 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "制定并完善扶持现代种业发展的相关政策，对种质资源保护与利用、品种选育、植物新品种权保护、品种示范推广、种子储备，以及对制种大县给予扶持", .duty⟩
theorem rule_4d2536d2ddb1_37 (e : Evidence) :
    review check_4d2536d2ddb1_37 e = outcome check_4d2536d2ddb1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_37.context = .yes ∧ e.party check_4d2536d2ddb1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_37.action = .yes ∧ qualification check_4d2536d2ddb1_37 e = .yes :=
  review_iff check_4d2536d2ddb1_37 e
example : tests check_4d2536d2ddb1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十九条（节选）　县级以上人民政府应当采取措施强化种子企业的创新主体作用，推动种子企业创新发展，引导资源、技术、人才、资本等要素合理流动聚集，鼓励科研单位、金融机构、种业基地与优势企业加强合作。
明示主体的整句履行义务
-/
def check_4d2536d2ddb1_39 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施强化种子企业的创新主体作用，推动种子企业创新发展，引导资源、技术、人才、资本等要素合理流动聚集，鼓励科研单位、金融机构、种业基地与优势企业加强合作", .duty⟩
theorem rule_4d2536d2ddb1_39 (e : Evidence) :
    review check_4d2536d2ddb1_39 e = outcome check_4d2536d2ddb1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_39.context = .yes ∧ e.party check_4d2536d2ddb1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_39.action = .yes ∧ qualification check_4d2536d2ddb1_39 e = .yes :=
  review_iff check_4d2536d2ddb1_39 e
example : tests check_4d2536d2ddb1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十六条（节选）　各级人民政府应当按照预防与减少交通事故，保证道路交通安全、畅通的原则，组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案。
明示主体的整句履行义务
-/
def check_bed1f4886268_46 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "按照预防与减少交通事故，保证道路交通安全、畅通的原则，组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案", .duty⟩
theorem rule_bed1f4886268_46 (e : Evidence) :
    review check_bed1f4886268_46 e = outcome check_bed1f4886268_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_46.context = .yes ∧ e.party check_bed1f4886268_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_46.action = .yes ∧ qualification check_bed1f4886268_46 e = .yes :=
  review_iff check_bed1f4886268_46 e
example : tests check_bed1f4886268_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十六条（节选）　公安机关交通管理部门应当对交通警察进行职业道德教育、法制教育和交通安全管理业务培训、考核。
明示主体的整句履行义务
-/
def check_bed1f4886268_56 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "对交通警察进行职业道德教育、法制教育和交通安全管理业务培训、考核", .duty⟩
theorem rule_bed1f4886268_56 (e : Evidence) :
    review check_bed1f4886268_56 e = outcome check_bed1f4886268_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_56.context = .yes ∧ e.party check_bed1f4886268_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_56.action = .yes ∧ qualification check_bed1f4886268_56 e = .yes :=
  review_iff check_bed1f4886268_56 e
example : tests check_bed1f4886268_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十八条（节选）　公安机关交通管理部门应当建立公开办事制度、办事程序，建立执法质量考核评议、执法责任制和执法过错追究制度，加强对交通警察执法活动的监督制约，防止和纠正道路交通安全执法中的违法或者不当行为。
明示主体的整句履行义务
-/
def check_bed1f4886268_58 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "建立公开办事制度、办事程序，建立执法质量考核评议、执法责任制和执法过错追究制度，加强对交通警察执法活动的监督制约，防止和纠正道路交通安全执法中的违法或者不当行为", .duty⟩
theorem rule_bed1f4886268_58 (e : Evidence) :
    review check_bed1f4886268_58 e = outcome check_bed1f4886268_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_58.context = .yes ∧ e.party check_bed1f4886268_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_58.action = .yes ∧ qualification check_bed1f4886268_58 e = .yes :=
  review_iff check_bed1f4886268_58 e
example : tests check_bed1f4886268_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十五条（节选）　县级以上人民政府及其公安、民政、教育等部门应当将流动未成年人家庭教育纳入流动人口管理和服务体系，完善流动未成年人入学、升学等政策措施，为其父母或者其他监护人实施家庭教育提供指导服务。
明示主体的整句履行义务
-/
def check_fc88c3d63b66_25 : Rule :=
  ⟨"县级以上人民政府及其公安、民政、教育等部门", "县级以上人民政府及其公安、民政、教育等部门", "", "将流动未成年人家庭教育纳入流动人口管理和服务体系，完善流动未成年人入学、升学等政策措施，为其父母或者其他监护人实施家庭教育提供指导服务", .duty⟩
theorem rule_fc88c3d63b66_25 (e : Evidence) :
    review check_fc88c3d63b66_25 e = outcome check_fc88c3d63b66_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_25.context = .yes ∧ e.party check_fc88c3d63b66_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_25.action = .yes ∧ qualification check_fc88c3d63b66_25 e = .yes :=
  review_iff check_fc88c3d63b66_25 e
example : tests check_fc88c3d63b66_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十八条（节选）　公安机关、人民检察院、人民法院应当对未成年人违法犯罪多发地、城乡结合部和城市流动人口集中、农村留守儿童集中等重点区域，依托社区家长学校、学校家长学校以及其他家庭教育指导服务站点开展预防性家庭教育指导工作，加强法治宣传和家庭教育知识普及，提高父母及其他监护人的监护意识、监护能力和法治观念，预防未成年人违法犯罪和遭受侵害。
明示主体的整句履行义务
-/
def check_fc88c3d63b66_28 : Rule :=
  ⟨"公安机关、人民检察院、人民法院", "公安机关、人民检察院、人民法院", "", "对未成年人违法犯罪多发地、城乡结合部和城市流动人口集中、农村留守儿童集中等重点区域，依托社区家长学校、学校家长学校以及其他家庭教育指导服务站点开展预防性家庭教育指导工作，加强法治宣传和家庭教育知识普及，提高父母及其他监护人的监护意识、监护能力和法治观念，预防未成年人违法犯罪和遭受侵害", .duty⟩
theorem rule_fc88c3d63b66_28 (e : Evidence) :
    review check_fc88c3d63b66_28 e = outcome check_fc88c3d63b66_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_28.context = .yes ∧ e.party check_fc88c3d63b66_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_28.action = .yes ∧ qualification check_fc88c3d63b66_28 e = .yes :=
  review_iff check_fc88c3d63b66_28 e
example : tests check_fc88c3d63b66_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十二条（节选）　交通运输、邮政、公安、应急管理等部门应当严格按照谁主管谁负责、谁审批谁负责的原则，落实行业主管部门的监管责任，督促物流寄递企业落实主体责任，加强管控措施检查，依法打击利用物流寄递渠道进行的各种违法犯罪活动。
明示主体的整句履行义务
-/
def check_3daff42bd4b6_22 : Rule :=
  ⟨"交通运输、邮政、公安、应急管理等部门", "交通运输、邮政、公安、应急管理等部门", "", "严格按照谁主管谁负责、谁审批谁负责的原则，落实行业主管部门的监管责任，督促物流寄递企业落实主体责任，加强管控措施检查，依法打击利用物流寄递渠道进行的各种违法犯罪活动", .duty⟩
theorem rule_3daff42bd4b6_22 (e : Evidence) :
    review check_3daff42bd4b6_22 e = outcome check_3daff42bd4b6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_22.context = .yes ∧ e.party check_3daff42bd4b6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_22.action = .yes ∧ qualification check_3daff42bd4b6_22 e = .yes :=
  review_iff check_3daff42bd4b6_22 e
example : tests check_3daff42bd4b6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十七条（节选）　各级人民政府应当建立健全社会治安和公共安全隐患常态化排查整治机制，对社会治安和公共安全问题高发区域、重点行业、领域开展综合治理，对突出问题开展专项治理。
明示主体的整句履行义务
-/
def check_3daff42bd4b6_27 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "建立健全社会治安和公共安全隐患常态化排查整治机制，对社会治安和公共安全问题高发区域、重点行业、领域开展综合治理，对突出问题开展专项治理", .duty⟩
theorem rule_3daff42bd4b6_27 (e : Evidence) :
    review check_3daff42bd4b6_27 e = outcome check_3daff42bd4b6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_27.context = .yes ∧ e.party check_3daff42bd4b6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_27.action = .yes ∧ qualification check_3daff42bd4b6_27 e = .yes :=
  review_iff check_3daff42bd4b6_27 e
example : tests check_3daff42bd4b6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十六条（节选）　各级人民政府应当组织、动员、鼓励和支持企业事业单位、社会组织、志愿者等社会力量依法参与平安建设工作，形成共建共治共享的社会治理格局。
明示主体的整句履行义务
-/
def check_3daff42bd4b6_36 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织、动员、鼓励和支持企业事业单位、社会组织、志愿者等社会力量依法参与平安建设工作，形成共建共治共享的社会治理格局", .duty⟩
theorem rule_3daff42bd4b6_36 (e : Evidence) :
    review check_3daff42bd4b6_36 e = outcome check_3daff42bd4b6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_36.context = .yes ∧ e.party check_3daff42bd4b6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_36.action = .yes ∧ qualification check_3daff42bd4b6_36 e = .yes :=
  review_iff check_3daff42bd4b6_36 e
example : tests check_3daff42bd4b6_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十九条（节选）　各级人民政府应当通过深入开展双联户创建活动，组织动员群众参与平安建设，促进联户平安稳定、联户团结和谐，壮大群防群治队伍。
明示主体的整句履行义务
-/
def check_3daff42bd4b6_39 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "通过深入开展双联户创建活动，组织动员群众参与平安建设，促进联户平安稳定、联户团结和谐，壮大群防群治队伍", .duty⟩
theorem rule_3daff42bd4b6_39 (e : Evidence) :
    review check_3daff42bd4b6_39 e = outcome check_3daff42bd4b6_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_39.context = .yes ∧ e.party check_3daff42bd4b6_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_39.action = .yes ∧ qualification check_3daff42bd4b6_39 e = .yes :=
  review_iff check_3daff42bd4b6_39 e
example : tests check_3daff42bd4b6_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十二条（节选）　县级以上人民政府及有关部门应当提高医疗、教育、养老、就业、商业、体育、旅游等领域的数字化水平，加强公共卫生、交通管理、公共安全等场景数字技术应用，推动社会治理一网统管，驱动治理模式创新。
明示主体的整句履行义务
-/
def check_2f1dadf24251_52 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "提高医疗、教育、养老、就业、商业、体育、旅游等领域的数字化水平，加强公共卫生、交通管理、公共安全等场景数字技术应用，推动社会治理一网统管，驱动治理模式创新", .duty⟩
theorem rule_2f1dadf24251_52 (e : Evidence) :
    review check_2f1dadf24251_52 e = outcome check_2f1dadf24251_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_52.context = .yes ∧ e.party check_2f1dadf24251_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_52.action = .yes ∧ qualification check_2f1dadf24251_52 e = .yes :=
  review_iff check_2f1dadf24251_52 e
example : tests check_2f1dadf24251_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十二条（节选）　县级以上人民政府公安、交通运输、文化和旅游主管部门应当在保证安全的前提下，为旅游团队车辆通行提供便利。
明示主体的整句履行义务
-/
def check_75d03c0d81c4_52 : Rule :=
  ⟨"县级以上人民政府公安、交通运输、文化和旅游主管部门", "县级以上人民政府公安、交通运输、文化和旅游主管部门", "", "在保证安全的前提下，为旅游团队车辆通行提供便利", .duty⟩
theorem rule_75d03c0d81c4_52 (e : Evidence) :
    review check_75d03c0d81c4_52 e = outcome check_75d03c0d81c4_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_52.context = .yes ∧ e.party check_75d03c0d81c4_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_52.action = .yes ∧ qualification check_75d03c0d81c4_52 e = .yes :=
  review_iff check_75d03c0d81c4_52 e
example : tests check_75d03c0d81c4_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十条（节选）　网信、公安、教育、文化和旅游、新闻出版、广播电视等部门应当做好未成年人网络保护工作的宣传教育、监督检查，为未成年人提供安全、健康的网络环境。
明示主体的整句履行义务
-/
def check_5206f77c34a1_30 : Rule :=
  ⟨"网信、公安、教育、文化和旅游、新闻出版、广播电视等部门", "网信、公安、教育、文化和旅游、新闻出版、广播电视等部门", "", "做好未成年人网络保护工作的宣传教育、监督检查，为未成年人提供安全、健康的网络环境", .duty⟩
theorem rule_5206f77c34a1_30 (e : Evidence) :
    review check_5206f77c34a1_30 e = outcome check_5206f77c34a1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_30.context = .yes ∧ e.party check_5206f77c34a1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_30.action = .yes ∧ qualification check_5206f77c34a1_30 e = .yes :=
  review_iff check_5206f77c34a1_30 e
example : tests check_5206f77c34a1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十条（节选）　公安交通管理部门应当加强安全管理和监督检查，在车流量较大的学校门前道路设置车辆缓行减速带、人行横道线，并在未成年学生上下学高峰期集中通过道路时，安排专人指挥疏导。
明示主体的整句履行义务
-/
def check_5206f77c34a1_40 : Rule :=
  ⟨"公安交通管理部门", "公安交通管理部门", "", "加强安全管理和监督检查，在车流量较大的学校门前道路设置车辆缓行减速带、人行横道线，并在未成年学生上下学高峰期集中通过道路时，安排专人指挥疏导", .duty⟩
theorem rule_5206f77c34a1_40 (e : Evidence) :
    review check_5206f77c34a1_40 e = outcome check_5206f77c34a1_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_40.context = .yes ∧ e.party check_5206f77c34a1_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_40.action = .yes ∧ qualification check_5206f77c34a1_40 e = .yes :=
  review_iff check_5206f77c34a1_40 e
example : tests check_5206f77c34a1_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当建立未成年人保护司法协调制度，健全完善工作联动机制，加强在工作评价标准、法律援助、社会调查、讯问（询问）未成年人同步录音录像、逮捕必要性证据收集与移送、分案起诉、观护帮教、犯罪记录封存等需要配合的制度机制上相互衔接。
明示主体的整句履行义务
-/
def check_5206f77c34a1_48 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "建立未成年人保护司法协调制度，健全完善工作联动机制，加强在工作评价标准、法律援助、社会调查、讯问（询问）未成年人同步录音录像、逮捕必要性证据收集与移送、分案起诉、观护帮教、犯罪记录封存等需要配合的制度机制上相互衔接", .duty⟩
theorem rule_5206f77c34a1_48 (e : Evidence) :
    review check_5206f77c34a1_48 e = outcome check_5206f77c34a1_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_48.context = .yes ∧ e.party check_5206f77c34a1_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_48.action = .yes ∧ qualification check_5206f77c34a1_48 e = .yes :=
  review_iff check_5206f77c34a1_48 e
example : tests check_5206f77c34a1_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当加强标准化人才的培养。
明示主体的整句履行义务
-/
def check_6faa9a96f8e2_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加强标准化人才的培养", .duty⟩
theorem rule_6faa9a96f8e2_6 (e : Evidence) :
    review check_6faa9a96f8e2_6 e = outcome check_6faa9a96f8e2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_6.context = .yes ∧ e.party check_6faa9a96f8e2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_6.action = .yes ∧ qualification check_6faa9a96f8e2_6 e = .yes :=
  review_iff check_6faa9a96f8e2_6 e
example : tests check_6faa9a96f8e2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十六条（节选）　各级人民法院、人民检察院、公安机关、国家安全机关应当依法保障公民的合法权益，依法严厉打击利用民族宗教问题分裂国家、破坏民族团结、破坏社会稳定的违法犯罪行为，坚持暴恐的问题用法治的方式去解决，为民族团结进步事业提供司法保障。
明示主体的整句履行义务
-/
def check_8a20a2d4bd7c_16 : Rule :=
  ⟨"各级人民法院、人民检察院、公安机关、国家安全机关", "各级人民法院、人民检察院、公安机关、国家安全机关", "", "依法保障公民的合法权益，依法严厉打击利用民族宗教问题分裂国家、破坏民族团结、破坏社会稳定的违法犯罪行为，坚持暴恐的问题用法治的方式去解决，为民族团结进步事业提供司法保障", .duty⟩
theorem rule_8a20a2d4bd7c_16 (e : Evidence) :
    review check_8a20a2d4bd7c_16 e = outcome check_8a20a2d4bd7c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_16.context = .yes ∧ e.party check_8a20a2d4bd7c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_16.action = .yes ∧ qualification check_8a20a2d4bd7c_16 e = .yes :=
  review_iff check_8a20a2d4bd7c_16 e
example : tests check_8a20a2d4bd7c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十四条（节选）　县级以上人民政府、有关部门应当根据本行政区域气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本地区和本部门气象灾害应急预案，向社会公布，并报上一级人民政府、有关部门备案。
明示主体的整句履行义务
-/
def check_be94c747ad50_14 : Rule :=
  ⟨"县级以上人民政府、有关部门", "县级以上人民政府、有关部门", "", "根据本行政区域气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本地区和本部门气象灾害应急预案，向社会公布，并报上一级人民政府、有关部门备案", .duty⟩
theorem rule_be94c747ad50_14 (e : Evidence) :
    review check_be94c747ad50_14 e = outcome check_be94c747ad50_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_14.context = .yes ∧ e.party check_be94c747ad50_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_14.action = .yes ∧ qualification check_be94c747ad50_14 e = .yes :=
  review_iff check_be94c747ad50_14 e
example : tests check_be94c747ad50_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十条（节选）　县级以上人民政府、有关部门应当建立完善农牧区气象灾害预报预警信息传递机制，加强气象灾害预报预警信息接收终端建设，通过互联网、手机客户端、手机短信、广播、高音喇叭等方式，及时传递气象灾害预报预警信息。
明示主体的整句履行义务
-/
def check_be94c747ad50_30 : Rule :=
  ⟨"县级以上人民政府、有关部门", "县级以上人民政府、有关部门", "", "建立完善农牧区气象灾害预报预警信息传递机制，加强气象灾害预报预警信息接收终端建设，通过互联网、手机客户端、手机短信、广播、高音喇叭等方式，及时传递气象灾害预报预警信息", .duty⟩
theorem rule_be94c747ad50_30 (e : Evidence) :
    review check_be94c747ad50_30 e = outcome check_be94c747ad50_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_30.context = .yes ∧ e.party check_be94c747ad50_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_30.action = .yes ∧ qualification check_be94c747ad50_30 e = .yes :=
  review_iff check_be94c747ad50_30 e
example : tests check_be94c747ad50_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十七条（节选）　县级以上人民政府应当在重大灾害性天气结束后，组织气象等相关部门从预报预警、应急响应和救援保障等方面总结经验，制定改进措施。
明示主体的整句履行义务
-/
def check_be94c747ad50_37 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "在重大灾害性天气结束后，组织气象等相关部门从预报预警、应急响应和救援保障等方面总结经验，制定改进措施", .duty⟩
theorem rule_be94c747ad50_37 (e : Evidence) :
    review check_be94c747ad50_37 e = outcome check_be94c747ad50_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_37.context = .yes ∧ e.party check_be94c747ad50_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_37.action = .yes ∧ qualification check_be94c747ad50_37 e = .yes :=
  review_iff check_be94c747ad50_37 e
example : tests check_be94c747ad50_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十一条（节选）　公安、民政、人力资源和社会保障、信访等部门应当开展对流动人口、灵活就业人员、失业人员、农村留守人员和外来务工人员、信访人员的法治宣传教育，引导其遵纪守法，依法维护自身合法权益。
明示主体的整句履行义务
-/
def check_ac328a986f09_21 : Rule :=
  ⟨"公安、民政、人力资源和社会保障、信访等部门", "公安、民政、人力资源和社会保障、信访等部门", "", "开展对流动人口、灵活就业人员、失业人员、农村留守人员和外来务工人员、信访人员的法治宣传教育，引导其遵纪守法，依法维护自身合法权益", .duty⟩
theorem rule_ac328a986f09_21 (e : Evidence) :
    review check_ac328a986f09_21 e = outcome check_ac328a986f09_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac328a986f09_21.context = .yes ∧ e.party check_ac328a986f09_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac328a986f09_21.action = .yes ∧ qualification check_ac328a986f09_21 e = .yes :=
  review_iff check_ac328a986f09_21 e
example : tests check_ac328a986f09_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十五条（节选）　教育行政主管部门、学校及其他教育机构应当将消防知识纳入教育教学内容，普及消防常识。
明示主体的整句履行义务
-/
def check_a2e0db76f97d_15 : Rule :=
  ⟨"教育行政主管部门、学校及其他教育机构", "教育行政主管部门、学校及其他教育机构", "", "将消防知识纳入教育教学内容，普及消防常识", .duty⟩
theorem rule_a2e0db76f97d_15 (e : Evidence) :
    review check_a2e0db76f97d_15 e = outcome check_a2e0db76f97d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_15.context = .yes ∧ e.party check_a2e0db76f97d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_15.action = .yes ∧ qualification check_a2e0db76f97d_15 e = .yes :=
  review_iff check_a2e0db76f97d_15 e
example : tests check_a2e0db76f97d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十二条（节选）　县级以上人民政府应当组织发展改革、财政、住房和城乡建设、自然资源、通信、市政供水、应急管理等主管部门以及消防救援机构编制、公布并实施消防规划。
明示主体的整句履行义务
-/
def check_a2e0db76f97d_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织发展改革、财政、住房和城乡建设、自然资源、通信、市政供水、应急管理等主管部门以及消防救援机构编制、公布并实施消防规划", .duty⟩
theorem rule_a2e0db76f97d_22 (e : Evidence) :
    review check_a2e0db76f97d_22 e = outcome check_a2e0db76f97d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_22.context = .yes ∧ e.party check_a2e0db76f97d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_22.action = .yes ∧ qualification check_a2e0db76f97d_22 e = .yes :=
  review_iff check_a2e0db76f97d_22 e
example : tests check_a2e0db76f97d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十条（节选）　县级以上人民政府应当按照国家规定建立国家综合性消防救援队、专职消防队。
明示主体的整句履行义务
-/
def check_a2e0db76f97d_50 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照国家规定建立国家综合性消防救援队、专职消防队", .duty⟩
theorem rule_a2e0db76f97d_50 (e : Evidence) :
    review check_a2e0db76f97d_50 e = outcome check_a2e0db76f97d_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_50.context = .yes ∧ e.party check_a2e0db76f97d_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_50.action = .yes ∧ qualification check_a2e0db76f97d_50 e = .yes :=
  review_iff check_a2e0db76f97d_50 e
example : tests check_a2e0db76f97d_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十七条（节选）　各级人民政府应当根据本地消防工作的需要招用合同制消防员、消防文员。
明示主体的整句履行义务
-/
def check_a2e0db76f97d_57 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "根据本地消防工作的需要招用合同制消防员、消防文员", .duty⟩
theorem rule_a2e0db76f97d_57 (e : Evidence) :
    review check_a2e0db76f97d_57 e = outcome check_a2e0db76f97d_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_57.context = .yes ∧ e.party check_a2e0db76f97d_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_57.action = .yes ∧ qualification check_a2e0db76f97d_57 e = .yes :=
  review_iff check_a2e0db76f97d_57 e
example : tests check_a2e0db76f97d_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十八条（节选）　各级人民政府应当将爱国卫生工作融入基层治理，建立常态化与应急相结合的工作机制。
明示主体的整句履行义务
-/
def check_a50b22545b23_38 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "将爱国卫生工作融入基层治理，建立常态化与应急相结合的工作机制", .duty⟩
theorem rule_a50b22545b23_38 (e : Evidence) :
    review check_a50b22545b23_38 e = outcome check_a50b22545b23_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_38.context = .yes ∧ e.party check_a50b22545b23_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_38.action = .yes ∧ qualification check_a50b22545b23_38 e = .yes :=
  review_iff check_a50b22545b23_38 e
example : tests check_a50b22545b23_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十二条（节选）　县级以上人民政府及其环境保护主管部门应当编制突发环境事件应急预案并向社会公开。
明示主体的整句履行义务
-/
def check_b58c4cce1097_52 : Rule :=
  ⟨"县级以上人民政府及其环境保护主管部门", "县级以上人民政府及其环境保护主管部门", "", "编制突发环境事件应急预案并向社会公开", .duty⟩
theorem rule_b58c4cce1097_52 (e : Evidence) :
    review check_b58c4cce1097_52 e = outcome check_b58c4cce1097_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_52.context = .yes ∧ e.party check_b58c4cce1097_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_52.action = .yes ∧ qualification check_b58c4cce1097_52 e = .yes :=
  review_iff check_b58c4cce1097_52 e
example : tests check_b58c4cce1097_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十三条（节选）　企业事业单位应当依法制定突发环境事件应急预案，报环境保护主管部门和其他相关部门备案，并定期进行演练。
明示主体的整句履行义务
-/
def check_b58c4cce1097_53 : Rule :=
  ⟨"企业事业单位", "企业事业单位", "", "依法制定突发环境事件应急预案，报环境保护主管部门和其他相关部门备案，并定期进行演练", .duty⟩
theorem rule_b58c4cce1097_53 (e : Evidence) :
    review check_b58c4cce1097_53 e = outcome check_b58c4cce1097_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_53.context = .yes ∧ e.party check_b58c4cce1097_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_53.action = .yes ∧ qualification check_b58c4cce1097_53 e = .yes :=
  review_iff check_b58c4cce1097_53 e
example : tests check_b58c4cce1097_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四条（节选）　县级以上人民政府应当加强对畜禽屠宰监督管理工作的领导，加强执法队伍和设施建设，将畜禽屠宰监督管理所需经费纳入本级预算，并协调、解决畜禽屠宰监督管理工作中的重大事项。
明示主体的整句履行义务
-/
def check_fa1568400a61_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对畜禽屠宰监督管理工作的领导，加强执法队伍和设施建设，将畜禽屠宰监督管理所需经费纳入本级预算，并协调、解决畜禽屠宰监督管理工作中的重大事项", .duty⟩
theorem rule_fa1568400a61_4 (e : Evidence) :
    review check_fa1568400a61_4 e = outcome check_fa1568400a61_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1568400a61_4.context = .yes ∧ e.party check_fa1568400a61_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1568400a61_4.action = .yes ∧ qualification check_fa1568400a61_4 e = .yes :=
  review_iff check_fa1568400a61_4 e
example : tests check_fa1568400a61_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十五条（节选）　自治区人民政府应当建立健全粮食作物种子储备制度，落实制种相关政策，加强粮食作物种子生产基地和服务体系建设，扶持良种的培育、生产、更新和推广使用，强化种子市场监管，提升供种保障能力。
明示主体的整句履行义务
-/
def check_66cf3fe83bc4_15 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立健全粮食作物种子储备制度，落实制种相关政策，加强粮食作物种子生产基地和服务体系建设，扶持良种的培育、生产、更新和推广使用，强化种子市场监管，提升供种保障能力", .duty⟩
theorem rule_66cf3fe83bc4_15 (e : Evidence) :
    review check_66cf3fe83bc4_15 e = outcome check_66cf3fe83bc4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_15.context = .yes ∧ e.party check_66cf3fe83bc4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_15.action = .yes ∧ qualification check_66cf3fe83bc4_15 e = .yes :=
  review_iff check_66cf3fe83bc4_15 e
example : tests check_66cf3fe83bc4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十七条（节选）　县级以上人民政府应当建立统一领导、属地为主、分级负责的粮食应急管理机制，制定本行政区域内粮食应急预案，组织协调本行政区域内粮食应急工作。
明示主体的整句履行义务
-/
def check_66cf3fe83bc4_47 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立统一领导、属地为主、分级负责的粮食应急管理机制，制定本行政区域内粮食应急预案，组织协调本行政区域内粮食应急工作", .duty⟩
theorem rule_66cf3fe83bc4_47 (e : Evidence) :
    review check_66cf3fe83bc4_47 e = outcome check_66cf3fe83bc4_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_47.context = .yes ∧ e.party check_66cf3fe83bc4_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_47.action = .yes ∧ qualification check_66cf3fe83bc4_47 e = .yes :=
  review_iff check_66cf3fe83bc4_47 e
example : tests check_66cf3fe83bc4_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十条（节选）　县级以上人民政府应当采取措施，确保当地具备与口粮供应相匹配的粮食应急保障能力。
明示主体的整句履行义务
-/
def check_66cf3fe83bc4_50 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施，确保当地具备与口粮供应相匹配的粮食应急保障能力", .duty⟩
theorem rule_66cf3fe83bc4_50 (e : Evidence) :
    review check_66cf3fe83bc4_50 e = outcome check_66cf3fe83bc4_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_50.context = .yes ∧ e.party check_66cf3fe83bc4_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_50.action = .yes ∧ qualification check_66cf3fe83bc4_50 e = .yes :=
  review_iff check_66cf3fe83bc4_50 e
example : tests check_66cf3fe83bc4_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十六条（节选）　县级以上宣传、网信、公安、民政、文化和旅游、市场监督管理、广播电视等部门应当加强网络诚信建设，推动发展网络公益事业，实施网络公益工程，运用互联网广泛传播公益理念，开展网络文明志愿服务和网络公益活动。
明示主体的整句履行义务
-/
def check_d5b18d4c8fee_16 : Rule :=
  ⟨"县级以上宣传、网信、公安、民政、文化和旅游、市场监督管理、广播电视等部门", "县级以上宣传、网信、公安、民政、文化和旅游、市场监督管理、广播电视等部门", "", "加强网络诚信建设，推动发展网络公益事业，实施网络公益工程，运用互联网广泛传播公益理念，开展网络文明志愿服务和网络公益活动", .duty⟩
theorem rule_d5b18d4c8fee_16 (e : Evidence) :
    review check_d5b18d4c8fee_16 e = outcome check_d5b18d4c8fee_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5b18d4c8fee_16.context = .yes ∧ e.party check_d5b18d4c8fee_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5b18d4c8fee_16.action = .yes ∧ qualification check_d5b18d4c8fee_16 e = .yes :=
  review_iff check_d5b18d4c8fee_16 e
example : tests check_d5b18d4c8fee_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十三条（节选）　县级以上人民政府应当构建包括健康教育、预防保健、疾病诊治、康复护理、长期照护、安宁疗护等老年健康服务体系，提高老年人健康水平。
明示主体的整句履行义务
-/
def check_5483536fd485_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "构建包括健康教育、预防保健、疾病诊治、康复护理、长期照护、安宁疗护等老年健康服务体系，提高老年人健康水平", .duty⟩
theorem rule_5483536fd485_33 (e : Evidence) :
    review check_5483536fd485_33 e = outcome check_5483536fd485_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_33.context = .yes ∧ e.party check_5483536fd485_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_33.action = .yes ∧ qualification check_5483536fd485_33 e = .yes :=
  review_iff check_5483536fd485_33 e
example : tests check_5483536fd485_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第五条（节选）　县级以上人民政府应当加强对辅警工作的组织领导，将辅警队伍建设纳入本地国民经济和社会发展规划，科学配置辅警规模，强化监督检查，落实保障措施。
明示主体的整句履行义务
-/
def check_9287342dd5f6_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对辅警工作的组织领导，将辅警队伍建设纳入本地国民经济和社会发展规划，科学配置辅警规模，强化监督检查，落实保障措施", .duty⟩
theorem rule_9287342dd5f6_5 (e : Evidence) :
    review check_9287342dd5f6_5 e = outcome check_9287342dd5f6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_5.context = .yes ∧ e.party check_9287342dd5f6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_5.action = .yes ∧ qualification check_9287342dd5f6_5 e = .yes :=
  review_iff check_9287342dd5f6_5 e
example : tests check_9287342dd5f6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第九条（节选）　自治区人民政府公安机关应当会同同级机构编制、财政、人力资源和社会保障等部门研究制定公安机关辅警用人额度管理办法，报自治区人民政府批准后实施。
明示主体的整句履行义务
-/
def check_9287342dd5f6_9 : Rule :=
  ⟨"自治区人民政府公安机关", "自治区人民政府公安机关", "", "会同同级机构编制、财政、人力资源和社会保障等部门研究制定公安机关辅警用人额度管理办法，报自治区人民政府批准后实施", .duty⟩
theorem rule_9287342dd5f6_9 (e : Evidence) :
    review check_9287342dd5f6_9 e = outcome check_9287342dd5f6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_9.context = .yes ∧ e.party check_9287342dd5f6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_9.action = .yes ∧ qualification check_9287342dd5f6_9 e = .yes :=
  review_iff check_9287342dd5f6_9 e
example : tests check_9287342dd5f6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十五条（节选）　县级以上人民政府应当参照当地上年度在岗职工平均工资、城镇居民人均可支配收入、基本养老保险缴费基数等，合理确定辅警薪酬标准。
明示主体的整句履行义务
-/
def check_9287342dd5f6_25 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "参照当地上年度在岗职工平均工资、城镇居民人均可支配收入、基本养老保险缴费基数等，合理确定辅警薪酬标准", .duty⟩
theorem rule_9287342dd5f6_25 (e : Evidence) :
    review check_9287342dd5f6_25 e = outcome check_9287342dd5f6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_25.context = .yes ∧ e.party check_9287342dd5f6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_25.action = .yes ∧ qualification check_9287342dd5f6_25 e = .yes :=
  review_iff check_9287342dd5f6_25 e
example : tests check_9287342dd5f6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十七条（节选）　县级以上人民政府公安机关应当定期组织辅警参加健康检查，并建立健康档案。
明示主体的整句履行义务
-/
def check_9287342dd5f6_27 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "定期组织辅警参加健康检查，并建立健康档案", .duty⟩
theorem rule_9287342dd5f6_27 (e : Evidence) :
    review check_9287342dd5f6_27 e = outcome check_9287342dd5f6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_27.context = .yes ∧ e.party check_9287342dd5f6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_27.action = .yes ∧ qualification check_9287342dd5f6_27 e = .yes :=
  review_iff check_9287342dd5f6_27 e
example : tests check_9287342dd5f6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十二条（节选）　县级以上人民政府公安机关应当按照谁使用、谁管理、谁负责的原则，落实管理责任，建立健全严格的责任追究和问责机制。
明示主体的整句履行义务
-/
def check_9287342dd5f6_32 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "按照谁使用、谁管理、谁负责的原则，落实管理责任，建立健全严格的责任追究和问责机制", .duty⟩
theorem rule_9287342dd5f6_32 (e : Evidence) :
    review check_9287342dd5f6_32 e = outcome check_9287342dd5f6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_32.context = .yes ∧ e.party check_9287342dd5f6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_32.action = .yes ∧ qualification check_9287342dd5f6_32 e = .yes :=
  review_iff check_9287342dd5f6_32 e
example : tests check_9287342dd5f6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十三条（节选）　县级以上人民政府公安机关应当加强辅警工作信息化、智能化建设，优化工作岗位和流程，提高辅警依法履职能力和效率。
明示主体的整句履行义务
-/
def check_9287342dd5f6_33 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "加强辅警工作信息化、智能化建设，优化工作岗位和流程，提高辅警依法履职能力和效率", .duty⟩
theorem rule_9287342dd5f6_33 (e : Evidence) :
    review check_9287342dd5f6_33 e = outcome check_9287342dd5f6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_33.context = .yes ∧ e.party check_9287342dd5f6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_33.action = .yes ∧ qualification check_9287342dd5f6_33 e = .yes :=
  review_iff check_9287342dd5f6_33 e
example : tests check_9287342dd5f6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十条（节选）　县级以上人民政府公安机关应当建立人民警察带领辅警履行职责管理机制，确定带辅人民警察的监督管理责任。
明示主体的整句履行义务
-/
def check_9287342dd5f6_40 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "建立人民警察带领辅警履行职责管理机制，确定带辅人民警察的监督管理责任", .duty⟩
theorem rule_9287342dd5f6_40 (e : Evidence) :
    review check_9287342dd5f6_40 e = outcome check_9287342dd5f6_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_40.context = .yes ∧ e.party check_9287342dd5f6_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_40.action = .yes ∧ qualification check_9287342dd5f6_40 e = .yes :=
  review_iff check_9287342dd5f6_40 e
example : tests check_9287342dd5f6_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十二条（节选）　县级以上人民政府公安机关应当建立健全督察和责任追究制度，对辅警履行职责和遵纪守法的情况进行监督。
明示主体的整句履行义务
-/
def check_9287342dd5f6_42 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "建立健全督察和责任追究制度，对辅警履行职责和遵纪守法的情况进行监督", .duty⟩
theorem rule_9287342dd5f6_42 (e : Evidence) :
    review check_9287342dd5f6_42 e = outcome check_9287342dd5f6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_42.context = .yes ∧ e.party check_9287342dd5f6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_42.action = .yes ∧ qualification check_9287342dd5f6_42 e = .yes :=
  review_iff check_9287342dd5f6_42 e
example : tests check_9287342dd5f6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十六条（节选）　铁路沿线县级以上人民政府应当将铁路突发事件应对工作纳入本级人民政府突发事件应急预案，并与铁路运输企业建立铁路沿线突发事件监测、预警、应急响应等机制，加强信息沟通和资源共享，提高突发事件应对能力。
明示主体的整句履行义务
-/
def check_4dbc59060259_36 : Rule :=
  ⟨"铁路沿线县级以上人民政府", "铁路沿线县级以上人民政府", "", "将铁路突发事件应对工作纳入本级人民政府突发事件应急预案，并与铁路运输企业建立铁路沿线突发事件监测、预警、应急响应等机制，加强信息沟通和资源共享，提高突发事件应对能力", .duty⟩
theorem rule_4dbc59060259_36 (e : Evidence) :
    review check_4dbc59060259_36 e = outcome check_4dbc59060259_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_36.context = .yes ∧ e.party check_4dbc59060259_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_36.action = .yes ∧ qualification check_4dbc59060259_36 e = .yes :=
  review_iff check_4dbc59060259_36 e
example : tests check_4dbc59060259_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十九条（节选）　人民检察院、铁路运输企业应当建立健全预防和整治铁路外部环境安全隐患长效工作机制。
明示主体的整句履行义务
-/
def check_4dbc59060259_39 : Rule :=
  ⟨"人民检察院、铁路运输企业", "人民检察院、铁路运输企业", "", "建立健全预防和整治铁路外部环境安全隐患长效工作机制", .duty⟩
theorem rule_4dbc59060259_39 (e : Evidence) :
    review check_4dbc59060259_39 e = outcome check_4dbc59060259_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_39.context = .yes ∧ e.party check_4dbc59060259_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_39.action = .yes ∧ qualification check_4dbc59060259_39 e = .yes :=
  review_iff check_4dbc59060259_39 e
example : tests check_4dbc59060259_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十三条（节选）　县级以上人民政府应当组织教育、公安、司法行政、人民检察院、人民法院等有关部门和单位建立预防未成年人犯罪工作信息共享机制，推动预防未成年人犯罪工作信息化建设。
明示主体的整句履行义务
-/
def check_6ebf0ceac28a_13 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织教育、公安、司法行政、人民检察院、人民法院等有关部门和单位建立预防未成年人犯罪工作信息共享机制，推动预防未成年人犯罪工作信息化建设", .duty⟩
theorem rule_6ebf0ceac28a_13 (e : Evidence) :
    review check_6ebf0ceac28a_13 e = outcome check_6ebf0ceac28a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_13.context = .yes ∧ e.party check_6ebf0ceac28a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_13.action = .yes ∧ qualification check_6ebf0ceac28a_13 e = .yes :=
  review_iff check_6ebf0ceac28a_13 e
example : tests check_6ebf0ceac28a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十四条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当由专门机构或者经过专业培训、熟悉未成年人身心特点的专门人员负责预防未成年人犯罪工作，建立健全办理未成年人案件人才储备和培养机制。
明示主体的整句履行义务
-/
def check_6ebf0ceac28a_14 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门", "公安机关、人民检察院、人民法院、司法行政部门", "", "由专门机构或者经过专业培训、熟悉未成年人身心特点的专门人员负责预防未成年人犯罪工作，建立健全办理未成年人案件人才储备和培养机制", .duty⟩
theorem rule_6ebf0ceac28a_14 (e : Evidence) :
    review check_6ebf0ceac28a_14 e = outcome check_6ebf0ceac28a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_14.context = .yes ∧ e.party check_6ebf0ceac28a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_14.action = .yes ∧ qualification check_6ebf0ceac28a_14 e = .yes :=
  review_iff check_6ebf0ceac28a_14 e
example : tests check_6ebf0ceac28a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十三条（节选）　教育行政部门应当会同公安机关、人民检察院、人民法院、司法行政部门完善法治副校长聘任、管理和考核制度，建立法治副校长人员库，做到中小学校、职业学校法治副校长全覆盖。
明示主体的整句履行义务
-/
def check_6ebf0ceac28a_23 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "会同公安机关、人民检察院、人民法院、司法行政部门完善法治副校长聘任、管理和考核制度，建立法治副校长人员库，做到中小学校、职业学校法治副校长全覆盖", .duty⟩
theorem rule_6ebf0ceac28a_23 (e : Evidence) :
    review check_6ebf0ceac28a_23 e = outcome check_6ebf0ceac28a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_23.context = .yes ∧ e.party check_6ebf0ceac28a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_23.action = .yes ∧ qualification check_6ebf0ceac28a_23 e = .yes :=
  review_iff check_6ebf0ceac28a_23 e
example : tests check_6ebf0ceac28a_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十一条（节选）　县级以上人民政府及有关部门应当支持观护基地建设，鼓励企业事业单位、社会组织、专业服务机构接受公安机关、人民检察院、人民法院等单位的委托，对涉案未成年人开展社会观护，在适当场所对未成年人进行考察、教育、安抚和改造。
明示主体的整句履行义务
-/
def check_6ebf0ceac28a_41 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "支持观护基地建设，鼓励企业事业单位、社会组织、专业服务机构接受公安机关、人民检察院、人民法院等单位的委托，对涉案未成年人开展社会观护，在适当场所对未成年人进行考察、教育、安抚和改造", .duty⟩
theorem rule_6ebf0ceac28a_41 (e : Evidence) :
    review check_6ebf0ceac28a_41 e = outcome check_6ebf0ceac28a_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_41.context = .yes ∧ e.party check_6ebf0ceac28a_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_41.action = .yes ∧ qualification check_6ebf0ceac28a_41 e = .yes :=
  review_iff check_6ebf0ceac28a_41 e
example : tests check_6ebf0ceac28a_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十二条（节选）　公安机关交通管理部门、高速公路管理机构、自治区交通运输综合行政执法机构应当按照各自职责，加强对高速公路养护作业施工现场和交通组织情况的监督管理。
明示主体的整句履行义务
-/
def check_da3c012ad40b_22 : Rule :=
  ⟨"公安机关交通管理部门、高速公路管理机构、自治区交通运输综合行政执法机构", "公安机关交通管理部门、高速公路管理机构、自治区交通运输综合行政执法机构", "", "按照各自职责，加强对高速公路养护作业施工现场和交通组织情况的监督管理", .duty⟩
theorem rule_da3c012ad40b_22 (e : Evidence) :
    review check_da3c012ad40b_22 e = outcome check_da3c012ad40b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_22.context = .yes ∧ e.party check_da3c012ad40b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_22.action = .yes ∧ qualification check_da3c012ad40b_22 e = .yes :=
  review_iff check_da3c012ad40b_22 e
example : tests check_da3c012ad40b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
