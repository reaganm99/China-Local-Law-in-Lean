import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十五条（节选）　校园内突发公共卫生事件时，应当按照规定立即向有关部门报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5c6ea98f137_25 : Rule :=
  ⟨"校园内突发公共卫生事件时，", "本分句依上下文确定的适用主体", "", "按照规定立即向有关部门报告", .duty⟩
theorem rule_a5c6ea98f137_25 (e : Evidence) :
    review check_a5c6ea98f137_25 e = outcome check_a5c6ea98f137_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5c6ea98f137_25.context = .yes ∧ e.party check_a5c6ea98f137_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5c6ea98f137_25.action = .yes ∧ qualification check_a5c6ea98f137_25 e = .yes :=
  review_iff check_a5c6ea98f137_25 e
example : tests check_a5c6ea98f137_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第二十条（节选）　报名但未被确定参加听证会的公民、法人和其他组织，可以通过书信、电话、传真、电子邮件等方式向听证机构反映其意见。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a407cbedce81_20 : Rule :=
  ⟨"报名但未被确定参加听证会的公民、法人和其他组织，", "本分句依上下文确定的适用主体", "", "通过书信、电话、传真、电子邮件等方式向听证机构反映其意见", .choice⟩
theorem rule_a407cbedce81_20 (e : Evidence) :
    review check_a407cbedce81_20 e = outcome check_a407cbedce81_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a407cbedce81_20.context = .yes ∧ e.party check_a407cbedce81_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a407cbedce81_20.action = .yes ∧ qualification check_a407cbedce81_20 e = .yes :=
  review_iff check_a407cbedce81_20 e
example : tests check_a407cbedce81_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十条（节选）　对规范性文件没有上位法依据，但是符合法治原则、改革方向的创新性规定，应当予以支持。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8449a05defa_40 : Rule :=
  ⟨"对规范性文件没有上位法依据，但是符合法治原则、改革方向的创新性规定，", "本分句依上下文确定的适用主体", "", "予以支持", .duty⟩
theorem rule_d8449a05defa_40 (e : Evidence) :
    review check_d8449a05defa_40 e = outcome check_d8449a05defa_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8449a05defa_40.context = .yes ∧ e.party check_d8449a05defa_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8449a05defa_40.action = .yes ∧ qualification check_d8449a05defa_40 e = .yes :=
  review_iff check_d8449a05defa_40 e
example : tests check_d8449a05defa_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十六条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当组建安全生产专家库，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2c9bd9d35166_56 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府负有安全生产监督管理职责的部门", "", "组建安全生产专家库", .duty⟩
theorem rule_2c9bd9d35166_56 (e : Evidence) :
    review check_2c9bd9d35166_56 e = outcome check_2c9bd9d35166_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_56.context = .yes ∧ e.party check_2c9bd9d35166_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_56.action = .yes ∧ qualification check_2c9bd9d35166_56 e = .yes :=
  review_iff check_2c9bd9d35166_56 e
example : tests check_2c9bd9d35166_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十四条（节选）　生产、销售用于未成年人的食品、药品、玩具、用具和游戏游艺设备、游乐设施等，应当符合国家或者行业标准，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48f5db816f89_44 : Rule :=
  ⟨"生产、销售用于未成年人的食品、药品、玩具、用具和游戏游艺设备、游乐设施等，", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准", .duty⟩
theorem rule_48f5db816f89_44 (e : Evidence) :
    review check_48f5db816f89_44 e = outcome check_48f5db816f89_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_44.context = .yes ∧ e.party check_48f5db816f89_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_44.action = .yes ∧ qualification check_48f5db816f89_44 e = .yes :=
  review_iff check_48f5db816f89_44 e
example : tests check_48f5db816f89_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十九条（节选）　经营者难以判明购买者是否是未成年人的，应当要求其出示身份证件。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48f5db816f89_49 : Rule :=
  ⟨"经营者难以判明购买者是否是未成年人的，", "本分句依上下文确定的适用主体", "", "要求其出示身份证件", .duty⟩
theorem rule_48f5db816f89_49 (e : Evidence) :
    review check_48f5db816f89_49 e = outcome check_48f5db816f89_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_49.context = .yes ∧ e.party check_48f5db816f89_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_49.action = .yes ∧ qualification check_48f5db816f89_49 e = .yes :=
  review_iff check_48f5db816f89_49 e
