import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十五条（节选）　从事农业机械维修经营，应当有必要的维修场地，有必要的维修设施、设备和检测仪器，有相应的维修技术人员，有安全防护和环境保护措施。
同一事项的主体范围与履行义务
-/
def check_7e82613b92be_15 : Rule :=
  ⟨"从事农业机械维修经营", "依原条核实的行为主体或事项", "", "有必要的维修场地，有必要的维修设施、设备和检测仪器，有相应的维修技术人员，有安全防护和环境保护措施", .duty⟩
theorem rule_7e82613b92be_15 (e : Evidence) :
    review check_7e82613b92be_15 e = outcome check_7e82613b92be_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e82613b92be_15.context = .yes ∧ e.party check_7e82613b92be_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e82613b92be_15.action = .yes ∧ qualification check_7e82613b92be_15 e = .yes :=
  review_iff check_7e82613b92be_15 e
example : tests check_7e82613b92be_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十一条（节选）　各级人民政府应当将消防安全布局、消防队（站）、消防供水、消防通道、消防通信、消防装备等公共消防设施的建设纳入国土空间规划，并负责组织实施。
同一事项的主体范围与履行义务
-/
def check_c603a37ff111_11 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "各级人民政府", "", "将消防安全布局、消防队（站）、消防供水、消防通道、消防通信、消防装备等公共消防设施的建设纳入国土空间规划，并负责组织实施", .duty⟩
theorem rule_c603a37ff111_11 (e : Evidence) :
    review check_c603a37ff111_11 e = outcome check_c603a37ff111_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_11.context = .yes ∧ e.party check_c603a37ff111_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_11.action = .yes ∧ qualification check_c603a37ff111_11 e = .yes :=
  review_iff check_c603a37ff111_11 e
example : tests check_c603a37ff111_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十九条（节选）　自动消防设施和防排烟系统等技术性能较高的消防设施，应当由有资质的单位安装，并定期检测。
同一事项的主体范围与履行义务
-/
def check_c603a37ff111_19 : Rule :=
  ⟨"自动消防设施和防排烟系统等技术性能较高的消防设施", "依原条核实的行为主体或事项", "", "由有资质的单位安装，并定期检测", .duty⟩
theorem rule_c603a37ff111_19 (e : Evidence) :
    review check_c603a37ff111_19 e = outcome check_c603a37ff111_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_19.context = .yes ∧ e.party check_c603a37ff111_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_19.action = .yes ∧ qualification check_c603a37ff111_19 e = .yes :=
  review_iff check_c603a37ff111_19 e
example : tests check_c603a37ff111_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第八条（节选）　（三）观测场围栏与公路路基近边沿距离为三十米以上，观测场四周十米范围内，不得种植一米以上的高杆作物；
同一事项的主体范围与禁止行为
-/
def check_4f0ce48c8e81_8 : Rule :=
  ⟨"（三）观测场围栏与公路路基近边沿距离为三十米以上，观测场四周十米范围内", "依原条核实的行为主体或事项", "", "种植一米以上的高杆作物", .ban⟩
theorem rule_4f0ce48c8e81_8 (e : Evidence) :
    review check_4f0ce48c8e81_8 e = outcome check_4f0ce48c8e81_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_8.context = .yes ∧ e.party check_4f0ce48c8e81_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_8.action = .yes ∧ qualification check_4f0ce48c8e81_8 e = .yes :=
  review_iff check_4f0ce48c8e81_8 e
example : tests check_4f0ce48c8e81_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十九条（节选）　电力管理部门对报批的安全防护方案，应当在五日内作出答复。
同一事项的主体范围与履行义务
-/
def check_cde6c0e0527e_29 : Rule :=
  ⟨"电力管理部门对报批的安全防护方案", "依原条核实的行为主体或事项", "", "在五日内作出答复", .duty⟩
theorem rule_cde6c0e0527e_29 (e : Evidence) :
    review check_cde6c0e0527e_29 e = outcome check_cde6c0e0527e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_29.context = .yes ∧ e.party check_cde6c0e0527e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_29.action = .yes ∧ qualification check_cde6c0e0527e_29 e = .yes :=
  review_iff check_cde6c0e0527e_29 e
example : tests check_cde6c0e0527e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十二条（节选）　将科协系统优秀的学术成果纳入人民政府奖励系列，并可以作为科学技术工作者评审专业技术职务任职资格的依据之一；
同一事项的主体范围与选择办理
-/
def check_ae48ca3e0447_22 : Rule :=
  ⟨"将科协系统优秀的学术成果纳入人民政府奖励系列，并", "依原条核实的行为主体或事项", "", "作为科学技术工作者评审专业技术职务任职资格的依据之一", .choice⟩
