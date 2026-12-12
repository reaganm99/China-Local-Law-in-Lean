import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第二十三条（节选）　委托他人领取养老金的，应当每年向原工作单位或者负责支付养老金的社会保险经办机构提供由我国驻其所在国的外交（领事）机构或者所在国公证机构出具的本人生存证明文件。
分句条件义务
-/
def check_91da483a32ec_23 : Branch := ⟨.d, "委托他人领取养老金的", "", "每年向原工作单位或者负责支付养老金的社会保险经办机构提供由我国驻其所在国的外交（领事）机构或者所在国公证机构出具的本人生存证明文件", ""⟩
theorem rule_91da483a32ec_23 (e) :
    evaluate check_91da483a32ec_23 e = .opposed ↔ Violated check_91da483a32ec_23 e :=
  conflict_iff _ _
example : tests check_91da483a32ec_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第三十一条（节选）　不能再利用的，应当按照规定进行无害化处理。
分句条件义务
-/
def check_9a5819594652_31 : Branch := ⟨.d, "不能再利用的", "", "按照规定进行无害化处理", ""⟩
theorem rule_9a5819594652_31 (e) :
    evaluate check_9a5819594652_31 e = .opposed ↔ Violated check_9a5819594652_31 e :=
  conflict_iff _ _
example : tests check_9a5819594652_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十七条（节选）　任何组织或者个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务名义进行营利性以及与志愿服务无关的活动。
两项禁止
-/
def check_bc1e5508ad48_17 : Branch := ⟨.bb, "", "任何组织或者个人", "强行指派志愿者、志愿服务组织提供服务", "以志愿服务名义进行营利性以及与志愿服务无关的活动"⟩
theorem rule_bc1e5508ad48_17 (e) :
    evaluate check_bc1e5508ad48_17 e = .opposed ↔ Violated check_bc1e5508ad48_17 e :=
  conflict_iff _ _
example : tests check_bc1e5508ad48_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十九条（节选）　招募时，应当说明与志愿服务有关的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险。
分句条件义务
-/
def check_bc1e5508ad48_19 : Branch := ⟨.d, "招募时", "", "说明与志愿服务有关的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险", ""⟩
theorem rule_bc1e5508ad48_19 (e) :
    evaluate check_bc1e5508ad48_19 e = .opposed ↔ Violated check_bc1e5508ad48_19 e :=
  conflict_iff _ _
example : tests check_bc1e5508ad48_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十二条（节选）　未经志愿者本人同意，不得公开或者泄露其有关信息。
分句条件禁止
-/
def check_bc1e5508ad48_22 : Branch := ⟨.b, "未经志愿者本人同意", "", "公开或者泄露其有关信息", ""⟩
theorem rule_bc1e5508ad48_22 (e) :
    evaluate check_bc1e5508ad48_22 e = .opposed ↔ Violated check_bc1e5508ad48_22 e :=
  conflict_iff _ _
example : tests check_bc1e5508ad48_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十三条（节选）　在安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买人身意外伤害保险。
分句条件义务
-/
def check_bc1e5508ad48_33 : Branch := ⟨.d, "在安排志愿者参与可能发生人身危险的志愿服务活动前", "", "为志愿者购买人身意外伤害保险", ""⟩
theorem rule_bc1e5508ad48_33 (e) :
    evaluate check_bc1e5508ad48_33 e = .opposed ↔ Violated check_bc1e5508ad48_33 e :=
  conflict_iff _ _
example : tests check_bc1e5508ad48_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第二十条（节选）　服务承诺事项发生变更的，应当及时按照规定向社会发布服务提示公告。
分句条件义务
-/
def check_95a1acd2776b_20 : Branch := ⟨.d, "服务承诺事项发生变更的", "", "及时按照规定向社会发布服务提示公告", ""⟩
theorem rule_95a1acd2776b_20 (e) :
    evaluate check_95a1acd2776b_20 e = .opposed ↔ Violated check_95a1acd2776b_20 e :=
  conflict_iff _ _
example : tests check_95a1acd2776b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第二十一条（节选）　寄件人交寄贵重物品、生鲜食用农产品的，应当事先声明；
分句条件义务
-/
def check_95a1acd2776b_21 : Branch := ⟨.d, "寄件人交寄贵重物品、生鲜食用农产品的", "", "事先声明", ""⟩
theorem rule_95a1acd2776b_21 (e) :
    evaluate check_95a1acd2776b_21 e = .opposed ↔ Violated check_95a1acd2776b_21 e :=
  conflict_iff _ _
example : tests check_95a1acd2776b_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十四条（节选）　慈善组织应当按照募捐方案、捐赠协议约定的用途使用捐赠财产，不得擅自改变用途。
义务与禁止
-/
def check_5f75e283cdf8_14 : Branch := ⟨.db, "", "慈善组织", "按照募捐方案、捐赠协议约定的用途使用捐赠财产", "擅自改变用途"⟩
theorem rule_5f75e283cdf8_14 (e) :
    evaluate check_5f75e283cdf8_14 e = .opposed ↔ Violated check_5f75e283cdf8_14 e :=
  conflict_iff _ _
example : tests check_5f75e283cdf8_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十一条（节选）　募捐方案有关事项发生变化的，慈善组织应当在事项发生变化之日起十日内向其备案的民政部门补正，并说明理由。
条件下的两项义务
-/
def check_5f75e283cdf8_21 : Branch := ⟨.dd, "募捐方案有关事项发生变化的", "慈善组织", "在事项发生变化之日起十日内向其备案的民政部门补正", "说明理由"⟩
theorem rule_5f75e283cdf8_21 (e) :
    evaluate check_5f75e283cdf8_21 e = .opposed ↔ Violated check_5f75e283cdf8_21 e :=
  conflict_iff _ _
example : tests check_5f75e283cdf8_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十条（节选）　捐赠人捐赠本企业产品的，应当依法承担产品质量责任和义务。
分句条件义务
-/
def check_5f75e283cdf8_30 : Branch := ⟨.d, "捐赠人捐赠本企业产品的", "", "依法承担产品质量责任和义务", ""⟩
theorem rule_5f75e283cdf8_30 (e) :
    evaluate check_5f75e283cdf8_30 e = .opposed ↔ Violated check_5f75e283cdf8_30 e :=
  conflict_iff _ _
example : tests check_5f75e283cdf8_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十八条（节选）　安排志愿者参与可能发生人身危险的慈善服务前，应当为志愿者购买相应的人身意外伤害保险。
分句条件义务
-/
def check_5f75e283cdf8_38 : Branch := ⟨.d, "安排志愿者参与可能发生人身危险的慈善服务前", "", "为志愿者购买相应的人身意外伤害保险", ""⟩
theorem rule_5f75e283cdf8_38 (e) :
    evaluate check_5f75e283cdf8_38 e = .opposed ↔ Violated check_5f75e283cdf8_38 e :=
  conflict_iff _ _
example : tests check_5f75e283cdf8_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六十条（节选）　突发事件应急期间，慈善组织应当根据应急管理需要和募捐情况及时公开相关信息，并接受社会监督。
条件下的两项义务
-/
def check_5f75e283cdf8_60 : Branch := ⟨.dd, "突发事件应急期间", "慈善组织", "根据应急管理需要和募捐情况及时公开相关信息", "接受社会监督"⟩
theorem rule_5f75e283cdf8_60 (e) :
    evaluate check_5f75e283cdf8_60 e = .opposed ↔ Violated check_5f75e283cdf8_60 e :=
  conflict_iff _ _
example : tests check_5f75e283cdf8_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第三条（节选）　技术交易当事人应当遵守法律、法规，不得侵犯他人的技术权益。
义务与禁止
-/
def check_65ecae6791f3_3 : Branch := ⟨.db, "", "技术交易当事人", "遵守法律、法规", "侵犯他人的技术权益"⟩
theorem rule_65ecae6791f3_3 (e) :
    evaluate check_65ecae6791f3_3 e = .opposed ↔ Violated check_65ecae6791f3_3 e :=
  conflict_iff _ _
example : tests check_65ecae6791f3_3 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十三条（节选）　文物保护单位位于两个以上县（市、区）的，应当在每个县（市、区）作出至少一处标志说明。
分句条件义务
-/
def check_bf4fbe9dcf81_13 : Branch := ⟨.d, "文物保护单位位于两个以上县（市、区）的", "", "在每个县（市、区）作出至少一处标志说明", ""⟩
theorem rule_bf4fbe9dcf81_13 (e) :
    evaluate check_bf4fbe9dcf81_13 e = .opposed ↔ Violated check_bf4fbe9dcf81_13 e :=
  conflict_iff _ _
example : tests check_bf4fbe9dcf81_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十一条（节选）　文物收藏单位使用馆藏文物举办陈列展览的，应当以原件为主；
分句条件义务
-/
def check_bf4fbe9dcf81_41 : Branch := ⟨.d, "文物收藏单位使用馆藏文物举办陈列展览的", "", "以原件为主", ""⟩
theorem rule_bf4fbe9dcf81_41 (e) :
    evaluate check_bf4fbe9dcf81_41 e = .opposed ↔ Violated check_bf4fbe9dcf81_41 e :=
  conflict_iff _ _
example : tests check_bf4fbe9dcf81_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十二条（节选）　对不符合法律、法规规定的，文物行政部门应当要求国有文物收藏单位停止文物退出。
分句条件义务
-/
def check_bf4fbe9dcf81_42 : Branch := ⟨.d, "对不符合法律、法规规定的", "文物行政部门", "要求国有文物收藏单位停止文物退出", ""⟩
theorem rule_bf4fbe9dcf81_42 (e) :
    evaluate check_bf4fbe9dcf81_42 e = .opposed ↔ Violated check_bf4fbe9dcf81_42 e :=
  conflict_iff _ _