example : tests check_48f5db816f89_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十四条（节选）　省人民政府林业主管部门应当按照森林分类经营管理、保护优先、注重效率和效益等原则，制定相应的林木采伐技术规程。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f705b04fed9c_44 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府林业主管部门", "", "按照森林分类经营管理、保护优先、注重效率和效益等原则，制定相应的林木采伐技术规程", .duty⟩
theorem rule_f705b04fed9c_44 (e : Evidence) :
    review check_f705b04fed9c_44 e = outcome check_f705b04fed9c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f705b04fed9c_44.context = .yes ∧ e.party check_f705b04fed9c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f705b04fed9c_44.action = .yes ∧ qualification check_f705b04fed9c_44 e = .yes :=
  review_iff check_f705b04fed9c_44 e
example : tests check_f705b04fed9c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十二条（节选）　不得使用无产品标签、无生产许可证、无产品质量标准、无产品质量检验合格证的饲料、饲料添加剂，以及无产品批准文号的饲料添加剂、添加剂预混合饲料，从事养殖生产。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_390c586843c6_12 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用无产品标签、无生产许可证、无产品质量标准、无产品质量检验合格证的饲料、饲料添加剂，以及无产品批准文号的饲料添加剂、添加剂预混合饲料，从事养殖生产", .ban⟩
theorem rule_390c586843c6_12 (e : Evidence) :
    review check_390c586843c6_12 e = outcome check_390c586843c6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_390c586843c6_12.context = .yes ∧ e.party check_390c586843c6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390c586843c6_12.action = .yes ∧ qualification check_390c586843c6_12 e = .yes :=
  review_iff check_390c586843c6_12 e
example : tests check_390c586843c6_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第九条（节选）　矿山安全检测、检验机构，必须取得省劳动行政主管部门颁发的资格证书，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_921601252106_9 : Rule :=
  ⟨"矿山安全检测、检验机构，", "本分句依上下文确定的适用主体", "", "取得省劳动行政主管部门颁发的资格证书", .duty⟩
theorem rule_921601252106_9 (e : Evidence) :
    review check_921601252106_9 e = outcome check_921601252106_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_921601252106_9.context = .yes ∧ e.party check_921601252106_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_921601252106_9.action = .yes ∧ qualification check_921601252106_9 e = .yes :=
  review_iff check_921601252106_9 e
example : tests check_921601252106_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十条（节选）　通过互联网等信息网络传播广播电视节目，应当转播广播电台、电视台播出的广播电视节目，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f2d1f22e0c42_30 : Rule :=
  ⟨"通过互联网等信息网络传播广播电视节目，", "本分句依上下文确定的适用主体", "", "转播广播电台、电视台播出的广播电视节目", .duty⟩
theorem rule_f2d1f22e0c42_30 (e : Evidence) :
    review check_f2d1f22e0c42_30 e = outcome check_f2d1f22e0c42_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2d1f22e0c42_30.context = .yes ∧ e.party check_f2d1f22e0c42_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2d1f22e0c42_30.action = .yes ∧ qualification check_f2d1f22e0c42_30 e = .yes :=
  review_iff check_f2d1f22e0c42_30 e
example : tests check_f2d1f22e0c42_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十二条（节选）　在审定新兵前，对遭受严重自然灾害或者有其他特殊情况确需调整征兵任务的地区，可以酌情调整征兵任务。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9888a05829f_12 : Rule :=
  ⟨"在审定新兵前，对遭受严重自然灾害或者有其他特殊情况确需调整征兵任务的地区，", "本分句依上下文确定的适用主体", "", "酌情调整征兵任务", .choice⟩
theorem rule_f9888a05829f_12 (e : Evidence) :
    review check_f9888a05829f_12 e = outcome check_f9888a05829f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_12.context = .yes ∧ e.party check_f9888a05829f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_12.action = .yes ∧ qualification check_f9888a05829f_12 e = .yes :=
  review_iff check_f9888a05829f_12 e
example : tests check_f9888a05829f_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十五条（节选）　接到报告的人民政府还应当组织有关部门、森林经营单位和个人采取必要的控制措施，立即封锁，及时扑灭。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_633c78c6f876_15 : Rule :=
  ⟨"接到报告的人民政府还", "本分句依上下文确定的适用主体", "", "组织有关部门、森林经营单位和个人采取必要的控制措施，立即封锁，及时扑灭", .duty⟩
theorem rule_633c78c6f876_15 (e : Evidence) :
    review check_633c78c6f876_15 e = outcome check_633c78c6f876_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_633c78c6f876_15.context = .yes ∧ e.party check_633c78c6f876_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_633c78c6f876_15.action = .yes ∧ qualification check_633c78c6f876_15 e = .yes :=
  review_iff check_633c78c6f876_15 e
example : tests check_633c78c6f876_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十九条（节选）　人民法院、人民检察院应当规范司法活动，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a64da2d4846_19 : Rule :=
  ⟨"本条适用范围与共同条件", "人民法院、人民检察院", "", "规范司法活动", .duty⟩
