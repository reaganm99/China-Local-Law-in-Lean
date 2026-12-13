import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十八条（节选）　市、区（市）人民政府应当组织有关部门，
首项明确行为的履行义务
-/
def check_709e18a77cb9_58 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区（市）人民政府", "", "组织有关部门", .duty⟩
theorem rule_709e18a77cb9_58 (e : Evidence) :
    review check_709e18a77cb9_58 e = outcome check_709e18a77cb9_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_58.context = .yes ∧ e.party check_709e18a77cb9_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_58.action = .yes ∧ qualification check_709e18a77cb9_58 e = .yes :=
  review_iff check_709e18a77cb9_58 e
example : tests check_709e18a77cb9_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十二条（节选）　体育、卫生健康部门应当推动全民健身与全民健康融合发展，
首项明确行为的履行义务
-/
def check_ee8c890a4a03_42 : Rule :=
  ⟨"本条适用范围与共同条件", "体育、卫生健康部门", "", "推动全民健身与全民健康融合发展", .duty⟩
theorem rule_ee8c890a4a03_42 (e : Evidence) :
    review check_ee8c890a4a03_42 e = outcome check_ee8c890a4a03_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c890a4a03_42.context = .yes ∧ e.party check_ee8c890a4a03_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c890a4a03_42.action = .yes ∧ qualification check_ee8c890a4a03_42 e = .yes :=
  review_iff check_ee8c890a4a03_42 e
example : tests check_ee8c890a4a03_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第四十九条（节选）　市、相关区人民政府应当对风景区的规划实施情况、资源保护状况进行监督检查，
首项明确行为的履行义务
-/
def check_2825c2053589_49 : Rule :=
  ⟨"本条适用范围与共同条件", "市、相关区人民政府", "", "对风景区的规划实施情况、资源保护状况进行监督检查", .duty⟩
theorem rule_2825c2053589_49 (e : Evidence) :
    review check_2825c2053589_49 e = outcome check_2825c2053589_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_2825c2053589_49.context = .yes ∧ e.party check_2825c2053589_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2825c2053589_49.action = .yes ∧ qualification check_2825c2053589_49 e = .yes :=
  review_iff check_2825c2053589_49 e
example : tests check_2825c2053589_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第十二条（节选）　无疫区边界主要交通要道应当设立无疫区标识牌，
首项明确行为的履行义务
-/
def check_628777519e11_12 : Rule :=
  ⟨"无疫区边界主要交通要道", "本分句依上下文确定的适用主体", "", "设立无疫区标识牌", .duty⟩
theorem rule_628777519e11_12 (e : Evidence) :
    review check_628777519e11_12 e = outcome check_628777519e11_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_628777519e11_12.context = .yes ∧ e.party check_628777519e11_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628777519e11_12.action = .yes ∧ qualification check_628777519e11_12 e = .yes :=
  review_iff check_628777519e11_12 e
example : tests check_628777519e11_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第三十三条（节选）　从无疫区外调入动物以及动物产品的，应当向输入地动物卫生监督机构申报，
首项明确行为的履行义务
-/
def check_628777519e11_33 : Rule :=
  ⟨"从无疫区外调入动物以及动物产品的，", "本分句依上下文确定的适用主体", "", "向输入地动物卫生监督机构申报", .duty⟩
theorem rule_628777519e11_33 (e : Evidence) :
    review check_628777519e11_33 e = outcome check_628777519e11_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_628777519e11_33.context = .yes ∧ e.party check_628777519e11_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628777519e11_33.action = .yes ∧ qualification check_628777519e11_33 e = .yes :=
  review_iff check_628777519e11_33 e
example : tests check_628777519e11_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第七条（节选）　林场、风景名胜区、自然保护区、森林公园、城市风景林的经营管理者，应当建立相应的森林防火组织，
首项明确行为的履行义务
-/
def check_2dab0be2905e_7 : Rule :=
  ⟨"林场、风景名胜区、自然保护区、森林公园、城市风景林的经营管理者，", "本分句依上下文确定的适用主体", "", "建立相应的森林防火组织", .duty⟩
