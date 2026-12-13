import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三十一条（节选）　战略性新兴产业企业、高等院校和科研院所可以采取科技成果入（折）股、股权激励、科技成果收益分成等方式，对做出重要贡献的科研人员和管理人员给予股权和分红权奖励，并执行国家有关股权激励个人所得税递延纳税等优惠政策。
同一事项的主体范围与选择办理
-/
def check_7e7f5cd456b2_31 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "战略性新兴产业企业、高等院校和科研院所", "", "采取科技成果入（折）股、股权激励、科技成果收益分成等方式，对做出重要贡献的科研人员和管理人员给予股权和分红权奖励，并执行国家有关股权激励个人所得税递延纳税等优惠政策", .choice⟩
theorem rule_7e7f5cd456b2_31 (e : Evidence) :
    review check_7e7f5cd456b2_31 e = outcome check_7e7f5cd456b2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e7f5cd456b2_31.context = .yes ∧ e.party check_7e7f5cd456b2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e7f5cd456b2_31.action = .yes ∧ qualification check_7e7f5cd456b2_31 e = .yes :=
  review_iff check_7e7f5cd456b2_31 e
example : tests check_7e7f5cd456b2_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第七条（节选）　矿山新建、改建、扩建和技术改造工程（以下简称建设工程），必须有保障安全生产、预防事故和职业危害的安全设施。
同一事项的主体范围与履行义务
-/
def check_f641ea2e23fc_7 : Rule :=
  ⟨"矿山新建、改建、扩建和技术改造工程（以下简称建设工程）", "依原条核实的行为主体或事项", "", "有保障安全生产、预防事故和职业危害的安全设施", .duty⟩
theorem rule_f641ea2e23fc_7 (e : Evidence) :
    review check_f641ea2e23fc_7 e = outcome check_f641ea2e23fc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f641ea2e23fc_7.context = .yes ∧ e.party check_f641ea2e23fc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f641ea2e23fc_7.action = .yes ∧ qualification check_f641ea2e23fc_7 e = .yes :=
  review_iff check_f641ea2e23fc_7 e
example : tests check_f641ea2e23fc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十二条（节选）　矿山企业使用的特殊安全要求的设备、器材、防护用品和安全检测仪器，必须符合国家或者行业安全标准，并由具备专业检测资格的机构定期进行检测。
同一事项的主体范围与履行义务
-/
def check_f641ea2e23fc_12 : Rule :=
  ⟨"矿山企业使用的特殊安全要求的设备、器材、防护用品和安全检测仪器", "依原条核实的行为主体或事项", "", "符合国家或者行业安全标准，并由具备专业检测资格的机构定期进行检测", .duty⟩
theorem rule_f641ea2e23fc_12 (e : Evidence) :
    review check_f641ea2e23fc_12 e = outcome check_f641ea2e23fc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f641ea2e23fc_12.context = .yes ∧ e.party check_f641ea2e23fc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f641ea2e23fc_12.action = .yes ∧ qualification check_f641ea2e23fc_12 e = .yes :=
  review_iff check_f641ea2e23fc_12 e
example : tests check_f641ea2e23fc_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十四条（节选）　人工繁育野生动物，不得破坏野外种群资源。
同一事项的主体范围与禁止行为
-/
def check_ef072dd92fd9_24 : Rule :=
  ⟨"人工繁育野生动物", "依原条核实的行为主体或事项", "", "破坏野外种群资源", .ban⟩
theorem rule_ef072dd92fd9_24 (e : Evidence) :
    review check_ef072dd92fd9_24 e = outcome check_ef072dd92fd9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef072dd92fd9_24.context = .yes ∧ e.party check_ef072dd92fd9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef072dd92fd9_24.action = .yes ∧ qualification check_ef072dd92fd9_24 e = .yes :=
  review_iff check_ef072dd92fd9_24 e
example : tests check_ef072dd92fd9_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十条（节选）　公安机关根据需要可以在自然保护区设置公安派出机构，维护自然保护区内的治安秩序。
同一事项的主体范围与选择办理
-/
def check_49216ee8e179_20 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公安机关根据需要", "", "在自然保护区设置公安派出机构，维护自然保护区内的治安秩序", .choice⟩
theorem rule_49216ee8e179_20 (e : Evidence) :
    review check_49216ee8e179_20 e = outcome check_49216ee8e179_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_49216ee8e179_20.context = .yes ∧ e.party check_49216ee8e179_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49216ee8e179_20.action = .yes ∧ qualification check_49216ee8e179_20 e = .yes :=
  review_iff check_49216ee8e179_20 e
example : tests check_49216ee8e179_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四条（节选）　对见义勇为人员的确认、奖励和保障，应当公开、公平、公正、及时，坚持党委领导、政府主导、社会协同、公众参与，坚持精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合。
同一事项的主体范围与履行义务
-/
def check_24a5bc6495e9_4 : Rule :=
  ⟨"对见义勇为人员的确认、奖励和保障", "依原条核实的行为主体或事项", "", "公开、公平、公正、及时，坚持党委领导、政府主导、社会协同、公众参与，坚持精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合", .duty⟩
theorem rule_24a5bc6495e9_4 (e : Evidence) :
    review check_24a5bc6495e9_4 e = outcome check_24a5bc6495e9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_24a5bc6495e9_4.context = .yes ∧ e.party check_24a5bc6495e9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24a5bc6495e9_4.action = .yes ∧ qualification check_24a5bc6495e9_4 e = .yes :=
  review_iff check_24a5bc6495e9_4 e
example : tests check_24a5bc6495e9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十九条（节选）　不符合规定的安全防护距离的，应当予以整改，或者依法转产、停产、搬迁、关闭。
同一事项的主体范围与履行义务
-/
def check_312269b9ddcc_29 : Rule :=
  ⟨"不符合规定的安全防护距离的", "依原条核实的行为主体或事项", "", "予以整改，或者依法转产、停产、搬迁、关闭", .duty⟩
theorem rule_312269b9ddcc_29 (e : Evidence) :
    review check_312269b9ddcc_29 e = outcome check_312269b9ddcc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_312269b9ddcc_29.context = .yes ∧ e.party check_312269b9ddcc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_312269b9ddcc_29.action = .yes ∧ qualification check_312269b9ddcc_29 e = .yes :=
  review_iff check_312269b9ddcc_29 e
example : tests check_312269b9ddcc_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十九条（节选）　（三）每餐食品应当按照规定留样，并作留样记录；
同一事项的主体范围与履行义务
-/
def check_fc44524b33ec_49 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（三）每餐食品", "", "按照规定留样，并作留样记录", .duty⟩
theorem rule_fc44524b33ec_49 (e : Evidence) :
    review check_fc44524b33ec_49 e = outcome check_fc44524b33ec_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_49.context = .yes ∧ e.party check_fc44524b33ec_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_49.action = .yes ∧ qualification check_fc44524b33ec_49 e = .yes :=
  review_iff check_fc44524b33ec_49 e
example : tests check_fc44524b33ec_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
