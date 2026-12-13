import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十一条（节选）　（三）对需要立即就医的受害人，应当积极协助联系医疗机构组织救治，必要时委托相关机构进行伤情鉴定；
同一事项的主体范围与履行义务
-/
def check_ac0b4c0a419e_21 : Rule :=
  ⟨"（三）对需要立即就医的受害人", "依原条核实的行为主体或事项", "", "积极协助联系医疗机构组织救治，必要时委托相关机构进行伤情鉴定", .duty⟩
theorem rule_ac0b4c0a419e_21 (e : Evidence) :
    review check_ac0b4c0a419e_21 e = outcome check_ac0b4c0a419e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac0b4c0a419e_21.context = .yes ∧ e.party check_ac0b4c0a419e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac0b4c0a419e_21.action = .yes ∧ qualification check_ac0b4c0a419e_21 e = .yes :=
  review_iff check_ac0b4c0a419e_21 e
example : tests check_ac0b4c0a419e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十六条（节选）　（七）驾驶非机动车应当按照交通信号通行，不逆行、乱穿马路；
同一事项的主体范围与履行义务
-/
def check_65c2a0754ffb_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（七）驾驶非机动车", "", "按照交通信号通行，不逆行、乱穿马路", .duty⟩
theorem rule_65c2a0754ffb_16 (e : Evidence) :
    review check_65c2a0754ffb_16 e = outcome check_65c2a0754ffb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_65c2a0754ffb_16.context = .yes ∧ e.party check_65c2a0754ffb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65c2a0754ffb_16.action = .yes ∧ qualification check_65c2a0754ffb_16 e = .yes :=
  review_iff check_65c2a0754ffb_16 e
example : tests check_65c2a0754ffb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十五条（节选）　常务委员会审议的任免案，应当由提请任免案的机关在常务委员会会议举行的七日前，送交常务委员会办公室。
同一事项的主体范围与履行义务
-/
def check_875b7914b391_15 : Rule :=
  ⟨"常务委员会审议的任免案", "依原条核实的行为主体或事项", "", "由提请任免案的机关在常务委员会会议举行的七日前，送交常务委员会办公室", .duty⟩
theorem rule_875b7914b391_15 (e : Evidence) :
    review check_875b7914b391_15 e = outcome check_875b7914b391_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_875b7914b391_15.context = .yes ∧ e.party check_875b7914b391_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875b7914b391_15.action = .yes ∧ qualification check_875b7914b391_15 e = .yes :=
  review_iff check_875b7914b391_15 e
example : tests check_875b7914b391_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十二条（节选）　人民政府、监察委员会、人民法院、人民检察院向常务委员会所作的专项工作报告，应当在常务委员会举行的十日前，送交常务委员会办公室。
同一事项的主体范围与履行义务
-/
def check_875b7914b391_22 : Rule :=
  ⟨"人民政府、监察委员会、人民法院、人民检察院向常务委员会所作的专项工作报告", "依原条核实的行为主体或事项", "", "在常务委员会举行的十日前，送交常务委员会办公室", .duty⟩
theorem rule_875b7914b391_22 (e : Evidence) :
    review check_875b7914b391_22 e = outcome check_875b7914b391_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_875b7914b391_22.context = .yes ∧ e.party check_875b7914b391_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875b7914b391_22.action = .yes ∧ qualification check_875b7914b391_22 e = .yes :=
  review_iff check_875b7914b391_22 e
example : tests check_875b7914b391_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十五条（节选）　旗县级人民政府对城乡居民住宅密集区内建筑物耐火等级低且公共消防设施不适应防火灭火需要的，应当采取设置防火分隔、增设公共消防设施、住宅区配备灭火器材、保障消防通道畅通等措施，提高防火灭火能力。
同一事项的主体范围与履行义务
-/
def check_f1006d1b24f5_25 : Rule :=
  ⟨"旗县级人民政府对城乡居民住宅密集区内建筑物耐火等级低且公共消防设施不适应防火灭火需要的", "依原条核实的行为主体或事项", "", "采取设置防火分隔、增设公共消防设施、住宅区配备灭火器材、保障消防通道畅通等措施，提高防火灭火能力", .duty⟩
theorem rule_f1006d1b24f5_25 (e : Evidence) :
    review check_f1006d1b24f5_25 e = outcome check_f1006d1b24f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_25.context = .yes ∧ e.party check_f1006d1b24f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_25.action = .yes ∧ qualification check_f1006d1b24f5_25 e = .yes :=
  review_iff check_f1006d1b24f5_25 e
example : tests check_f1006d1b24f5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第四条（节选）　对见义勇为人员的奖励和保护应当客观、公正、及时，坚持精神鼓励和物质奖励相结合的原则。
同一事项的主体范围与履行义务
-/
def check_3e34661575be_4 : Rule :=
  ⟨"对见义勇为人员的奖励和保护", "依原条核实的行为主体或事项", "", "客观、公正、及时，坚持精神鼓励和物质奖励相结合的原则", .duty⟩
theorem rule_3e34661575be_4 (e : Evidence) :
    review check_3e34661575be_4 e = outcome check_3e34661575be_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e34661575be_4.context = .yes ∧ e.party check_3e34661575be_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e34661575be_4.action = .yes ∧ qualification check_3e34661575be_4 e = .yes :=
  review_iff check_3e34661575be_4 e
example : tests check_3e34661575be_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二十一条（节选）　（二）对于预算执行与绩效目标偏离较大、已经或者预计造成重大损失浪费或者风险等情况，应当暂停项目实施，及时报告本级财政部门，按照程序调减预算，并停止拨付资金。
同一事项的主体范围与履行义务
-/
def check_dab818efd14d_21 : Rule :=
  ⟨"（二）对于预算执行与绩效目标偏离较大、已经或者预计造成重大损失浪费或者风险等情况", "依原条核实的行为主体或事项", "", "暂停项目实施，及时报告本级财政部门，按照程序调减预算，并停止拨付资金", .duty⟩
theorem rule_dab818efd14d_21 (e : Evidence) :
    review check_dab818efd14d_21 e = outcome check_dab818efd14d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab818efd14d_21.context = .yes ∧ e.party check_dab818efd14d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab818efd14d_21.action = .yes ∧ qualification check_dab818efd14d_21 e = .yes :=
  review_iff check_dab818efd14d_21 e
example : tests check_dab818efd14d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