example : tests check_bf4fbe9dcf81_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第三十三条（节选）　符合有关条件的，公安消防、卫生计生、食品药品监督管理等部门应当依法作出许可。
分句条件义务
-/
def check_09bd5585ebde_33 : Branch := ⟨.d, "符合有关条件的", "公安消防、卫生计生、食品药品监督管理等部门", "依法作出许可", ""⟩
theorem rule_09bd5585ebde_33 (e) :
    evaluate check_09bd5585ebde_33 e = .opposed ↔ Violated check_09bd5585ebde_33 e :=
  conflict_iff _ _
example : tests check_09bd5585ebde_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十四条（节选）　旅行社与旅游者在旅游合同中约定安排购物场所和另行付费旅游项目的，应当以显著的方式明示；
分句条件义务
-/
def check_09bd5585ebde_44 : Branch := ⟨.d, "旅行社与旅游者在旅游合同中约定安排购物场所和另行付费旅游项目的", "", "以显著的方式明示", ""⟩
theorem rule_09bd5585ebde_44 (e) :
    evaluate check_09bd5585ebde_44 e = .opposed ↔ Violated check_09bd5585ebde_44 e :=
  conflict_iff _ _
example : tests check_09bd5585ebde_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十六条（节选）　随团导游在景区讲解时，应当遵守景区讲解管理制度；
分句条件义务
-/
def check_09bd5585ebde_46 : Branch := ⟨.d, "随团导游在景区讲解时", "", "遵守景区讲解管理制度", ""⟩
theorem rule_09bd5585ebde_46 (e) :
    evaluate check_09bd5585ebde_46 e = .opposed ↔ Violated check_09bd5585ebde_46 e :=
  conflict_iff _ _
example : tests check_09bd5585ebde_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十六条（节选）　任何单位和个人不得对依法开展的无线电业务造成有害干扰，不得为非法设置、使用的无线电台（站）提供场所、设备等便利条件。
两项禁止
-/
def check_64bbfdf49564_26 : Branch := ⟨.bb, "", "任何单位和个人", "对依法开展的无线电业务造成有害干扰", "为非法设置、使用的无线电台（站）提供场所、设备等便利条件"⟩
theorem rule_64bbfdf49564_26 (e) :
    evaluate check_64bbfdf49564_26 e = .opposed ↔ Violated check_64bbfdf49564_26 e :=
  conflict_iff _ _
example : tests check_64bbfdf49564_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十八条（节选）　生产或者进口在国内销售、使用的无线电发射设备的，应当按照国家规定取得型号核准证，并在设备上标注型号核准代码。
条件下的两项义务
-/
def check_64bbfdf49564_28 : Branch := ⟨.dd, "生产或者进口在国内销售、使用的无线电发射设备的", "", "按照国家规定取得型号核准证", "在设备上标注型号核准代码"⟩
theorem rule_64bbfdf49564_28 (e) :
    evaluate check_64bbfdf49564_28 e = .opposed ↔ Violated check_64bbfdf49564_28 e :=
  conflict_iff _ _
example : tests check_64bbfdf49564_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十九条（节选）　任何单位和个人不得销售无型号核准代码的无线电发射设备，不得擅自为销售的无线电发射设备置入频率。
两项禁止
-/
def check_64bbfdf49564_29 : Branch := ⟨.bb, "", "任何单位和个人", "销售无型号核准代码的无线电发射设备", "擅自为销售的无线电发射设备置入频率"⟩
theorem rule_64bbfdf49564_29 (e) :
    evaluate check_64bbfdf49564_29 e = .opposed ↔ Violated check_64bbfdf49564_29 e :=
  conflict_iff _ _
example : tests check_64bbfdf49564_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第十五条（节选）　学校应当尊重和保护未成年学生的受教育权利，不得违反国家规定开除、变相开除未成年学生。
义务与禁止
-/
def check_bb709dcc5de3_15 : Branch := ⟨.db, "", "学校", "尊重和保护未成年学生的受教育权利", "违反国家规定开除、变相开除未成年学生"⟩
theorem rule_bb709dcc5de3_15 (e) :
    evaluate check_bb709dcc5de3_15 e = .opposed ↔ Violated check_bb709dcc5de3_15 e :=
  conflict_iff _ _
example : tests check_bb709dcc5de3_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第二十二条（节选）　学校、幼儿园发现校舍、教育教学用具和生活、游乐设施设备、场地等存在安全隐患的，应当及时予以排除，并向主管部门报告。
条件下的两项义务
-/
def check_bb709dcc5de3_22 : Branch := ⟨.dd, "学校、幼儿园发现校舍、教育教学用具和生活、游乐设施设备、场地等存在安全隐患的", "", "及时予以排除", "向主管部门报告"⟩
theorem rule_bb709dcc5de3_22 (e) :
    evaluate check_bb709dcc5de3_22 e = .opposed ↔ Violated check_bb709dcc5de3_22 e :=
  conflict_iff _ _
example : tests check_bb709dcc5de3_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第二十七条（节选）　无正当理由的，学校和未成年学生的父母或者其他监护人应当督促其返校学习。
分句条件义务
-/
def check_bb709dcc5de3_27 : Branch := ⟨.d, "无正当理由的", "学校和未成年学生的父母或者其他监护人", "督促其返校学习", ""⟩
theorem rule_bb709dcc5de3_27 (e) :
    evaluate check_bb709dcc5de3_27 e = .opposed ↔ Violated check_bb709dcc5de3_27 e :=
  conflict_iff _ _
example : tests check_bb709dcc5de3_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十七条（节选）　存在与未成年子女失散情形的，应当及时向失散地的公安机关通报。
分句条件义务
-/
def check_bb709dcc5de3_67 : Branch := ⟨.d, "存在与未成年子女失散情形的", "", "及时向失散地的公安机关通报", ""⟩
theorem rule_bb709dcc5de3_67 (e) :
    evaluate check_bb709dcc5de3_67 e = .opposed ↔ Violated check_bb709dcc5de3_67 e :=
  conflict_iff _ _
example : tests check_bb709dcc5de3_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十四条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_bb709dcc5de3_74 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_bb709dcc5de3_74 (e) :
    evaluate check_bb709dcc5de3_74 e = .opposed ↔ Violated check_bb709dcc5de3_74 e :=
  conflict_iff _ _
example : tests check_bb709dcc5de3_74 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第二十四条（节选）　企业在提供产品、服务前，应当公开其执行的国家标准、行业标准、地方标准、团体标准或者企业标准的编号和名称；
分句条件义务
-/
def check_9a2c971c9263_24 : Branch := ⟨.d, "企业在提供产品、服务前", "", "公开其执行的国家标准、行业标准、地方标准、团体标准或者企业标准的编号和名称", ""⟩
theorem rule_9a2c971c9263_24 (e) :
    evaluate check_9a2c971c9263_24 e = .opposed ↔ Violated check_9a2c971c9263_24 e :=
  conflict_iff _ _
example : tests check_9a2c971c9263_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第十九条（节选）　单位应撤销、解散、破产、合并、分立等档案管理权发生变化的，应当报档案行政管理部门备案；
分句条件义务
-/
def check_053f8eff7652_19 : Branch := ⟨.d, "单位应撤销、解散、破产、合并、分立等档案管理权发生变化的", "", "报档案行政管理部门备案", ""⟩
theorem rule_053f8eff7652_19 (e) :
    evaluate check_053f8eff7652_19 e = .opposed ↔ Violated check_053f8eff7652_19 e :=
  conflict_iff _ _
example : tests check_053f8eff7652_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第三十九条（节选）　依托特殊教育学校设立学前部（班）、特殊教育部（班）的，教育行政部门应当将其纳入学籍管理，按照有关规定保障特殊教育生均公用经费。
分句条件义务
-/
def check_3fb46c567450_39 : Branch := ⟨.d, "依托特殊教育学校设立学前部（班）、特殊教育部（班）的", "教育行政部门", "将其纳入学籍管理，按照有关规定保障特殊教育生均公用经费", ""⟩
theorem rule_3fb46c567450_39 (e) :
    evaluate check_3fb46c567450_39 e = .opposed ↔ Violated check_3fb46c567450_39 e :=
  conflict_iff _ _
example : tests check_3fb46c567450_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第四十四条（节选）　普通学校的教师承担残疾学生、孤独症学生随班就读教学、管理工作的，应当将其承担的工作纳入绩效考核内容，并作为核定工资待遇和职务评聘的重要依据。
条件下的两项义务
-/
def check_3fb46c567450_44 : Branch := ⟨.dd, "普通学校的教师承担残疾学生、孤独症学生随班就读教学、管理工作的", "", "将其承担的工作纳入绩效考核内容", "作为核定工资待遇和职务评聘的重要依据"⟩
theorem rule_3fb46c567450_44 (e) :
    evaluate check_3fb46c567450_44 e = .opposed ↔ Violated check_3fb46c567450_44 e :=
  conflict_iff _ _
example : tests check_3fb46c567450_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十三条（节选）　没有国家标准、行业标准或者地方标准的，应当制定企业标准。
分句条件义务
-/
def check_0962f592862f_13 : Branch := ⟨.d, "没有国家标准、行业标准或者地方标准的", "", "制定企业标准", ""⟩
theorem rule_0962f592862f_13 (e) :
    evaluate check_0962f592862f_13 e = .opposed ↔ Violated check_0962f592862f_13 e :=
  conflict_iff _ _
example : tests check_0962f592862f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十二条（节选）　建筑节能各分项工程完工后，建设单位应当及时组织建筑节能专项验收；
分句条件义务
-/
def check_0962f592862f_22 : Branch := ⟨.d, "建筑节能各分项工程完工后", "建设单位", "及时组织建筑节能专项验收", ""⟩
theorem rule_0962f592862f_22 (e) :
    evaluate check_0962f592862f_22 e = .opposed ↔ Violated check_0962f592862f_22 e :=
  conflict_iff _ _
example : tests check_0962f592862f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十五条（节选）　建设单位在进行建设项目可行性研究时，应当对可再生能源利用条件进行评估；
分句条件义务
-/
def check_0962f592862f_35 : Branch := ⟨.d, "建设单位在进行建设项目可行性研究时", "", "对可再生能源利用条件进行评估", ""⟩
theorem rule_0962f592862f_35 (e) :
    evaluate check_0962f592862f_35 e = .opposed ↔ Violated check_0962f592862f_35 e :=
  conflict_iff _ _
