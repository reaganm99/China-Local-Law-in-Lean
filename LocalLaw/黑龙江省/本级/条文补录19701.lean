import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十三条（节选）　娱乐场所应当从保安服务公司聘用保安员，其他公共场所和特种行业在符合国家有关规定的情况下，可以自主聘用保安员。
分句前提与独立义务核查
-/
def check_864f6caba34a_13 : Rule :=
  ⟨"本条适用范围与共同条件", "娱乐场所", "", "从保安服务公司聘用保安员", .duty⟩
theorem rule_864f6caba34a_13 (e : Evidence) :
    review check_864f6caba34a_13 e = outcome check_864f6caba34a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_864f6caba34a_13.context = .yes ∧ e.party check_864f6caba34a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_864f6caba34a_13.action = .yes ∧ qualification check_864f6caba34a_13 e = .yes :=
  review_iff check_864f6caba34a_13 e
example : tests check_864f6caba34a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第六条（节选）　乡镇企业财产所有权依据谁投资、谁所有的原则确定。
分句前提与独立行权核查
-/
def check_be3312706a53_6 : Rule :=
  ⟨"乡镇企业财产所", "本分句依上下文确定的适用主体", "", "依据谁投资、谁所有的原则确定", .right⟩
theorem rule_be3312706a53_6 (e : Evidence) :
    review check_be3312706a53_6 e = outcome check_be3312706a53_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3312706a53_6.context = .yes ∧ e.party check_be3312706a53_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3312706a53_6.action = .yes ∧ qualification check_be3312706a53_6 e = .yes :=
  review_iff check_be3312706a53_6 e
example : tests check_be3312706a53_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十四条（节选）　新区应当全面放开落户条件，无法律禁止性规定不得限制公民在新区落户。
分句前提与独立义务核查
-/
def check_f25e31399f35_44 : Rule :=
  ⟨"新区", "本分句依上下文确定的适用主体", "全面", "放开落户条件", .duty⟩
theorem rule_f25e31399f35_44 (e : Evidence) :
    review check_f25e31399f35_44 e = outcome check_f25e31399f35_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f25e31399f35_44.context = .yes ∧ e.party check_f25e31399f35_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f25e31399f35_44.action = .yes ∧ qualification check_f25e31399f35_44 e = .yes :=
  review_iff check_f25e31399f35_44 e
example : tests check_f25e31399f35_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十六条（节选）　招标人不得违反招标文件，向中标人提出压低报价、让利、增加工作量、缩短工期、指定分包单位等要求，并不得以此作为发出中标通知书和签订合同的条件。
分句前提与独立禁止事项核查
-/
def check_ad3088d52116_26 : Rule :=
  ⟨"招标人", "本分句依上下文确定的适用主体", "", "违反招标文件", .ban⟩
theorem rule_ad3088d52116_26 (e : Evidence) :
    review check_ad3088d52116_26 e = outcome check_ad3088d52116_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3088d52116_26.context = .yes ∧ e.party check_ad3088d52116_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3088d52116_26.action = .yes ∧ qualification check_ad3088d52116_26 e = .yes :=
  review_iff check_ad3088d52116_26 e
example : tests check_ad3088d52116_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十八条（节选）　私人收藏的文物，其所有权受国家法律保护，严禁倒卖牟利，严禁私自卖给外国人。
分句前提与独立行权核查
-/
def check_68dcd8146f67_28 : Rule :=
  ⟨"私人收藏的文物，其所", "本分句依上下文确定的适用主体", "", "受国家法律保护", .right⟩
theorem rule_68dcd8146f67_28 (e : Evidence) :
    review check_68dcd8146f67_28 e = outcome check_68dcd8146f67_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_28.context = .yes ∧ e.party check_68dcd8146f67_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_28.action = .yes ∧ qualification check_68dcd8146f67_28 e = .yes :=
  review_iff check_68dcd8146f67_28 e
example : tests check_68dcd8146f67_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十四条（节选）　强制隔离戒毒场所应当创造便利条件方便戒毒人员的亲属和所在单位或者就读学校的工作人员探访戒毒人员。
分句前提与独立义务核查
-/
def check_f2c9fc2b78f2_34 : Rule :=
  ⟨"本条适用范围与共同条件", "强制隔离戒毒场所", "", "创造便利条件方便戒毒人员的亲属和所在单位或者就读学校的工作人员探访戒毒人员", .duty⟩
theorem rule_f2c9fc2b78f2_34 (e : Evidence) :
    review check_f2c9fc2b78f2_34 e = outcome check_f2c9fc2b78f2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_34.context = .yes ∧ e.party check_f2c9fc2b78f2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_34.action = .yes ∧ qualification check_f2c9fc2b78f2_34 e = .yes :=
  review_iff check_f2c9fc2b78f2_34 e
example : tests check_f2c9fc2b78f2_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零九条（节选）　公安机关交通管理部门因收集证据的需要，可以扣留交通事故车辆、嫌疑车辆、机动车驾驶证、机动车行驶证，并妥善保管，检验、鉴定结束后应当立即通知当事人领取。
分句前提与独立选择许可核查
-/
def check_d3f68cd1e21b_109 : Rule :=
  ⟨"公安机关交通管理部门因收集证据的需要，", "本分句依上下文确定的适用主体", "", "扣留交通事故车辆、嫌疑车辆、机动车驾驶证、机动车行驶证", .choice⟩
theorem rule_d3f68cd1e21b_109 (e : Evidence) :
    review check_d3f68cd1e21b_109 e = outcome check_d3f68cd1e21b_109.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_109.context = .yes ∧ e.party check_d3f68cd1e21b_109.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_109.action = .yes ∧ qualification check_d3f68cd1e21b_109 e = .yes :=
  review_iff check_d3f68cd1e21b_109 e
example : tests check_d3f68cd1e21b_109 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第二十四条（节选）　机场、火车站、道路旅客运输站（场）、客运码头等场所，应当划定出租汽车行驶路线和专用侯车区域，出租汽车应当依次候客经营。
分句前提与独立义务核查
-/
def check_12453068b92d_24 : Rule :=
  ⟨"机场、火车站、道路旅客运输站（场）、客运码头等场所，", "本分句依上下文确定的适用主体", "", "划定出租汽车行驶路线和专用侯车区域", .duty⟩
theorem rule_12453068b92d_24 (e : Evidence) :
    review check_12453068b92d_24 e = outcome check_12453068b92d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_12453068b92d_24.context = .yes ∧ e.party check_12453068b92d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12453068b92d_24.action = .yes ∧ qualification check_12453068b92d_24 e = .yes :=
  review_iff check_12453068b92d_24 e
example : tests check_12453068b92d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
