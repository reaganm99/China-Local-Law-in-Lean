import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十九条（节选）　炳灵寺石窟重点保护区内不得新设宗教活动场所，已有宗教活动场所不得扩大范围，开展宗教活动应当遵守法律、法规并符合文物保护的相关规定。
分句前提与独立禁止事项核查
-/
def check_7e3216d586dd_19 : Rule :=
  ⟨"炳灵寺石窟重点保护区内", "本分句依上下文确定的适用主体", "", "新设宗教活动场所", .ban⟩
theorem rule_7e3216d586dd_19 (e : Evidence) :
    review check_7e3216d586dd_19 e = outcome check_7e3216d586dd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e3216d586dd_19.context = .yes ∧ e.party check_7e3216d586dd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e3216d586dd_19.action = .yes ∧ qualification check_7e3216d586dd_19 e = .yes :=
  review_iff check_7e3216d586dd_19 e
example : tests check_7e3216d586dd_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十二条（节选）　积石山保安族东乡族撒拉族自治县人民代表大会的保安族、东乡族、撒拉族每一代表所代表的人口数，可以少至本县其他每一代表所代表的人口数的三分之一。
分句前提与独立选择许可核查
-/
def check_c41837ddbaee_22 : Rule :=
  ⟨"积石山保安族东乡族撒拉族自治县人民代表大会的保安族、东乡族、撒拉族每一代表所代表的人口数，", "本分句依上下文确定的适用主体", "", "少至本县其他每一代表所代表的人口数的三分之一", .choice⟩
theorem rule_c41837ddbaee_22 (e : Evidence) :
    review check_c41837ddbaee_22 e = outcome check_c41837ddbaee_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c41837ddbaee_22.context = .yes ∧ e.party check_c41837ddbaee_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c41837ddbaee_22.action = .yes ∧ qualification check_c41837ddbaee_22 e = .yes :=
  review_iff check_c41837ddbaee_22 e
example : tests check_c41837ddbaee_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十三条（节选）　事故发生的企业及其主管部门或者地方人民政府应当根据事故调查组的调查报告提出处理意见和防范措施的建议，并写出《企业职工伤亡事故调查处理报告书》（以下简称《报告书》），报经劳动行政主管部门审查批复后方可结案。
分句前提与独立义务核查
-/
def check_921601252106_23 : Rule :=
  ⟨"本条适用范围与共同条件", "事故发生的企业及其主管部门或者地方人民政府", "", "根据事故调查组的调查报告提出处理意见和防范措施的建议", .duty⟩
theorem rule_921601252106_23 (e : Evidence) :
    review check_921601252106_23 e = outcome check_921601252106_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_921601252106_23.context = .yes ∧ e.party check_921601252106_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_921601252106_23.action = .yes ∧ qualification check_921601252106_23 e = .yes :=
  review_iff check_921601252106_23 e
example : tests check_921601252106_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十三条（节选）　对依法必须进行招标的项目，招标人应当根据法律、法规、有关行政部门制定的标准文本，结合招标项目具体特点和实际需要，编制资格预审文件和招标文件，并不得对标准文本中的强制性条款进行修改。
分句前提与独立义务核查
-/
def check_bbe0c75b8c95_13 : Rule :=
  ⟨"对依法", "本分句依上下文确定的适用主体", "", "进行招标的项目", .duty⟩
theorem rule_bbe0c75b8c95_13 (e : Evidence) :
    review check_bbe0c75b8c95_13 e = outcome check_bbe0c75b8c95_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbe0c75b8c95_13.context = .yes ∧ e.party check_bbe0c75b8c95_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbe0c75b8c95_13.action = .yes ∧ qualification check_bbe0c75b8c95_13 e = .yes :=
  review_iff check_bbe0c75b8c95_13 e
example : tests check_bbe0c75b8c95_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