example : tests check_0962f592862f_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第四十三条（节选）　供热企业超过能源消耗指标的，应当要求其制定相应的改进措施，并监督实施。
条件下的两项义务
-/
def check_0962f592862f_43 : Branch := ⟨.dd, "供热企业超过能源消耗指标的", "", "要求其制定相应的改进措施", "监督实施"⟩
theorem rule_0962f592862f_43 (e) :
    evaluate check_0962f592862f_43 e = .opposed ↔ Violated check_0962f592862f_43 e :=
  conflict_iff _ _
example : tests check_0962f592862f_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二十五条（节选）　各级人民政府和有关部门应当履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约。
义务与禁止
-/
def check_84990a8038d7_25 : Branch := ⟨.db, "", "各级人民政府和有关部门", "履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约"⟩
theorem rule_84990a8038d7_25 (e) :
    evaluate check_84990a8038d7_25 e = .opposed ↔ Violated check_84990a8038d7_25 e :=
  conflict_iff _ _
example : tests check_84990a8038d7_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十四条（节选）　任何单位不得实施没有法律、法规依据的罚款，不得向民营经济组织摊派财物。
两项禁止
-/
def check_84990a8038d7_34 : Branch := ⟨.bb, "", "任何单位", "实施没有法律、法规依据的罚款", "向民营经济组织摊派财物"⟩
theorem rule_84990a8038d7_34 (e) :
    evaluate check_84990a8038d7_34 e = .opposed ↔ Violated check_84990a8038d7_34 e :=
  conflict_iff _ _
example : tests check_84990a8038d7_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第七条（节选）　其他组织或者个人需要通过建设探测站点开展气候资源探测活动的，应当按照国家有关规定和标准建设，并在投入运行后三个月内报省气象主管机构备案。
条件下的两项义务
-/
def check_a4432ed75afa_7 : Branch := ⟨.dd, "其他组织或者个人需要通过建设探测站点开展气候资源探测活动的", "", "按照国家有关规定和标准建设", "在投入运行后三个月内报省气象主管机构备案"⟩
theorem rule_a4432ed75afa_7 (e) :
    evaluate check_a4432ed75afa_7 e = .opposed ↔ Violated check_a4432ed75afa_7 e :=
  conflict_iff _ _
example : tests check_a4432ed75afa_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第十八条（节选）　在二十五度以上陡坡地种植经济林的，应当控制规模、合理布局，并采取保护林下植被、蓄水保土等措施。
条件下的两项义务
-/
def check_30cb59a90895_18 : Branch := ⟨.dd, "在二十五度以上陡坡地种植经济林的", "", "控制规模、合理布局", "采取保护林下植被、蓄水保土等措施"⟩
theorem rule_30cb59a90895_18 (e) :
    evaluate check_30cb59a90895_18 e = .opposed ↔ Violated check_30cb59a90895_18 e :=
  conflict_iff _ _
example : tests check_30cb59a90895_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十二条（节选）　没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。
分句条件义务
-/
def check_30cb59a90895_22 : Branch := ⟨.d, "没有能力编制水土保持方案的", "", "委托具备相应技术条件的机构编制", ""⟩
theorem rule_30cb59a90895_22 (e) :
    evaluate check_30cb59a90895_22 e = .opposed ↔ Violated check_30cb59a90895_22 e :=
  conflict_iff _ _
example : tests check_30cb59a90895_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十四条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_30cb59a90895_24 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "进行科学论证", "依法办理审批手续"⟩
theorem rule_30cb59a90895_24 (e) :
    evaluate check_30cb59a90895_24 e = .opposed ↔ Violated check_30cb59a90895_24 e :=
  conflict_iff _ _
example : tests check_30cb59a90895_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十六条（节选）　不能综合利用、确需废弃的，应当运至规定的专门存放地堆放，不得向专门存放地以外的区域倾倒。
条件下的义务与禁止
-/
def check_30cb59a90895_26 : Branch := ⟨.db, "不能综合利用、确需废弃的", "", "运至规定的专门存放地堆放", "向专门存放地以外的区域倾倒"⟩
theorem rule_30cb59a90895_26 (e) :
    evaluate check_30cb59a90895_26 e = .opposed ↔ Violated check_30cb59a90895_26 e :=
  conflict_iff _ _
example : tests check_30cb59a90895_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十一条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被；
分句条件义务
-/
def check_30cb59a90895_41 : Branch := ⟨.d, "生产建设活动结束后", "", "及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被", ""⟩
theorem rule_30cb59a90895_41 (e) :
    evaluate check_30cb59a90895_41 e = .opposed ↔ Violated check_30cb59a90895_41 e :=
  conflict_iff _ _
example : tests check_30cb59a90895_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三十八条（节选）　工业园区的废水排入河流、湖泊等水体的，生态环境主管部门应当在排污口下游设置控制断面，加强水质监测；
分句条件义务
-/
def check_8979e7549857_38 : Branch := ⟨.d, "工业园区的废水排入河流、湖泊等水体的", "生态环境主管部门", "在排污口下游设置控制断面，加强水质监测", ""⟩
theorem rule_8979e7549857_38 (e) :
    evaluate check_8979e7549857_38 e = .opposed ↔ Violated check_8979e7549857_38 e :=
  conflict_iff _ _
example : tests check_8979e7549857_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四十条（节选）　未配套建设污泥处置设施或者不具备污泥处置能力的，应当委托具备相应能力的单位进行污泥处置。
分句条件义务
-/
def check_8979e7549857_40 : Branch := ⟨.d, "未配套建设污泥处置设施或者不具备污泥处置能力的", "", "委托具备相应能力的单位进行污泥处置", ""⟩
theorem rule_8979e7549857_40 (e) :
    evaluate check_8979e7549857_40 e = .opposed ↔ Violated check_8979e7549857_40 e :=
  conflict_iff _ _
example : tests check_8979e7549857_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第六条（节选）　接到投诉、举报后，应当及时处理，并将处理结果及时反馈投诉、举报人。
条件下的两项义务
-/
def check_c2914e3a6f34_6 : Branch := ⟨.dd, "接到投诉、举报后", "", "及时处理", "将处理结果及时反馈投诉、举报人"⟩
theorem rule_c2914e3a6f34_6 (e) :
    evaluate check_c2914e3a6f34_6 e = .opposed ↔ Violated check_c2914e3a6f34_6 e :=
  conflict_iff _ _
example : tests check_c2914e3a6f34_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十七条（节选）　从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体。
分句条件义务
-/
def check_c2914e3a6f34_17 : Branch := ⟨.d, "从事网箱养殖、旅游等活动的", "", "按照规定采取有效措施，防止污染饮用水水体", ""⟩
theorem rule_c2914e3a6f34_17 (e) :
    evaluate check_c2914e3a6f34_17 e = .opposed ↔ Violated check_c2914e3a6f34_17 e :=
  conflict_iff _ _
example : tests check_c2914e3a6f34_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十九条（节选）　达到取水规模以上的，应当安装取水和回灌在线计量设施，并将计量数据实时传输到有管理权限的水行政主管部门。
条件下的两项义务
-/
def check_c2914e3a6f34_29 : Branch := ⟨.dd, "达到取水规模以上的", "", "安装取水和回灌在线计量设施", "将计量数据实时传输到有管理权限的水行政主管部门"⟩
theorem rule_c2914e3a6f34_29 (e) :
    evaluate check_c2914e3a6f34_29 e = .opposed ↔ Violated check_c2914e3a6f34_29 e :=
  conflict_iff _ _
example : tests check_c2914e3a6f34_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十二条（节选）　无法恢复的，应当依法予以补偿。
分句条件义务
-/
def check_c2914e3a6f34_32 : Branch := ⟨.d, "无法恢复的", "", "依法予以补偿", ""⟩
theorem rule_c2914e3a6f34_32 (e) :
    evaluate check_c2914e3a6f34_32 e = .opposed ↔ Violated check_c2914e3a6f34_32 e :=
  conflict_iff _ _
example : tests check_c2914e3a6f34_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十三条（节选）　在河道、湖泊、水库、人工水道、蓄滞洪区等管理范围内采砂、取土、淘金的，应当依法报经批准，并按照批准的范围和方式作业。
条件下的两项义务
-/
def check_c2914e3a6f34_33 : Branch := ⟨.dd, "在河道、湖泊、水库、人工水道、蓄滞洪区等管理范围内采砂、取土、淘金的", "", "依法报经批准", "按照批准的范围和方式作业"⟩
theorem rule_c2914e3a6f34_33 (e) :
    evaluate check_c2914e3a6f34_33 e = .opposed ↔ Violated check_c2914e3a6f34_33 e :=
  conflict_iff _ _
example : tests check_c2914e3a6f34_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十九条（节选）　发生水路交通突发事件时，应当及时启动应急预案，并采取相应的应急救援措施。
条件下的两项义务
-/
def check_be691cf34257_49 : Branch := ⟨.dd, "发生水路交通突发事件时", "", "及时启动应急预案", "采取相应的应急救援措施"⟩
theorem rule_be691cf34257_49 (e) :
    evaluate check_be691cf34257_49 e = .opposed ↔ Violated check_be691cf34257_49 e :=
  conflict_iff _ _
example : tests check_be691cf34257_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第九条（节选）　任何单位和个人不得生产、销售不符合机动车国家安全技术标准的货物运输车辆，不得虚假标定车辆技术数据。
两项禁止
-/
def check_766ff4c17d8e_9 : Branch := ⟨.bb, "", "任何单位和个人", "生产、销售不符合机动车国家安全技术标准的货物运输车辆", "虚假标定车辆技术数据"⟩
theorem rule_766ff4c17d8e_9 (e) :
    evaluate check_766ff4c17d8e_9 e = .opposed ↔ Violated check_766ff4c17d8e_9 e :=
  conflict_iff _ _