theorem rule_2dab0be2905e_7 (e : Evidence) :
    review check_2dab0be2905e_7 e = outcome check_2dab0be2905e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dab0be2905e_7.context = .yes ∧ e.party check_2dab0be2905e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dab0be2905e_7.action = .yes ∧ qualification check_2dab0be2905e_7 e = .yes :=
  review_iff check_2dab0be2905e_7 e
example : tests check_2dab0be2905e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第二十三条（节选）　市园林和林业主管部门、浮山和太平山公园管理机构应当加强野生动植物保护，
首项明确行为的履行义务
-/
def check_a10912f5ae98_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市园林和林业主管部门、浮山和太平山公园管理机构", "", "加强野生动植物保护", .duty⟩
theorem rule_a10912f5ae98_23 (e : Evidence) :
    review check_a10912f5ae98_23 e = outcome check_a10912f5ae98_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a10912f5ae98_23.context = .yes ∧ e.party check_a10912f5ae98_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a10912f5ae98_23.action = .yes ∧ qualification check_a10912f5ae98_23 e = .yes :=
  review_iff check_a10912f5ae98_23 e
example : tests check_a10912f5ae98_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十一条（节选）　市、沿海区（市）人民政府、经济功能区管理机构应当按照各自职责建立生物物种入侵风险评估制度，
首项明确行为的履行义务
-/
def check_c4af96de9cfd_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市、沿海区（市）人民政府、经济功能区管理机构", "", "按照各自职责建立生物物种入侵风险评估制度", .duty⟩
theorem rule_c4af96de9cfd_31 (e : Evidence) :
    review check_c4af96de9cfd_31 e = outcome check_c4af96de9cfd_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4af96de9cfd_31.context = .yes ∧ e.party check_c4af96de9cfd_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4af96de9cfd_31.action = .yes ∧ qualification check_c4af96de9cfd_31 e = .yes :=
  review_iff check_c4af96de9cfd_31 e
example : tests check_c4af96de9cfd_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第十条（节选）　畜禽屠宰厂应当依法登记注册，
首项明确行为的履行义务
-/
def check_9e90c60df0fb_10 : Rule :=
  ⟨"畜禽屠宰厂", "本分句依上下文确定的适用主体", "依法", "登记注册", .duty⟩
theorem rule_9e90c60df0fb_10 (e : Evidence) :
    review check_9e90c60df0fb_10 e = outcome check_9e90c60df0fb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e90c60df0fb_10.context = .yes ∧ e.party check_9e90c60df0fb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e90c60df0fb_10.action = .yes ∧ qualification check_9e90c60df0fb_10 e = .yes :=
  review_iff check_9e90c60df0fb_10 e
example : tests check_9e90c60df0fb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第二十四条（节选）　运输畜禽产品应当使用专用的运载工具，
首项明确行为的履行义务
-/
def check_9e90c60df0fb_24 : Rule :=
  ⟨"本条适用范围与共同条件", "运输畜禽产品", "", "使用专用的运载工具", .duty⟩
theorem rule_9e90c60df0fb_24 (e : Evidence) :
    review check_9e90c60df0fb_24 e = outcome check_9e90c60df0fb_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e90c60df0fb_24.context = .yes ∧ e.party check_9e90c60df0fb_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e90c60df0fb_24.action = .yes ∧ qualification check_9e90c60df0fb_24 e = .yes :=
  review_iff check_9e90c60df0fb_24 e
example : tests check_9e90c60df0fb_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第八条（节选）　种业主管部门应当会同海关等部门加强业务指导，
首项明确行为的履行义务
-/
def check_1136f1144e33_8 : Rule :=
  ⟨"本条适用范围与共同条件", "种业主管部门", "", "会同海关等部门加强业务指导", .duty⟩
