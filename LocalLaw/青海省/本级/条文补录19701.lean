import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三十条（节选）　机场、车站、医院、商场、宾馆、旅游景区（点）等公共服务场所应当向各民族公民提供平等服务，不得以地域、族别、宗教信仰和风俗习惯等为由，歧视、变相歧视或者拒绝提供服务。
分句前提与独立义务核查
-/
def check_6692b44af5fb_30 : Rule :=
  ⟨"本条适用范围与共同条件", "机场、车站、医院、商场、宾馆、旅游景区（点）等公共服务场所", "", "向各民族公民提供平等服务", .duty⟩
theorem rule_6692b44af5fb_30 (e : Evidence) :
    review check_6692b44af5fb_30 e = outcome check_6692b44af5fb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6692b44af5fb_30.context = .yes ∧ e.party check_6692b44af5fb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6692b44af5fb_30.action = .yes ∧ qualification check_6692b44af5fb_30 e = .yes :=
  review_iff check_6692b44af5fb_30 e
example : tests check_6692b44af5fb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第七条（节选）　户外广告的内容应当合法、真实、健康，符合社会主义精神文明建设的要求，不得以任何形式欺骗和误导消费者，不得贬低其他生产经营者的商品或者服务。
分句前提与独立义务核查
-/
def check_0466b24a3275_7 : Rule :=
  ⟨"本条适用范围与共同条件", "户外广告的内容", "", "合法、真实、健康", .duty⟩
theorem rule_0466b24a3275_7 (e : Evidence) :
    review check_0466b24a3275_7 e = outcome check_0466b24a3275_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0466b24a3275_7.context = .yes ∧ e.party check_0466b24a3275_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0466b24a3275_7.action = .yes ∧ qualification check_0466b24a3275_7 e = .yes :=
  review_iff check_0466b24a3275_7 e
example : tests check_0466b24a3275_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十九条（节选）　获得使用商标和地理标志专用标志的枸杞生产经营者，在枸杞及其制品的包装、标识、容器或者广告上等规范使用商标、地理标志专用标志，不得更改地理标志专用标志的图案形状、构成、文字字体、图文比例、色值等。
分句前提与独立禁止事项核查
-/
def check_bc22e5c01edd_29 : Rule :=
  ⟨"获得使用商标和地理标志专用标志的枸杞生产经营者，在枸杞及其制品的包装、标识、容器或者广告上等规范使用商标、地理标志专用标志，", "本分句依上下文确定的适用主体", "", "更改地理标志专用标志的图案形状、构成、文字字体、图文比例、色值等", .ban⟩
theorem rule_bc22e5c01edd_29 (e : Evidence) :
    review check_bc22e5c01edd_29 e = outcome check_bc22e5c01edd_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc22e5c01edd_29.context = .yes ∧ e.party check_bc22e5c01edd_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc22e5c01edd_29.action = .yes ∧ qualification check_bc22e5c01edd_29 e = .yes :=
  review_iff check_bc22e5c01edd_29 e
example : tests check_bc22e5c01edd_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第十四条（节选）　县级以上人民政府公安机关不得为不符合机动车国家安全技术标准或者拼装、非法改装的货物运输车辆注册登记、出具检验合格标志、发放牌证，县级以上人民政府交通运输主管部门不得为其办理道路运输经营许可、配发车辆营运证。
分句前提与独立禁止事项核查
-/
def check_673cae17021f_14 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府公安机关", "", "为不符合机动车国家安全技术标准或者拼装、非法改装的货物运输车辆注册登记、出具检验合格标志、发放牌证", .ban⟩
theorem rule_673cae17021f_14 (e : Evidence) :
    review check_673cae17021f_14 e = outcome check_673cae17021f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_673cae17021f_14.context = .yes ∧ e.party check_673cae17021f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_673cae17021f_14.action = .yes ∧ qualification check_673cae17021f_14 e = .yes :=
  review_iff check_673cae17021f_14 e
example : tests check_673cae17021f_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十五条（节选）　强制隔离戒毒场所应当设置戒毒人员身体恢复训练区域、文体活动设施，辅助戒毒人员康复。
分句前提与独立义务核查
-/
def check_dc3f6704bba5_45 : Rule :=
  ⟨"本条适用范围与共同条件", "强制隔离戒毒场所", "", "设置戒毒人员身体恢复训练区域、文体活动设施", .duty⟩
theorem rule_dc3f6704bba5_45 (e : Evidence) :
    review check_dc3f6704bba5_45 e = outcome check_dc3f6704bba5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc3f6704bba5_45.context = .yes ∧ e.party check_dc3f6704bba5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc3f6704bba5_45.action = .yes ∧ qualification check_dc3f6704bba5_45 e = .yes :=
  review_iff check_dc3f6704bba5_45 e
example : tests check_dc3f6704bba5_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第四十三条（节选）　邮政管理部门根据履行监督管理职责的需要，可以要求邮政企业和快递企业或者其分支机构报告有关经营情况，邮政企业和快递企业或者其分支机构应当如实报告，不得隐匿、销毁、转移原始资料。
分句前提与独立选择许可核查
-/
def check_66dc5d6ff3a0_43 : Rule :=
  ⟨"邮政管理部门根据履行监督管理职责的需要，", "本分句依上下文确定的适用主体", "", "要求邮政企业和快递企业或者其分支机构报告有关经营情况", .choice⟩
theorem rule_66dc5d6ff3a0_43 (e : Evidence) :
    review check_66dc5d6ff3a0_43 e = outcome check_66dc5d6ff3a0_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_66dc5d6ff3a0_43.context = .yes ∧ e.party check_66dc5d6ff3a0_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66dc5d6ff3a0_43.action = .yes ∧ qualification check_66dc5d6ff3a0_43 e = .yes :=
  review_iff check_66dc5d6ff3a0_43 e
example : tests check_66dc5d6ff3a0_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