example : tests check_766ff4c17d8e_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第十二条（节选）　涉及生产、销售、检测、报废回收等环节的，应当分别通报同级工业和信息化、市场监督管理、商务等部门依法处理。
分句条件义务
-/
def check_766ff4c17d8e_12 : Branch := ⟨.d, "涉及生产、销售、检测、报废回收等环节的", "", "分别通报同级工业和信息化、市场监督管理、商务等部门依法处理", ""⟩
theorem rule_766ff4c17d8e_12 (e) :
    evaluate check_766ff4c17d8e_12 e = .opposed ↔ Violated check_766ff4c17d8e_12 e :=
  conflict_iff _ _
example : tests check_766ff4c17d8e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第七条（节选）　对符合要求能够当场办理的，应当当场办理。
分句条件义务
-/
def check_a3551adf0959_7 : Branch := ⟨.d, "对符合要求能够当场办理的", "", "当场办理", ""⟩
theorem rule_a3551adf0959_7 (e) :
    evaluate check_a3551adf0959_7 e = .opposed ↔ Violated check_a3551adf0959_7 e :=
  conflict_iff _ _
example : tests check_a3551adf0959_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第八条（节选）　出海船舶和出海生产作业人员应当随船携带出海边防证件并妥善保管，不得涂改、伪造、冒用、出借；
义务与禁止
-/
def check_a3551adf0959_8 : Branch := ⟨.db, "", "出海船舶和出海生产作业人员", "随船携带出海边防证件并妥善保管", "涂改、伪造、冒用、出借"⟩
theorem rule_a3551adf0959_8 (e) :
    evaluate check_a3551adf0959_8 e = .opposed ↔ Violated check_a3551adf0959_8 e :=
  conflict_iff _ _
example : tests check_a3551adf0959_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十七条（节选）　在海上拣拾到船舶、渔具、养殖物资等物品的，应当及时返还权利人；
分句条件义务
-/
def check_a3551adf0959_17 : Branch := ⟨.d, "在海上拣拾到船舶、渔具、养殖物资等物品的", "", "及时返还权利人", ""⟩
theorem rule_a3551adf0959_17 (e) :
    evaluate check_a3551adf0959_17 e = .opposed ↔ Violated check_a3551adf0959_17 e :=
  conflict_iff _ _
example : tests check_a3551adf0959_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四十三条（节选）　互联网地图服务单位需要收集、使用用户个人信息的，应当公开收集、使用规则，不得泄露、篡改、出售或者非法向他人提供用户的个人信息。
条件下的义务与禁止
-/
def check_c01ec17fe3ce_43 : Branch := ⟨.db, "互联网地图服务单位需要收集、使用用户个人信息的", "", "公开收集、使用规则", "泄露、篡改、出售或者非法向他人提供用户的个人信息"⟩
theorem rule_c01ec17fe3ce_43 (e) :
    evaluate check_c01ec17fe3ce_43 e = .opposed ↔ Violated check_c01ec17fe3ce_43 e :=
  conflict_iff _ _
example : tests check_c01ec17fe3ce_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第十八条（节选）　海上搜救中心收到专业预报、预警信息后，应当按照国家规定的标准确定海上风险预警等级，及时发布海上风险预警信息。
分句条件义务
-/
def check_b778c354ebb3_18 : Branch := ⟨.d, "海上搜救中心收到专业预报、预警信息后", "", "按照国家规定的标准确定海上风险预警等级，及时发布海上风险预警信息", ""⟩
theorem rule_b778c354ebb3_18 (e) :
    evaluate check_b778c354ebb3_18 e = .opposed ↔ Violated check_b778c354ebb3_18 e :=
  conflict_iff _ _
example : tests check_b778c354ebb3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十二条（节选）　任何单位和个人报告海上险情时，应当及时、客观、真实，不得谎报或者故意夸大险情；
条件下的义务与禁止
-/
def check_b778c354ebb3_22 : Branch := ⟨.db, "任何单位和个人报告海上险情时", "", "及时、客观、真实", "谎报或者故意夸大险情"⟩
theorem rule_b778c354ebb3_22 (e) :
    evaluate check_b778c354ebb3_22 e = .opposed ↔ Violated check_b778c354ebb3_22 e :=
  conflict_iff _ _
example : tests check_b778c354ebb3_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十八条（节选）　因特殊原因不能立即执行指令的，应当及时向下达指令的海上搜救中心报告。
分句条件义务
-/
def check_b778c354ebb3_28 : Branch := ⟨.d, "因特殊原因不能立即执行指令的", "", "及时向下达指令的海上搜救中心报告", ""⟩
theorem rule_b778c354ebb3_28 (e) :
    evaluate check_b778c354ebb3_28 e = .opposed ↔ Violated check_b778c354ebb3_28 e :=
  conflict_iff _ _
example : tests check_b778c354ebb3_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十三条（节选）　中止原因消除后，应当立即恢复搜寻救助行动。
分句条件义务
-/
def check_b778c354ebb3_33 : Branch := ⟨.d, "中止原因消除后", "", "立即恢复搜寻救助行动", ""⟩
theorem rule_b778c354ebb3_33 (e) :
    evaluate check_b778c354ebb3_33 e = .opposed ↔ Violated check_b778c354ebb3_33 e :=
  conflict_iff _ _
example : tests check_b778c354ebb3_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第八条（节选）　未经批准，不得改变海洋功能区划确定的海域功能。
分句条件禁止
-/
def check_26f07fd0c6c7_8 : Branch := ⟨.b, "未经批准", "", "改变海洋功能区划确定的海域功能", ""⟩
theorem rule_26f07fd0c6c7_8 (e) :
    evaluate check_26f07fd0c6c7_8 e = .opposed ↔ Violated check_26f07fd0c6c7_8 e :=
  conflict_iff _ _
example : tests check_26f07fd0c6c7_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十条（节选）　对用海申请进行初审或者复核的，应当至迟在十个工作日内完成；
分句条件义务
-/
def check_26f07fd0c6c7_20 : Branch := ⟨.d, "对用海申请进行初审或者复核的", "", "至迟在十个工作日内完成", ""⟩
theorem rule_26f07fd0c6c7_20 (e) :
    evaluate check_26f07fd0c6c7_20 e = .opposed ↔ Violated check_26f07fd0c6c7_20 e :=
  conflict_iff _ _
example : tests check_26f07fd0c6c7_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十一条（节选）　对不予批准的，作出决定的人民政府应当书面通知申请人，并说明理由。
条件下的两项义务
-/
def check_26f07fd0c6c7_21 : Branch := ⟨.dd, "对不予批准的", "作出决定的人民政府", "书面通知申请人", "说明理由"⟩
theorem rule_26f07fd0c6c7_21 (e) :
    evaluate check_26f07fd0c6c7_21 e = .opposed ↔ Violated check_26f07fd0c6c7_21 e :=
  conflict_iff _ _
example : tests check_26f07fd0c6c7_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十八条（节选）　确需改变的，应当在符合海洋功能区划的前提下，按照原审批程序报经原批准用海的人民政府批准。
分句条件义务
-/
def check_26f07fd0c6c7_28 : Branch := ⟨.d, "确需改变的", "", "在符合海洋功能区划的前提下，按照原审批程序报经原批准用海的人民政府批准", ""⟩
theorem rule_26f07fd0c6c7_28 (e) :
    evaluate check_26f07fd0c6c7_28 e = .opposed ↔ Violated check_26f07fd0c6c7_28 e :=
  conflict_iff _ _
example : tests check_26f07fd0c6c7_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十六条（节选）　没有强制性标准的，应当符合保障人体健康和人身、财产安全的要求。
分句条件义务
-/
def check_4ff885f9e29d_16 : Branch := ⟨.d, "没有强制性标准的", "", "符合保障人体健康和人身、财产安全的要求", ""⟩
theorem rule_4ff885f9e29d_16 (e) :
    evaluate check_4ff885f9e29d_16 e = .opposed ↔ Violated check_4ff885f9e29d_16 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十六条（节选）　经营者以广告、产品说明、实物样品或者其他方式表明商品或者服务质量、售后服务等状况的，应当保证其提供的商品或者服务的实际状况与表明的状况相符，不得误导、欺骗消费者。
条件下的义务与禁止
-/
def check_4ff885f9e29d_26 : Branch := ⟨.db, "经营者以广告、产品说明、实物样品或者其他方式表明商品或者服务质量、售后服务等状况的", "", "保证其提供的商品或者服务的实际状况与表明的状况相符", "误导、欺骗消费者"⟩
theorem rule_4ff885f9e29d_26 (e) :
    evaluate check_4ff885f9e29d_26 e = .opposed ↔ Violated check_4ff885f9e29d_26 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三十条（节选）　经营者给予折扣、让利的，应当按比例折抵消费，并退还剩余的预付款及其利息。
条件下的两项义务
-/
def check_4ff885f9e29d_30 : Branch := ⟨.dd, "经营者给予折扣、让利的", "", "按比例折抵消费", "退还剩余的预付款及其利息"⟩
theorem rule_4ff885f9e29d_30 (e) :
    evaluate check_4ff885f9e29d_30 e = .opposed ↔ Violated check_4ff885f9e29d_30 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第四十六条（节选）　造成消费者损失的，应当按照国家有关规定或者约定赔偿损失。
分句条件义务
-/
def check_4ff885f9e29d_46 : Branch := ⟨.d, "造成消费者损失的", "", "按照国家有关规定或者约定赔偿损失", ""⟩
theorem rule_4ff885f9e29d_46 (e) :
    evaluate check_4ff885f9e29d_46 e = .opposed ↔ Violated check_4ff885f9e29d_46 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第四十七条（节选）　擅自减少服务项目或者降低服务标准的，应当退还消费者相应费用，并承担赔偿责任。
条件下的两项义务
-/
def check_4ff885f9e29d_47 : Branch := ⟨.dd, "擅自减少服务项目或者降低服务标准的", "", "退还消费者相应费用", "承担赔偿责任"⟩
theorem rule_4ff885f9e29d_47 (e) :
    evaluate check_4ff885f9e29d_47 e = .opposed ↔ Violated check_4ff885f9e29d_47 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十一条（节选）　从事中介服务的经营者以虚假信息误导消费者的，应当退还消费者所付的全部费用，并承担赔偿责任。