theorem rule_1136f1144e33_8 (e : Evidence) :
    review check_1136f1144e33_8 e = outcome check_1136f1144e33_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1136f1144e33_8.context = .yes ∧ e.party check_1136f1144e33_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1136f1144e33_8.action = .yes ∧ qualification check_1136f1144e33_8 e = .yes :=
  review_iff check_1136f1144e33_8 e
example : tests check_1136f1144e33_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十六条（节选）　市、区（市）、镇人民政府以及自然资源和规划主管部门组织编制国土空间规划时，应当统筹安排建设用地、设施用地、海域、林地指标，
首项明确行为的履行义务
-/
def check_1136f1144e33_26 : Rule :=
  ⟨"市、区（市）、镇人民政府以及自然资源和规划主管部门组织编制国土空间规划时，", "本分句依上下文确定的适用主体", "", "统筹安排建设用地、设施用地、海域、林地指标", .duty⟩
theorem rule_1136f1144e33_26 (e : Evidence) :
    review check_1136f1144e33_26 e = outcome check_1136f1144e33_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1136f1144e33_26.context = .yes ∧ e.party check_1136f1144e33_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1136f1144e33_26.action = .yes ∧ qualification check_1136f1144e33_26 e = .yes :=
  review_iff check_1136f1144e33_26 e
example : tests check_1136f1144e33_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十六条（节选）　科技、发展改革、工业和信息化等部门应当引导、支持科研机构、高等学校、企业等发挥科学技术优势，
首项明确行为的履行义务
-/
def check_ab0717cf7995_36 : Rule :=
  ⟨"本条适用范围与共同条件", "科技、发展改革、工业和信息化等部门", "", "引导、支持科研机构、高等学校、企业等发挥科学技术优势", .duty⟩
theorem rule_ab0717cf7995_36 (e : Evidence) :
    review check_ab0717cf7995_36 e = outcome check_ab0717cf7995_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab0717cf7995_36.context = .yes ∧ e.party check_ab0717cf7995_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab0717cf7995_36.action = .yes ∧ qualification check_ab0717cf7995_36 e = .yes :=
  review_iff check_ab0717cf7995_36 e
example : tests check_ab0717cf7995_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五十六条（节选）　市、区（市）人民政府及其有关部门应当参与国家“一带一路”科技创新行动计划，
首项明确行为的履行义务
-/
def check_ab0717cf7995_56 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区（市）人民政府及其有关部门", "", "参与国家“一带一路”科技创新行动计划", .duty⟩
theorem rule_ab0717cf7995_56 (e : Evidence) :
    review check_ab0717cf7995_56 e = outcome check_ab0717cf7995_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab0717cf7995_56.context = .yes ∧ e.party check_ab0717cf7995_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab0717cf7995_56.action = .yes ∧ qualification check_ab0717cf7995_56 e = .yes :=
  review_iff check_ab0717cf7995_56 e
example : tests check_ab0717cf7995_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第五十六条（节选）　自然资源和规划、生态环境、海洋与渔业、园林和林业、住房城乡建设、综合执法、海事等部门以及其他行使胶州湾保护管理职权的部门，应当建立和完善投诉、举报制度，
首项明确行为的履行义务
-/
def check_d42550b1628a_56 : Rule :=
  ⟨"自然资源和规划、生态环境、海洋与渔业、园林和林业、住房城乡建设、综合执法、海事等部门以及其他行使胶州湾保护管理职权的部门，", "本分句依上下文确定的适用主体", "", "建立和完善投诉、举报制度", .duty⟩
theorem rule_d42550b1628a_56 (e : Evidence) :
    review check_d42550b1628a_56 e = outcome check_d42550b1628a_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_d42550b1628a_56.context = .yes ∧ e.party check_d42550b1628a_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d42550b1628a_56.action = .yes ∧ qualification check_d42550b1628a_56 e = .yes :=
  review_iff check_d42550b1628a_56 e
example : tests check_d42550b1628a_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