theorem rule_ae48ca3e0447_22 (e : Evidence) :
    review check_ae48ca3e0447_22 e = outcome check_ae48ca3e0447_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae48ca3e0447_22.context = .yes ∧ e.party check_ae48ca3e0447_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae48ca3e0447_22.action = .yes ∧ qualification check_ae48ca3e0447_22 e = .yes :=
  review_iff check_ae48ca3e0447_22 e
example : tests check_ae48ca3e0447_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十三条（节选）　利用财政性资金设立的科研机构、高等学校、职业学校，在不违反保密相关规定的前提下，有条件的应当向公众开放科技基础设施和科技资源，为公众了解、认识、参与科学研究活动提供便利。
同一事项的主体范围与履行义务
-/
def check_01dabb1abfae_43 : Rule :=
  ⟨"利用财政性资金设立的科研机构、高等学校、职业学校，在不违反保密相关规定的前提下，有条件的", "依原条核实的行为主体或事项", "", "向公众开放科技基础设施和科技资源，为公众了解、认识、参与科学研究活动提供便利", .duty⟩
theorem rule_01dabb1abfae_43 (e : Evidence) :
    review check_01dabb1abfae_43 e = outcome check_01dabb1abfae_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_43.context = .yes ∧ e.party check_01dabb1abfae_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_43.action = .yes ∧ qualification check_01dabb1abfae_43 e = .yes :=
  review_iff check_01dabb1abfae_43 e
example : tests check_01dabb1abfae_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三条（节选）　对见义勇为人员的奖励和保护，应当公开、公平、公正、及时，坚持党的领导、政府主导、社会协同、公众参与，精神激励与物质奖励相结合，抚恤优待与社会保障相结合的原则。
同一事项的主体范围与履行义务
-/
def check_d13b2347e786_3 : Rule :=
  ⟨"对见义勇为人员的奖励和保护", "依原条核实的行为主体或事项", "", "公开、公平、公正、及时，坚持党的领导、政府主导、社会协同、公众参与，精神激励与物质奖励相结合，抚恤优待与社会保障相结合的原则", .duty⟩
theorem rule_d13b2347e786_3 (e : Evidence) :
    review check_d13b2347e786_3 e = outcome check_d13b2347e786_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d13b2347e786_3.context = .yes ∧ e.party check_d13b2347e786_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d13b2347e786_3.action = .yes ∧ qualification check_d13b2347e786_3 e = .yes :=
  review_iff check_d13b2347e786_3 e
example : tests check_d13b2347e786_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十五条（节选）　（五）不得牵引轮式专用机械车及其他轮式机械。
同一事项的主体范围与禁止行为
-/
def check_50e39f718b2e_45 : Rule :=
  ⟨"（五）", "依原条核实的行为主体或事项", "", "牵引轮式专用机械车及其他轮式机械", .ban⟩
theorem rule_50e39f718b2e_45 (e : Evidence) :
    review check_50e39f718b2e_45 e = outcome check_50e39f718b2e_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_45.context = .yes ∧ e.party check_50e39f718b2e_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_45.action = .yes ∧ qualification check_50e39f718b2e_45 e = .yes :=
  review_iff check_50e39f718b2e_45 e
example : tests check_50e39f718b2e_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十五条（节选）　禁止猎捕、杀害列为保护对象的野生动物。
同一事项的主体范围与禁止行为
-/
def check_0df778fd1941_15 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "猎捕、杀害列为保护对象的野生动物", .ban⟩
theorem rule_0df778fd1941_15 (e : Evidence) :
    review check_0df778fd1941_15 e = outcome check_0df778fd1941_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_15.context = .yes ∧ e.party check_0df778fd1941_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_15.action = .yes ∧ qualification check_0df778fd1941_15 e = .yes :=
  review_iff check_0df778fd1941_15 e
example : tests check_0df778fd1941_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十条（节选）　（二）食品使用无毒、无害、清洁的包装材料，不得使用不符合食品安全要求的材料包装直接入口的食品；
同一事项的主体范围与禁止行为
-/
def check_a1ca83c44c25_20 : Rule :=
  ⟨"（二）食品使用无毒、无害、清洁的包装材料", "依原条核实的行为主体或事项", "", "使用不符合食品安全要求的材料包装直接入口的食品", .ban⟩
theorem rule_a1ca83c44c25_20 (e : Evidence) :
    review check_a1ca83c44c25_20 e = outcome check_a1ca83c44c25_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1ca83c44c25_20.context = .yes ∧ e.party check_a1ca83c44c25_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1ca83c44c25_20.action = .yes ∧ qualification check_a1ca83c44c25_20 e = .yes :=
  review_iff check_a1ca83c44c25_20 e
example : tests check_a1ca83c44c25_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