条件下的两项义务
-/
def check_4ff885f9e29d_51 : Branch := ⟨.dd, "从事中介服务的经营者以虚假信息误导消费者的", "", "退还消费者所付的全部费用", "承担赔偿责任"⟩
theorem rule_4ff885f9e29d_51 (e) :
    evaluate check_4ff885f9e29d_51 e = .opposed ↔ Violated check_4ff885f9e29d_51 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十三条（节选）　餐饮业经营者应当为消费者提供安全、卫生的就餐条件，不得违反国家有关规定和食品安全标准使用添加剂。
义务与禁止
-/
def check_4ff885f9e29d_53 : Branch := ⟨.db, "", "餐饮业经营者", "为消费者提供安全、卫生的就餐条件", "违反国家有关规定和食品安全标准使用添加剂"⟩
theorem rule_4ff885f9e29d_53 (e) :
    evaluate check_4ff885f9e29d_53 e = .opposed ↔ Violated check_4ff885f9e29d_53 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十七条（节选）　与消费者发生纠纷的，应当及时向指派其服务的经营者报告，不得擅自中止服务。
条件下的义务与禁止
-/
def check_4ff885f9e29d_57 : Branch := ⟨.db, "与消费者发生纠纷的", "", "及时向指派其服务的经营者报告", "擅自中止服务"⟩
theorem rule_4ff885f9e29d_57 (e) :
    evaluate check_4ff885f9e29d_57 e = .opposed ↔ Violated check_4ff885f9e29d_57 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_57 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十条（节选）　消费者协会和其他消费者组织不得从事商品经营和营利性服务，不得以营利为目的向社会推荐商品和服务。
两项禁止
-/
def check_4ff885f9e29d_70 : Branch := ⟨.bb, "", "消费者协会和其他消费者组织", "从事商品经营和营利性服务", "以营利为目的向社会推荐商品和服务"⟩
theorem rule_4ff885f9e29d_70 (e) :
    evaluate check_4ff885f9e29d_70 e = .opposed ↔ Violated check_4ff885f9e29d_70 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_70 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十六条（节选）　消费者向消费者协会或者其他消费者组织、有关部门投诉的，应当提供真实姓名、联系方式和被投诉人名称、联系方式等信息，并提出明确的投诉要求、理由和相关事实依据。
条件下的两项义务
-/
def check_4ff885f9e29d_76 : Branch := ⟨.dd, "消费者向消费者协会或者其他消费者组织、有关部门投诉的", "", "提供真实姓名、联系方式和被投诉人名称、联系方式等信息", "提出明确的投诉要求、理由和相关事实依据"⟩
theorem rule_4ff885f9e29d_76 (e) :
    evaluate check_4ff885f9e29d_76 e = .opposed ↔ Violated check_4ff885f9e29d_76 e :=
  conflict_iff _ _
example : tests check_4ff885f9e29d_76 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十五条（节选）　利用天然水源作为消防水源的，所在地县（市、区）人民政府应当统筹组织修建消防车通道和取水设施，并设置醒目标志。
条件下的两项义务
-/
def check_ca9dd422bfcd_15 : Branch := ⟨.dd, "利用天然水源作为消防水源的", "所在地县（市、区）人民政府", "统筹组织修建消防车通道和取水设施", "设置醒目标志"⟩
theorem rule_ca9dd422bfcd_15 (e) :
    evaluate check_ca9dd422bfcd_15 e = .opposed ↔ Violated check_ca9dd422bfcd_15 e :=
  conflict_iff _ _
example : tests check_ca9dd422bfcd_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十七条（节选）　发现共用的疏散通道、安全出口、消防设施和消防车通道不能正常使用的，应当及时通知建筑物负责统一管理的责任人。
分句条件义务
-/
def check_ca9dd422bfcd_37 : Branch := ⟨.d, "发现共用的疏散通道、安全出口、消防设施和消防车通道不能正常使用的", "", "及时通知建筑物负责统一管理的责任人", ""⟩
theorem rule_ca9dd422bfcd_37 (e) :
    evaluate check_ca9dd422bfcd_37 e = .opposed ↔ Violated check_ca9dd422bfcd_37 e :=
  conflict_iff _ _
example : tests check_ca9dd422bfcd_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十三条（节选）　受损单位和个人应当向火灾发生地消防救援机构如实申报火灾直接财产损失，不得拒报、虚报、瞒报。
义务与禁止
-/
def check_ca9dd422bfcd_63 : Branch := ⟨.db, "", "受损单位和个人", "向火灾发生地消防救援机构如实申报火灾直接财产损失", "拒报、虚报、瞒报"⟩
theorem rule_ca9dd422bfcd_63 (e) :
    evaluate check_ca9dd422bfcd_63 e = .opposed ↔ Violated check_ca9dd422bfcd_63 e :=
  conflict_iff _ _
example : tests check_ca9dd422bfcd_63 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第十八条（节选）　涉案财物需要进行真伪鉴定或者技术、质量检测的，价格认定提出机关应当委托有关检测机构进行鉴定、检测，并向价格认定机构提供相关鉴定、检测报告。
条件下的两项义务
-/
def check_34e1f9b0d3fe_18 : Branch := ⟨.dd, "涉案财物需要进行真伪鉴定或者技术、质量检测的", "价格认定提出机关", "委托有关检测机构进行鉴定、检测", "向价格认定机构提供相关鉴定、检测报告"⟩
theorem rule_34e1f9b0d3fe_18 (e) :
    evaluate check_34e1f9b0d3fe_18 e = .opposed ↔ Violated check_34e1f9b0d3fe_18 e :=
  conflict_iff _ _
example : tests check_34e1f9b0d3fe_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第十五条（节选）　湖泊已经被围垦的，应当按照国家规定的防洪标准和湖泊保护方案的要求，有计划地退田还湖。
分句条件义务
-/
def check_b88a6d440bb4_15 : Branch := ⟨.d, "湖泊已经被围垦的", "", "按照国家规定的防洪标准和湖泊保护方案的要求，有计划地退田还湖", ""⟩
theorem rule_b88a6d440bb4_15 (e) :
    evaluate check_b88a6d440bb4_15 e = .opposed ↔ Violated check_b88a6d440bb4_15 e :=
  conflict_iff _ _
example : tests check_b88a6d440bb4_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第十七条（节选）　湖泊水位低于最低水位线时，不得擅自向湖外调水；
分句条件禁止
-/
def check_b88a6d440bb4_17 : Branch := ⟨.b, "湖泊水位低于最低水位线时", "", "擅自向湖外调水", ""⟩
theorem rule_b88a6d440bb4_17 (e) :
    evaluate check_b88a6d440bb4_17 e = .opposed ↔ Violated check_b88a6d440bb4_17 e :=
  conflict_iff _ _
example : tests check_b88a6d440bb4_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十四条（节选）　工程建设对湖泊水质、水量及防洪安全可能会造成影响的，应当采取预防措施；
分句条件义务
-/
def check_b88a6d440bb4_24 : Branch := ⟨.d, "工程建设对湖泊水质、水量及防洪安全可能会造成影响的", "", "采取预防措施", ""⟩
theorem rule_b88a6d440bb4_24 (e) :
    evaluate check_b88a6d440bb4_24 e = .opposed ↔ Violated check_b88a6d440bb4_24 e :=
  conflict_iff _ _
example : tests check_b88a6d440bb4_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十六条（节选）　在湖泊管理范围内从事旅游、体育活动的，应当符合湖泊保护方案，并依法报经批准。
条件下的两项义务
-/
def check_b88a6d440bb4_26 : Branch := ⟨.dd, "在湖泊管理范围内从事旅游、体育活动的", "", "符合湖泊保护方案", "依法报经批准"⟩
theorem rule_b88a6d440bb4_26 (e) :
    evaluate check_b88a6d440bb4_26 e = .opposed ↔ Violated check_b88a6d440bb4_26 e :=
  conflict_iff _ _
example : tests check_b88a6d440bb4_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第二十一条（节选）　没有条件恢复或者重建的，应当按照国家和省有关规定缴纳湿地恢复费。
分句条件义务
-/
def check_e416b85a7b66_21 : Branch := ⟨.d, "没有条件恢复或者重建的", "", "按照国家和省有关规定缴纳湿地恢复费", ""⟩
theorem rule_e416b85a7b66_21 (e) :
    evaluate check_e416b85a7b66_21 e = .opposed ↔ Violated check_e416b85a7b66_21 e :=
  conflict_iff _ _
example : tests check_e416b85a7b66_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第八条（节选）　进行新区开发、旧区改建和新建、改建、扩建大型建设项目的，应当按照燃气专项规划和城市详细规划，配套建设相应的燃气设施；
分句条件义务
-/
def check_ed4cfe40233d_8 : Branch := ⟨.d, "进行新区开发、旧区改建和新建、改建、扩建大型建设项目的", "", "按照燃气专项规划和城市详细规划，配套建设相应的燃气设施", ""⟩
theorem rule_ed4cfe40233d_8 (e) :
    evaluate check_ed4cfe40233d_8 e = .opposed ↔ Violated check_ed4cfe40233d_8 e :=
  conflict_iff _ _
example : tests check_ed4cfe40233d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十条（节选）　从事燃气工程勘察、设计、施工、监理活动的，应当依法取得相应等级的资质证书，并在其资质等级许可的范围内承揽燃气工程。
条件下的两项义务
-/
def check_ed4cfe40233d_10 : Branch := ⟨.dd, "从事燃气工程勘察、设计、施工、监理活动的", "", "依法取得相应等级的资质证书", "在其资质等级许可的范围内承揽燃气工程"⟩
theorem rule_ed4cfe40233d_10 (e) :
    evaluate check_ed4cfe40233d_10 e = .opposed ↔ Violated check_ed4cfe40233d_10 e :=
  conflict_iff _ _
