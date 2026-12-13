import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十三条（节选）　其中，未获得市人民代表大会通过的地方性法规案，应当再提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_c6e29f0666d5_63 : Rule :=
  ⟨"其中，未获得市人民代表大会通过的地方性法规案，", "本分句依上下文确定的适用主体", "", "再提请市人民代表大会审议决定", .duty⟩
theorem rule_c6e29f0666d5_63 (e : Evidence) :
    review check_c6e29f0666d5_63 e = outcome check_c6e29f0666d5_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6e29f0666d5_63.context = .yes ∧ e.party check_c6e29f0666d5_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6e29f0666d5_63.action = .yes ∧ qualification check_c6e29f0666d5_63 e = .yes :=
  review_iff check_c6e29f0666d5_63 e
example : tests check_c6e29f0666d5_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第九条（节选）　宗教活动场所应当依照文物保护法律、法规的规定，管理、保护位于本场所或者由本场所管理的文物。
分句前提与独立义务核查
-/
def check_4ffb1ac4cf33_9 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所", "", "依照文物保护法律、法规的规定", .duty⟩
theorem rule_4ffb1ac4cf33_9 (e : Evidence) :
    review check_4ffb1ac4cf33_9 e = outcome check_4ffb1ac4cf33_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ffb1ac4cf33_9.context = .yes ∧ e.party check_4ffb1ac4cf33_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ffb1ac4cf33_9.action = .yes ∧ qualification check_4ffb1ac4cf33_9 e = .yes :=
  review_iff check_4ffb1ac4cf33_9 e
example : tests check_4ffb1ac4cf33_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第十一条（节选）　禁止饲养大型犬的身高、体长标准和烈性犬的品种，由市公安机关会同市农业农村部门确定，报市人民政府批准后公布。
分句前提与独立禁止事项核查
-/
def check_d8558067ceb3_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "饲养大型犬的身高、体长标准和烈性犬的品种", .ban⟩
theorem rule_d8558067ceb3_11 (e : Evidence) :
    review check_d8558067ceb3_11 e = outcome check_d8558067ceb3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8558067ceb3_11.context = .yes ∧ e.party check_d8558067ceb3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8558067ceb3_11.action = .yes ∧ qualification check_d8558067ceb3_11 e = .yes :=
  review_iff check_d8558067ceb3_11 e
example : tests check_d8558067ceb3_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十三条（节选）　区县人民政府应当组织公安、农业农村、市场监督管理、自然资源和规划、住房和城乡建设等部门划定禁止设立犬只养殖、寄养、交易等经营场所的区域，并向社会公布。
分句前提与独立义务核查
-/
def check_d8558067ceb3_33 : Rule :=
  ⟨"本条适用范围与共同条件", "区县人民政府", "", "组织公安、农业农村、市场监督管理、自然资源和规划、住房和城乡建设等部门划定禁止设立犬只养殖、寄养、交易等经营场所的区域", .duty⟩
theorem rule_d8558067ceb3_33 (e : Evidence) :
    review check_d8558067ceb3_33 e = outcome check_d8558067ceb3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8558067ceb3_33.context = .yes ∧ e.party check_d8558067ceb3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8558067ceb3_33.action = .yes ∧ qualification check_d8558067ceb3_33 e = .yes :=
  review_iff check_d8558067ceb3_33 e
example : tests check_d8558067ceb3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第十六条（节选）　采矿权人停止采矿或者闭坑,应当依法向原发证机关申请办理停采或闭坑手续,经原发证机关和有关部门验收合格,注销采矿许可证后,方可办理其它证照注销手续。
分句前提与独立义务核查
-/
def check_beff04350110_16 : Rule :=
  ⟨"采矿权人停止采矿或者闭坑,", "本分句依上下文确定的适用主体", "依法", "向原发证机关申请办理停采或闭坑手续,经原发证机关和有关部门验收合格,注销采矿许可证后,方可办理其它证照注销手续", .duty⟩
theorem rule_beff04350110_16 (e : Evidence) :
    review check_beff04350110_16 e = outcome check_beff04350110_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_beff04350110_16.context = .yes ∧ e.party check_beff04350110_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beff04350110_16.action = .yes ∧ qualification check_beff04350110_16 e = .yes :=
  review_iff check_beff04350110_16 e
example : tests check_beff04350110_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
