import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第三十六条（节选）　卫生健康、生态环境、环境卫生、交通运输等主管部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_d09ea93f6dae_36 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、环境卫生、交通运输等主管部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_d09ea93f6dae_36 (e : Evidence) :
    review check_d09ea93f6dae_36 e = outcome check_d09ea93f6dae_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_36.context = .yes ∧ e.party check_d09ea93f6dae_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_36.action = .yes ∧ qualification check_d09ea93f6dae_36 e = .yes :=
  review_iff check_d09ea93f6dae_36 e
example : tests check_d09ea93f6dae_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第四十一条（节选）　城镇饮用水水源水污染事故发生后，履行统一领导职责或者负责组织处置突发事件的人民政府应当针对其性质、特点和危害程度，立即组织有关部门，调动应急救援队伍和社会力量，依照有关法律、法规的规定采取应急处置措施。
同一主体整组行为的履行义务
-/
def check_38d11e89674b_41 : Rule :=
  ⟨"城镇饮用水水源水污染事故发生后", "履行统一领导职责或者负责组织处置突发事件的人民政府", "", "针对其性质、特点和危害程度，立即组织有关部门，调动应急救援队伍和社会力量，依照有关法律、法规的规定采取应急处置措施", .duty⟩
theorem rule_38d11e89674b_41 (e : Evidence) :
    review check_38d11e89674b_41 e = outcome check_38d11e89674b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_38d11e89674b_41.context = .yes ∧ e.party check_38d11e89674b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38d11e89674b_41.action = .yes ∧ qualification check_38d11e89674b_41 e = .yes :=
  review_iff check_38d11e89674b_41 e
example : tests check_38d11e89674b_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当针对不同年龄阶段未成年人的身心发展特点，对其进行理想信念、社会责任、道德情操、法治意识、科学知识、创新探索、身心健康、生命安全、勤俭节约等方面的教育，塑造未成年人优良品德，培养未成年人良好习惯，促进未成年人健康成长、全面发展。
同一主体整组行为的履行义务
-/
def check_2c2c9f7ed72f_9 : Rule :=
  ⟨"本条适用范围与共同条件", "未成年人的父母或者其他监护人", "", "针对不同年龄阶段未成年人的身心发展特点，对其进行理想信念、社会责任、道德情操、法治意识、科学知识、创新探索、身心健康、生命安全、勤俭节约等方面的教育，塑造未成年人优良品德，培养未成年人良好习惯，促进未成年人健康成长、全面发展", .duty⟩
theorem rule_2c2c9f7ed72f_9 (e : Evidence) :
    review check_2c2c9f7ed72f_9 e = outcome check_2c2c9f7ed72f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c2c9f7ed72f_9.context = .yes ∧ e.party check_2c2c9f7ed72f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c2c9f7ed72f_9.action = .yes ∧ qualification check_2c2c9f7ed72f_9 e = .yes :=
  review_iff check_2c2c9f7ed72f_9 e
example : tests check_2c2c9f7ed72f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十三条（节选）　提供屠宰服务的经营者应当在划定的活禽屠宰区域内进行屠宰。
同一主体整组行为的履行义务
-/
def check_4345d502c9a6_33 : Rule :=
  ⟨"本条适用范围与共同条件", "提供屠宰服务的经营者", "", "在划定的活禽屠宰区域内进行屠宰", .duty⟩
theorem rule_4345d502c9a6_33 (e : Evidence) :
    review check_4345d502c9a6_33 e = outcome check_4345d502c9a6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4345d502c9a6_33.context = .yes ∧ e.party check_4345d502c9a6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4345d502c9a6_33.action = .yes ∧ qualification check_4345d502c9a6_33 e = .yes :=
  review_iff check_4345d502c9a6_33 e
example : tests check_4345d502c9a6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第四条（节选）　禁毒委员会其他成员单位应当按照各自职责，做好禁毒相关工作。
同一主体整组行为的履行义务
-/
def check_d544f69c1a05_4 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会其他成员单位", "", "按照各自职责，做好禁毒相关工作", .duty⟩
theorem rule_d544f69c1a05_4 (e : Evidence) :
    review check_d544f69c1a05_4 e = outcome check_d544f69c1a05_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d544f69c1a05_4.context = .yes ∧ e.party check_d544f69c1a05_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d544f69c1a05_4.action = .yes ∧ qualification check_d544f69c1a05_4 e = .yes :=
  review_iff check_d544f69c1a05_4 e
example : tests check_d544f69c1a05_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十五条（节选）　县级以上禁毒委员会办公室应当加强对社区戒毒（康复）协调指导。
同一主体整组行为的履行义务
-/
def check_d544f69c1a05_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上禁毒委员会办公室", "", "加强对社区戒毒（康复）协调指导", .duty⟩
theorem rule_d544f69c1a05_25 (e : Evidence) :
    review check_d544f69c1a05_25 e = outcome check_d544f69c1a05_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d544f69c1a05_25.context = .yes ∧ e.party check_d544f69c1a05_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d544f69c1a05_25.action = .yes ∧ qualification check_d544f69c1a05_25 e = .yes :=
  review_iff check_d544f69c1a05_25 e
example : tests check_d544f69c1a05_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第六条（节选）　省人民政府畜牧兽医主管部门应当支持企业、高等院校、科研院所等建立健全联合育种机制，开展肉牛品种培育和开发，利用先进育种技术，培育、选育优良种牛。
同一主体整组行为的履行义务
-/
def check_e6a6128832ef_6 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府畜牧兽医主管部门", "", "支持企业、高等院校、科研院所等建立健全联合育种机制，开展肉牛品种培育和开发，利用先进育种技术，培育、选育优良种牛", .duty⟩
theorem rule_e6a6128832ef_6 (e : Evidence) :
    review check_e6a6128832ef_6 e = outcome check_e6a6128832ef_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6a6128832ef_6.context = .yes ∧ e.party check_e6a6128832ef_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6a6128832ef_6.action = .yes ∧ qualification check_e6a6128832ef_6 e = .yes :=
  review_iff check_e6a6128832ef_6 e
example : tests check_e6a6128832ef_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第六条（节选）　合作区内的企业、事业单位的职工，有权依法成立工会组织，开展工会活动。
同一主体整组行为的行使权利
-/
def check_5f28983519d0_6 : Rule :=
  ⟨"本条适用范围与共同条件", "合作区内的企业、事业单位的职工", "", "依法成立工会组织，开展工会活动", .right⟩
theorem rule_5f28983519d0_6 (e : Evidence) :
    review check_5f28983519d0_6 e = outcome check_5f28983519d0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f28983519d0_6.context = .yes ∧ e.party check_5f28983519d0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f28983519d0_6.action = .yes ∧ qualification check_5f28983519d0_6 e = .yes :=
  review_iff check_5f28983519d0_6 e
example : tests check_5f28983519d0_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