example : tests check_ed4cfe40233d_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第二十九条（节选）　燃气经营企业发现用户存在违法用气行为的，应当要求用户进行整改；
分句条件义务
-/
def check_ed4cfe40233d_29 : Branch := ⟨.d, "燃气经营企业发现用户存在违法用气行为的", "", "要求用户进行整改", ""⟩
theorem rule_ed4cfe40233d_29 (e) :
    evaluate check_ed4cfe40233d_29 e = .opposed ↔ Violated check_ed4cfe40233d_29 e :=
  conflict_iff _ _
example : tests check_ed4cfe40233d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第三十条（节选）　新建居民住宅使用管道燃气的，应当安装燃气泄漏报警切断装置；
分句条件义务
-/
def check_ed4cfe40233d_30 : Branch := ⟨.d, "新建居民住宅使用管道燃气的", "", "安装燃气泄漏报警切断装置", ""⟩
theorem rule_ed4cfe40233d_30 (e) :
    evaluate check_ed4cfe40233d_30 e = .opposed ↔ Violated check_ed4cfe40233d_30 e :=
  conflict_iff _ _
example : tests check_ed4cfe40233d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第三十七条（节选）　发现安全隐患的，应当及时通知有关单位和个人限期消除。
分句条件义务
-/
def check_ed4cfe40233d_37 : Branch := ⟨.d, "发现安全隐患的", "", "及时通知有关单位和个人限期消除", ""⟩
theorem rule_ed4cfe40233d_37 (e) :
    evaluate check_ed4cfe40233d_37 e = .opposed ↔ Violated check_ed4cfe40233d_37 e :=
  conflict_iff _ _
example : tests check_ed4cfe40233d_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第三十九条（节选）　燃气经营企业接到事故隐患告知后，应当立即组织抢险抢修，并按照规定报告当地燃气管理部门和其他有关部门。
条件下的两项义务
-/
def check_ed4cfe40233d_39 : Branch := ⟨.dd, "燃气经营企业接到事故隐患告知后", "", "立即组织抢险抢修", "按照规定报告当地燃气管理部门和其他有关部门"⟩
theorem rule_ed4cfe40233d_39 (e) :
    evaluate check_ed4cfe40233d_39 e = .opposed ↔ Violated check_ed4cfe40233d_39 e :=
  conflict_iff _ _
example : tests check_ed4cfe40233d_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十六条（节选）　建设单位在申请办理商品房预售许可证或者商品房现售备案前，应当将前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备的清单及其产权归属等资料报物业主管部门备案，并在商品房销售时将上述资料作为商品房买卖合同约定的内容。
条件下的两项义务
-/
def check_4a45af942e52_16 : Branch := ⟨.dd, "建设单位在申请办理商品房预售许可证或者商品房现售备案前", "", "将前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备的清单及其产权归属等资料报物业主管部门备案", "在商品房销售时将上述资料作为商品房买卖合同约定的内容"⟩
theorem rule_4a45af942e52_16 (e) :
    evaluate check_4a45af942e52_16 e = .opposed ↔ Violated check_4a45af942e52_16 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第二十七条（节选）　业主代表参加业主大会会议前，应当事先书面征求其所代表的业主意见，并将经业主本人签字的书面意见在业主大会会议上如实反映。
条件下的两项义务
-/
def check_4a45af942e52_27 : Branch := ⟨.dd, "业主代表参加业主大会会议前", "", "事先书面征求其所代表的业主意见", "将经业主本人签字的书面意见在业主大会会议上如实反映"⟩
theorem rule_4a45af942e52_27 (e) :
    evaluate check_4a45af942e52_27 e = .opposed ↔ Violated check_4a45af942e52_27 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第三十三条（节选）　不及时移交的，街道办事处、乡镇人民政府应当协调督促其移交。
分句条件义务
-/
def check_4a45af942e52_33 : Branch := ⟨.d, "不及时移交的", "街道办事处、乡镇人民政府", "协调督促其移交", ""⟩
theorem rule_4a45af942e52_33 (e) :
    evaluate check_4a45af942e52_33 e = .opposed ↔ Violated check_4a45af942e52_33 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第三十九条（节选）　业主或者物业使用人在住宅装饰装修工程开工前，应当告知物业服务人；
分句条件义务
-/
def check_4a45af942e52_39 : Branch := ⟨.d, "业主或者物业使用人在住宅装饰装修工程开工前", "", "告知物业服务人", ""⟩
theorem rule_4a45af942e52_39 (e) :
    evaluate check_4a45af942e52_39 e = .opposed ↔ Violated check_4a45af942e52_39 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十九条（节选）　业主委员会直接向业主收取物业服务费的，物业服务人应当予以协助。
分句条件义务
-/
def check_4a45af942e52_49 : Branch := ⟨.d, "业主委员会直接向业主收取物业服务费的", "物业服务人", "予以协助", ""⟩
theorem rule_4a45af942e52_49 (e) :
    evaluate check_4a45af942e52_49 e = .opposed ↔ Violated check_4a45af942e52_49 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十一条（节选）　实行酬金制收费方式的，物业服务人应当按照规定对物业服务的各项资金的收支建立台账，并接受业主委员会的核查。
条件下的两项义务
-/
def check_4a45af942e52_61 : Branch := ⟨.dd, "实行酬金制收费方式的", "物业服务人", "按照规定对物业服务的各项资金的收支建立台账", "接受业主委员会的核查"⟩
theorem rule_4a45af942e52_61 (e) :
    evaluate check_4a45af942e52_61 e = .opposed ↔ Violated check_4a45af942e52_61 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十五条（节选）　业主、业主大会、业主委员会、物业服务人、专业经营单位、建设单位之间因物业管理发生争议的，应当自行协商解决；
分句条件义务
-/
def check_4a45af942e52_75 : Branch := ⟨.d, "业主、业主大会、业主委员会、物业服务人、专业经营单位、建设单位之间因物业管理发生争议的", "", "自行协商解决", ""⟩
theorem rule_4a45af942e52_75 (e) :
    evaluate check_4a45af942e52_75 e = .opposed ↔ Violated check_4a45af942e52_75 e :=
  conflict_iff _ _
example : tests check_4a45af942e52_75 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第二十二条（节选）　开设特殊教育班的，应当根据学生的障碍类型和程度等合理确定班额。
分句条件义务
-/
def check_8055cd1bac91_22 : Branch := ⟨.d, "开设特殊教育班的", "", "根据学生的障碍类型和程度等合理确定班额", ""⟩
theorem rule_8055cd1bac91_22 (e) :
    evaluate check_8055cd1bac91_22 e = .opposed ↔ Violated check_8055cd1bac91_22 e :=
  conflict_iff _ _
example : tests check_8055cd1bac91_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十四条（节选）　生活垃圾收集、运输单位发现生活垃圾不符合分类要求的，应当要求相关单位和个人改正；
分句条件义务
-/
def check_199caf521fb5_24 : Branch := ⟨.d, "生活垃圾收集、运输单位发现生活垃圾不符合分类要求的", "", "要求相关单位和个人改正", ""⟩
theorem rule_199caf521fb5_24 (e) :
    evaluate check_199caf521fb5_24 e = .opposed ↔ Violated check_199caf521fb5_24 e :=
  conflict_iff _ _
example : tests check_199caf521fb5_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十五条（节选）　分期建设的，应当与首期工程同步交付使用。
分句条件义务
-/
def check_199caf521fb5_35 : Branch := ⟨.d, "分期建设的", "", "与首期工程同步交付使用", ""⟩
theorem rule_199caf521fb5_35 (e) :
    evaluate check_199caf521fb5_35 e = .opposed ↔ Violated check_199caf521fb5_35 e :=
  conflict_iff _ _
example : tests check_199caf521fb5_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十六条（节选）　确需跨越的，电力设施建设单位应当与房屋所有人达成补偿协议，并采取安全措施。
条件下的两项义务
-/
def check_eb386d22c9e8_26 : Branch := ⟨.dd, "确需跨越的", "电力设施建设单位", "与房屋所有人达成补偿协议", "采取安全措施"⟩
theorem rule_eb386d22c9e8_26 (e) :
    evaluate check_eb386d22c9e8_26 e = .opposed ↔ Violated check_eb386d22c9e8_26 e :=
  conflict_iff _ _
example : tests check_eb386d22c9e8_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十条（节选）　因自然灾害等原因造成断电事故的，供电企业应当按照国家有关规定及时抢修，尽快恢复正常供电。
分句条件义务
-/
def check_eb386d22c9e8_30 : Branch := ⟨.d, "因自然灾害等原因造成断电事故的", "供电企业", "按照国家有关规定及时抢修，尽快恢复正常供电", ""⟩
theorem rule_eb386d22c9e8_30 (e) :
    evaluate check_eb386d22c9e8_30 e = .opposed ↔ Violated check_eb386d22c9e8_30 e :=
  conflict_iff _ _
example : tests check_eb386d22c9e8_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十六条（节选）　省审计部门在制定年度预算执行审计计划时，应当及时向省人大财经委员会通报有关情况；
分句条件义务
-/
def check_effea198ecce_26 : Branch := ⟨.d, "省审计部门在制定年度预算执行审计计划时", "", "及时向省人大财经委员会通报有关情况", ""⟩
theorem rule_effea198ecce_26 (e) :
    evaluate check_effea198ecce_26 e = .opposed ↔ Violated check_effea198ecce_26 e :=
  conflict_iff _ _
example : tests check_effea198ecce_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第二十八条（节选）　调解不成的，应当依法作出行政裁决。
分句条件义务
-/
def check_b7e696fad17c_28 : Branch := ⟨.d, "调解不成的", "", "依法作出行政裁决", ""⟩
theorem rule_b7e696fad17c_28 (e) :
    evaluate check_b7e696fad17c_28 e = .opposed ↔ Violated check_b7e696fad17c_28 e :=
  conflict_iff _ _
example : tests check_b7e696fad17c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十一条（节选）　经审核符合城乡规划的，应当依法纳入当地城乡规划。
分句条件义务
-/
def check_f8adb0b432aa_11 : Branch := ⟨.d, "经审核符合城乡规划的", "", "依法纳入当地城乡规划", ""⟩
theorem rule_f8adb0b432aa_11 (e) :
    evaluate check_f8adb0b432aa_11 e = .opposed ↔ Violated check_f8adb0b432aa_11 e :=
  conflict_iff _ _