theorem rule_0a64da2d4846_19 (e : Evidence) :
    review check_0a64da2d4846_19 e = outcome check_0a64da2d4846_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a64da2d4846_19.context = .yes ∧ e.party check_0a64da2d4846_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a64da2d4846_19.action = .yes ∧ qualification check_0a64da2d4846_19 e = .yes :=
  review_iff check_0a64da2d4846_19 e
example : tests check_0a64da2d4846_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第五条（节选）　禁止非医学需要选择性别的终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53e39423bf9b_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非医学需要选择性别的终止妊娠", .ban⟩
theorem rule_53e39423bf9b_5 (e : Evidence) :
    review check_53e39423bf9b_5 e = outcome check_53e39423bf9b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e39423bf9b_5.context = .yes ∧ e.party check_53e39423bf9b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e39423bf9b_5.action = .yes ∧ qualification check_53e39423bf9b_5 e = .yes :=
  review_iff check_53e39423bf9b_5 e
example : tests check_53e39423bf9b_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十九条（节选）　不能出示的，有关单位不得为其提供运输、仓储等服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1856cfe5cbc9_19 : Rule :=
  ⟨"不能出示的", "有关单位", "", "为其提供运输、仓储等服务", .ban⟩
theorem rule_1856cfe5cbc9_19 (e : Evidence) :
    review check_1856cfe5cbc9_19 e = outcome check_1856cfe5cbc9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1856cfe5cbc9_19.context = .yes ∧ e.party check_1856cfe5cbc9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1856cfe5cbc9_19.action = .yes ∧ qualification check_1856cfe5cbc9_19 e = .yes :=
  review_iff check_1856cfe5cbc9_19 e
example : tests check_1856cfe5cbc9_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十条（节选）　因从事地质勘探、科学考察等活动确需离开道路在草原上行驶的，应当事先向所在地县（市、区）人民政府草原行政主管部门报告行驶区域和行驶路线，并按照报告的行驶区域和行驶路线在草原上行驶。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5b8b8f54d7cc_30 : Rule :=
  ⟨"因从事地质勘探、科学考察等活动确需离开道路在草原上行驶的，", "本分句依上下文确定的适用主体", "", "事先向所在地县（市、区）人民政府草原行政主管部门报告行驶区域和行驶路线，并按照报告的行驶区域和行驶路线在草原上行驶", .duty⟩
theorem rule_5b8b8f54d7cc_30 (e : Evidence) :
    review check_5b8b8f54d7cc_30 e = outcome check_5b8b8f54d7cc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b8b8f54d7cc_30.context = .yes ∧ e.party check_5b8b8f54d7cc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b8b8f54d7cc_30.action = .yes ∧ qualification check_5b8b8f54d7cc_30 e = .yes :=
  review_iff check_5b8b8f54d7cc_30 e
example : tests check_5b8b8f54d7cc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十七条（节选）　禁止任何个人非法越界。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ee18854a5aa_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何个人非法越界", .ban⟩
theorem rule_1ee18854a5aa_17 (e : Evidence) :
    review check_1ee18854a5aa_17 e = outcome check_1ee18854a5aa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee18854a5aa_17.context = .yes ∧ e.party check_1ee18854a5aa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee18854a5aa_17.action = .yes ∧ qualification check_1ee18854a5aa_17 e = .yes :=
  review_iff check_1ee18854a5aa_17 e
example : tests check_1ee18854a5aa_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第七十八条（节选）　不得有抢夺方向盘、变速杆等操纵装置，殴打、拉拽驾驶员或者有其他妨害安全驾驶的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_00d78b626194_78 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "有抢夺方向盘、变速杆等操纵装置，殴打、拉拽驾驶员或者有其他妨害安全驾驶的行为", .ban⟩
theorem rule_00d78b626194_78 (e : Evidence) :
    review check_00d78b626194_78 e = outcome check_00d78b626194_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_78.context = .yes ∧ e.party check_00d78b626194_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_78.action = .yes ∧ qualification check_00d78b626194_78 e = .yes :=
  review_iff check_00d78b626194_78 e
example : tests check_00d78b626194_78 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第十六条（节选）　不得单方面变更或者解除与其订立的劳动合同，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b260650b176f_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "单方面变更或者解除与其订立的劳动合同", .ban⟩
theorem rule_b260650b176f_16 (e : Evidence) :
    review check_b260650b176f_16 e = outcome check_b260650b176f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b260650b176f_16.context = .yes ∧ e.party check_b260650b176f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b260650b176f_16.action = .yes ∧ qualification check_b260650b176f_16 e = .yes :=
  review_iff check_b260650b176f_16 e
example : tests check_b260650b176f_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