example : tests check_f8adb0b432aa_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十八条（节选）　管道建成后，管道企业应当按照国家有关规定进行竣工验收；
分句条件义务
-/
def check_f8adb0b432aa_18 : Branch := ⟨.d, "管道建成后", "管道企业", "按照国家有关规定进行竣工验收", ""⟩
theorem rule_f8adb0b432aa_18 (e) :
    evaluate check_f8adb0b432aa_18 e = .opposed ↔ Violated check_f8adb0b432aa_18 e :=
  conflict_iff _ _
example : tests check_f8adb0b432aa_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二十四条（节选）　管道停止运行、封存、报废的，管道企业应当采取必要的安全防护措施，并报管道所在地县级人民政府管道保护主管部门备案。
条件下的两项义务
-/
def check_f8adb0b432aa_24 : Branch := ⟨.dd, "管道停止运行、封存、报废的", "管道企业", "采取必要的安全防护措施", "报管道所在地县级人民政府管道保护主管部门备案"⟩
theorem rule_f8adb0b432aa_24 (e) :
    evaluate check_f8adb0b432aa_24 e = .opposed ↔ Violated check_f8adb0b432aa_24 e :=
  conflict_iff _ _
example : tests check_f8adb0b432aa_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二十六条（节选）　管道保护主管部门接到申请后，应当组织施工单位与管道企业协商确定管道保护措施和施工作业方案，并签订安全防护协议；
条件下的两项义务
-/
def check_f8adb0b432aa_26 : Branch := ⟨.dd, "管道保护主管部门接到申请后", "", "组织施工单位与管道企业协商确定管道保护措施和施工作业方案", "签订安全防护协议"⟩
theorem rule_f8adb0b432aa_26 (e) :
    evaluate check_f8adb0b432aa_26 e = .opposed ↔ Violated check_f8adb0b432aa_26 e :=
  conflict_iff _ _
example : tests check_f8adb0b432aa_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第三十四条（节选）　因施工作业、应急抢修或者其他原因减少油气输送量或者停止油气输送的，管道企业应当及时通知受影响的下游用户，并将作业时间和影响区域及时报告管道所在地县级人民政府管道保护主管部门。
条件下的两项义务
-/
def check_f8adb0b432aa_34 : Branch := ⟨.dd, "因施工作业、应急抢修或者其他原因减少油气输送量或者停止油气输送的", "管道企业", "及时通知受影响的下游用户", "将作业时间和影响区域及时报告管道所在地县级人民政府管道保护主管部门"⟩
theorem rule_f8adb0b432aa_34 (e) :
    evaluate check_f8adb0b432aa_34 e = .opposed ↔ Violated check_f8adb0b432aa_34 e :=
  conflict_iff _ _
example : tests check_f8adb0b432aa_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第四十六条（节选）　信用服务机构不得通过虚假宣传、承诺评价等级等方式承揽业务，不得对信用主体进行恶意评级评价。
两项禁止
-/
def check_f9a29fdd18d4_46 : Branch := ⟨.bb, "", "信用服务机构", "通过虚假宣传、承诺评价等级等方式承揽业务", "对信用主体进行恶意评级评价"⟩
theorem rule_f9a29fdd18d4_46 (e) :
    evaluate check_f9a29fdd18d4_46 e = .opposed ↔ Violated check_f9a29fdd18d4_46 e :=
  conflict_iff _ _
example : tests check_f9a29fdd18d4_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十条（节选）　发现未成年社区矫正对象有吸毒、赌博等违法行为的，应当按照规定及时报告。
分句条件义务
-/
def check_510e976a94a3_20 : Branch := ⟨.d, "发现未成年社区矫正对象有吸毒、赌博等违法行为的", "", "按照规定及时报告", ""⟩
theorem rule_510e976a94a3_20 (e) :
    evaluate check_510e976a94a3_20 e = .opposed ↔ Violated check_510e976a94a3_20 e :=
  conflict_iff _ _
example : tests check_510e976a94a3_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十五条（节选）　发现未成年社区矫正对象有文身或者吸毒、赌博等行为的，应当及时制止并予以劝诫。
分句条件义务
-/
def check_510e976a94a3_25 : Branch := ⟨.d, "发现未成年社区矫正对象有文身或者吸毒、赌博等行为的", "", "及时制止并予以劝诫", ""⟩
theorem rule_510e976a94a3_25 (e) :
    evaluate check_510e976a94a3_25 e = .opposed ↔ Violated check_510e976a94a3_25 e :=
  conflict_iff _ _
example : tests check_510e976a94a3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十六条（节选）　社区矫正机构、受委托的司法所工作人员在履行社区矫正工作职责时，应当出示统一制式的社区矫正工作证件表明身份，并规范着装。
条件下的两项义务
-/
def check_510e976a94a3_46 : Branch := ⟨.dd, "社区矫正机构、受委托的司法所工作人员在履行社区矫正工作职责时", "", "出示统一制式的社区矫正工作证件表明身份", "规范着装"⟩
theorem rule_510e976a94a3_46 (e) :
    evaluate check_510e976a94a3_46 e = .opposed ↔ Violated check_510e976a94a3_46 e :=
  conflict_iff _ _
example : tests check_510e976a94a3_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十三条（节选）　交通运输企业、配备校车的学校发现驾驶人员有吸毒行为的，应当责令其停止驾驶，并向公安机关报告。
条件下的两项义务
-/
def check_6858842852fa_33 : Branch := ⟨.dd, "交通运输企业、配备校车的学校发现驾驶人员有吸毒行为的", "", "责令其停止驾驶", "向公安机关报告"⟩
theorem rule_6858842852fa_33 (e) :
    evaluate check_6858842852fa_33 e = .opposed ↔ Violated check_6858842852fa_33 e :=
  conflict_iff _ _
example : tests check_6858842852fa_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十二条（节选）　因科研和育种等需要利用国务院或者省人民政府农业农村、林业主管部门设立的种质资源保护区、保护地和种质资源库中的种质资源的，应当向原设立机关提出申请；
分句条件义务
-/
def check_d9e5e12fe0d8_12 : Branch := ⟨.d, "因科研和育种等需要利用国务院或者省人民政府农业农村、林业主管部门设立的种质资源保护区、保护地和种质资源库中的种质资源的", "", "向原设立机关提出申请", ""⟩
theorem rule_d9e5e12fe0d8_12 (e) :
    evaluate check_d9e5e12fe0d8_12 e = .opposed ↔ Violated check_d9e5e12fe0d8_12 e :=
  conflict_iff _ _
example : tests check_d9e5e12fe0d8_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十三条（节选）　占用种质资源保护区、保护地或者种质资源库的，应当经原设立机关同意，并对涉及的种质资源妥善保护。
条件下的两项义务
-/
def check_d9e5e12fe0d8_13 : Branch := ⟨.dd, "占用种质资源保护区、保护地或者种质资源库的", "", "经原设立机关同意", "对涉及的种质资源妥善保护"⟩
theorem rule_d9e5e12fe0d8_13 (e) :
    evaluate check_d9e5e12fe0d8_13 e = .opposed ↔ Violated check_d9e5e12fe0d8_13 e :=
  conflict_iff _ _
example : tests check_d9e5e12fe0d8_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十一条（节选）　审定主要农作物品种时，应当进行品种试验；
分句条件义务
-/
def check_d9e5e12fe0d8_21 : Branch := ⟨.d, "审定主要农作物品种时", "", "进行品种试验", ""⟩
theorem rule_d9e5e12fe0d8_21 (e) :
    evaluate check_d9e5e12fe0d8_21 e = .opposed ↔ Violated check_d9e5e12fe0d8_21 e :=
  conflict_iff _ _
example : tests check_d9e5e12fe0d8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十二条（节选）　办理不动产权属登记时，不动产登记机构应当依照法律、法规的规定查验与该不动产相关的完税凭证、减免税凭证或者有关信息；
分句条件义务
-/
def check_9dc624140249_22 : Branch := ⟨.d, "办理不动产权属登记时", "不动产登记机构", "依照法律、法规的规定查验与该不动产相关的完税凭证、减免税凭证或者有关信息", ""⟩
theorem rule_9dc624140249_22 (e) :
    evaluate check_9dc624140249_22 e = .opposed ↔ Violated check_9dc624140249_22 e :=
  conflict_iff _ _
example : tests check_9dc624140249_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十三条（节选）　个人办理股权转让变更登记时，市场主体登记机关应当查验与该股权交易相关的个人所得税的完税凭证；
分句条件义务
-/
def check_9dc624140249_23 : Branch := ⟨.d, "个人办理股权转让变更登记时", "市场主体登记机关", "查验与该股权交易相关的个人所得税的完税凭证", ""⟩
theorem rule_9dc624140249_23 (e) :
    evaluate check_9dc624140249_23 e = .opposed ↔ Violated check_9dc624140249_23 e :=
  conflict_iff _ _
example : tests check_9dc624140249_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十五条（节选）　有关部门和单位无法提供税收协助的，应当说明理由。
分句条件义务
-/
def check_9dc624140249_25 : Branch := ⟨.d, "有关部门和单位无法提供税收协助的", "", "说明理由", ""⟩
theorem rule_9dc624140249_25 (e) :
    evaluate check_9dc624140249_25 e = .opposed ↔ Violated check_9dc624140249_25 e :=
  conflict_iff _ _
example : tests check_9dc624140249_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第四十二条（节选）　确需使用防腐剂、添加剂等的，应当符合国家有关强制性标准以及其他质量安全规定。
分句条件义务
-/
def check_3d89f5a2f877_42 : Branch := ⟨.d, "确需使用防腐剂、添加剂等的", "", "符合国家有关强制性标准以及其他质量安全规定", ""⟩
theorem rule_3d89f5a2f877_42 (e) :
    evaluate check_3d89f5a2f877_42 e = .opposed ↔ Violated check_3d89f5a2f877_42 e :=
  conflict_iff _ _
example : tests check_3d89f5a2f877_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十二条（节选）　精神障碍患者在康复期间病情复发的，应当帮助其转诊至精神卫生医疗机构。
分句条件义务
-/
def check_2ea357cf28ea_32 : Branch := ⟨.d, "精神障碍患者在康复期间病情复发的", "", "帮助其转诊至精神卫生医疗机构", ""⟩
theorem rule_2ea357cf28ea_32 (e) :
    evaluate check_2ea357cf28ea_32 e = .opposed ↔ Violated check_2ea357cf28ea_32 e :=
  conflict_iff _ _
example : tests check_2ea357cf28ea_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四十五条（节选）　社区随访人员发现严重精神障碍患者失访、拒访的，应当及时报告乡镇人民政府、街道办事处,并通报精神疾病预防控制机构和公安机关。
分句条件义务
-/
def check_2ea357cf28ea_45 : Branch := ⟨.d, "社区随访人员发现严重精神障碍患者失访、拒访的", "", "及时报告乡镇人民政府、街道办事处,并通报精神疾病预防控制机构和公安机关", ""⟩
theorem rule_2ea357cf28ea_45 (e) :
    evaluate check_2ea357cf28ea_45 e = .opposed ↔ Violated check_2ea357cf28ea_45 e :=
  conflict_iff _ _
example : tests check_2ea357cf28ea_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十一条（节选）　开展公开募捐的，应当定期在民政部统一的信息平台公布公开募捐款物的收入和使用情况；
分句条件义务
-/
def check_4a2b9f1a077d_41 : Branch := ⟨.d, "开展公开募捐的", "", "定期在民政部统一的信息平台公布公开募捐款物的收入和使用情况", ""⟩
theorem rule_4a2b9f1a077d_41 (e) :
    evaluate check_4a2b9f1a077d_41 e = .opposed ↔ Violated check_4a2b9f1a077d_41 e :=
  conflict_iff _ _
example : tests check_4a2b9f1a077d_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十九条（节选）　医疗、急救机构应当及时接收、救治老年病人，不得拒绝诊治；
义务与禁止
-/
def check_e3e16226b9ab_29 : Branch := ⟨.db, "", "医疗、急救机构", "及时接收、救治老年病人", "拒绝诊治"⟩
theorem rule_e3e16226b9ab_29 (e) :
    evaluate check_e3e16226b9ab_29 e = .opposed ↔ Violated check_e3e16226b9ab_29 e :=
  conflict_iff _ _
example : tests check_e3e16226b9ab_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第二十五条（节选）　老年教育机构不得发布虚假招生简章或者广告骗取钱财，不得歧视或者拒绝接收具有接受教育能力的残疾老年人入学。
两项禁止
-/
def check_eee2441a15a0_25 : Branch := ⟨.bb, "", "老年教育机构", "发布虚假招生简章或者广告骗取钱财", "歧视或者拒绝接收具有接受教育能力的残疾老年人入学"⟩
theorem rule_eee2441a15a0_25 (e) :
    evaluate check_eee2441a15a0_25 e = .opposed ↔ Violated check_eee2441a15a0_25 e :=
  conflict_iff _ _
example : tests check_eee2441a15a0_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第三十条（节选）　老年教育机构不得开展妨碍正常教学秩序的商业活动，不得以养生、保健、投资、收藏等名义开展营利性讲座培训等活动。
两项禁止
-/
def check_eee2441a15a0_30 : Branch := ⟨.bb, "", "老年教育机构", "开展妨碍正常教学秩序的商业活动", "以养生、保健、投资、收藏等名义开展营利性讲座培训等活动"⟩
theorem rule_eee2441a15a0_30 (e) :
    evaluate check_eee2441a15a0_30 e = .opposed ↔ Violated check_eee2441a15a0_30 e :=
  conflict_iff _ _
example : tests check_eee2441a15a0_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第四十二条（节选）　符合国家规定条件的，应当予以减免；
分句条件义务
-/
def check_e10d17b81038_42 : Branch := ⟨.d, "符合国家规定条件的", "", "予以减免", ""⟩
theorem rule_e10d17b81038_42 (e) :
    evaluate check_e10d17b81038_42 e = .opposed ↔ Violated check_e10d17b81038_42 e :=
  conflict_iff _ _
example : tests check_e10d17b81038_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第十条（节选）　涉及有害作业的建设项目立项时，建设单位必须同时提交职业危害预评价报告；
分句条件义务
-/
def check_35c975c35eb8_10 : Branch := ⟨.d, "涉及有害作业的建设项目立项时", "建设单位", "同时提交职业危害预评价报告", ""⟩
theorem rule_35c975c35eb8_10 (e) :
    evaluate check_35c975c35eb8_10 e = .opposed ↔ Violated check_35c975c35eb8_10 e :=
  conflict_iff _ _
example : tests check_35c975c35eb8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第三十二条（节选）　用人单位应当给予协助，不得拒绝、阻碍检查。
义务与禁止
-/
def check_35c975c35eb8_32 : Branch := ⟨.db, "", "用人单位", "给予协助", "拒绝、阻碍检查"⟩
theorem rule_35c975c35eb8_32 (e) :
    evaluate check_35c975c35eb8_32 e = .opposed ↔ Violated check_35c975c35eb8_32 e :=
  conflict_iff _ _
example : tests check_35c975c35eb8_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第七条（节选）　有关部门收到检举、控告后，应当及时调查处理。
分句条件义务
-/
def check_9575b7730ced_7 : Branch := ⟨.d, "有关部门收到检举、控告后", "", "及时调查处理", ""⟩
theorem rule_9575b7730ced_7 (e) :
    evaluate check_9575b7730ced_7 e = .opposed ↔ Violated check_9575b7730ced_7 e :=
  conflict_iff _ _
example : tests check_9575b7730ced_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十一条（节选）　用水单位应当加强节水设施运行维护管理，不得擅自停止使用节水设施。
义务与禁止
-/
def check_227739402b9a_21 : Branch := ⟨.db, "", "用水单位", "加强节水设施运行维护管理", "擅自停止使用节水设施"⟩
theorem rule_227739402b9a_21 (e) :
    evaluate check_227739402b9a_21 e = .opposed ↔ Violated check_227739402b9a_21 e :=
  conflict_iff _ _
example : tests check_227739402b9a_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十二条（节选）　有两类以上不同水源、不同用途取用水的，应当按照规定分别安装计量设施；
分句条件义务
-/
def check_227739402b9a_22 : Branch := ⟨.d, "有两类以上不同水源、不同用途取用水的", "", "按照规定分别安装计量设施", ""⟩
theorem rule_227739402b9a_22 (e) :
    evaluate check_227739402b9a_22 e = .opposed ↔ Violated check_227739402b9a_22 e :=
  conflict_iff _ _
example : tests check_227739402b9a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十六条（节选）　产生的尾水具备条件的，应当进行回收利用。
分句条件义务
-/
def check_227739402b9a_26 : Branch := ⟨.d, "产生的尾水具备条件的", "", "进行回收利用", ""⟩
theorem rule_227739402b9a_26 (e) :
    evaluate check_227739402b9a_26 e = .opposed ↔ Violated check_227739402b9a_26 e :=
  conflict_iff _ _
example : tests check_227739402b9a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十九条（节选）　已建成的灌溉设施不符合节水灌溉标准的，应当限期进行节水改造。
分句条件义务
-/
def check_227739402b9a_29 : Branch := ⟨.d, "已建成的灌溉设施不符合节水灌溉标准的", "", "限期进行节水改造", ""⟩
theorem rule_227739402b9a_29 (e) :
    evaluate check_227739402b9a_29 e = .opposed ↔ Violated check_227739402b9a_29 e :=
  conflict_iff _ _
example : tests check_227739402b9a_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第二十二条（节选）　已经开工建设的，应当责令停止施工、限期改正；
分句条件义务
-/
def check_62624f09fc8b_22 : Branch := ⟨.d, "已经开工建设的", "", "责令停止施工、限期改正", ""⟩
theorem rule_62624f09fc8b_22 (e) :
    evaluate check_62624f09fc8b_22 e = .opposed ↔ Violated check_62624f09fc8b_22 e :=
  conflict_iff _ _
example : tests check_62624f09fc8b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三十条（节选）　能源生产经营单位不得无偿或者低于市场价格向本单位职工提供能源，不得对本单位职工按能源消费量给予补贴。
两项禁止
-/
def check_62624f09fc8b_30 : Branch := ⟨.bb, "", "能源生产经营单位", "无偿或者低于市场价格向本单位职工提供能源", "对本单位职工按能源消费量给予补贴"⟩
theorem rule_62624f09fc8b_30 (e) :
    evaluate check_62624f09fc8b_30 e = .opposed ↔ Violated check_62624f09fc8b_30 e :=
  conflict_iff _ _
example : tests check_62624f09fc8b_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十条（节选）　对不符合运输条件要求的，应当拒绝接收。
分句条件义务
-/
def check_e5fa8420741b_10 : Branch := ⟨.d, "对不符合运输条件要求的", "", "拒绝接收", ""⟩
theorem rule_e5fa8420741b_10 (e) :
    evaluate check_e5fa8420741b_10 e = .opposed ↔ Violated check_e5fa8420741b_10 e :=
  conflict_iff _ _
example : tests check_e5fa8420741b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十条（节选）　著作权人以其著作权中的财产权出质作为债权担保的，应当与质权人订立著作权质押合同，并按照规定到国家著作权行政管理部门办理合同登记手续。
条件下的两项义务
-/
def check_db26ec271489_10 : Branch := ⟨.dd, "著作权人以其著作权中的财产权出质作为债权担保的", "", "与质权人订立著作权质押合同", "按照规定到国家著作权行政管理部门办理合同登记手续"⟩
theorem rule_db26ec271489_10 (e) :
    evaluate check_db26ec271489_10 e = .opposed ↔ Violated check_db26ec271489_10 e :=
  conflict_iff _ _
example : tests check_db26ec271489_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
