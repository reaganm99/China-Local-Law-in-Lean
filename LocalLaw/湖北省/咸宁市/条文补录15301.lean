import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十九条（节选）　驾驶清扫车、洒水车、喷雾车、垃圾转运车等环卫车辆进行作业应当避开上下班高峰时段，合理安排路线和控制速度、水压、频次，开启提示音乐或者警示灯，减少对行人和其他车辆的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_750efd66a66d_19 : Rule :=
  ⟨"驾驶清扫车、洒水车、喷雾车、垃圾转运车等环卫车辆进行作业", "本分句依上下文确定的适用主体", "", "避开上下班高峰时段，合理安排路线和控制速度、水压、频次，开启提示音乐或者警示灯，减少对行人和其他车辆的影响", .duty⟩
theorem rule_750efd66a66d_19 (e : Evidence) :
    review check_750efd66a66d_19 e = outcome check_750efd66a66d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_750efd66a66d_19.context = .yes ∧ e.party check_750efd66a66d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750efd66a66d_19.action = .yes ∧ qualification check_750efd66a66d_19 e = .yes :=
  review_iff check_750efd66a66d_19 e
example : tests check_750efd66a66d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第三十条（节选）　在车站等交通枢纽和客流集散地，公安机关、城市管理执法部门可以依法设置车辆临时停靠点和醒目的标识，合理限定停车时间。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_750efd66a66d_30 : Rule :=
  ⟨"在车站等交通枢纽和客流集散地", "公安机关、城市管理执法部门", "依法", "设置车辆临时停靠点和醒目的标识，合理限定停车时间", .choice⟩
theorem rule_750efd66a66d_30 (e : Evidence) :
    review check_750efd66a66d_30 e = outcome check_750efd66a66d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_750efd66a66d_30.context = .yes ∧ e.party check_750efd66a66d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750efd66a66d_30.action = .yes ∧ qualification check_750efd66a66d_30 e = .yes :=
  review_iff check_750efd66a66d_30 e
example : tests check_750efd66a66d_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十三条（节选）　市、流域区（县）人民政府应当建立健全生物多样性保护长效机制，组织开展淦河流域生物多样性调查、监测和评估工作，建立生物物种资源档案，实施针对性的保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a89886fb643f_23 : Rule :=
  ⟨"市、流域区（县）人民政府", "市、流域区（县）人民政府", "", "建立健全生物多样性保护长效机制，组织开展淦河流域生物多样性调查、监测和评估工作，建立生物物种资源档案，实施针对性的保护措施", .duty⟩
theorem rule_a89886fb643f_23 (e : Evidence) :
    review check_a89886fb643f_23 e = outcome check_a89886fb643f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a89886fb643f_23.context = .yes ∧ e.party check_a89886fb643f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a89886fb643f_23.action = .yes ∧ qualification check_a89886fb643f_23 e = .yes :=
  review_iff check_a89886fb643f_23 e
example : tests check_a89886fb643f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十九条（节选）　市人民政府应当根据陆水流域区域环境承载能力和畜禽养殖数量，确定畜禽规模以下养殖污染防治的标准和要求，实施分类管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f9ed77475b2_29 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "根据陆水流域区域环境承载能力和畜禽养殖数量，确定畜禽规模以下养殖污染防治的标准和要求，实施分类管理", .duty⟩
theorem rule_4f9ed77475b2_29 (e : Evidence) :
    review check_4f9ed77475b2_29 e = outcome check_4f9ed77475b2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f9ed77475b2_29.context = .yes ∧ e.party check_4f9ed77475b2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f9ed77475b2_29.action = .yes ∧ qualification check_4f9ed77475b2_29 e = .yes :=
  review_iff check_4f9ed77475b2_29 e
example : tests check_4f9ed77475b2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十一条（节选）　市、流域县（市）人民政府农业农村主管部门应当加强对外来水生物种的预警监测，指导和规范水生生物增殖放流，维护水生生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f9ed77475b2_41 : Rule :=
  ⟨"市、流域县（市）人民政府农业农村主管部门", "市、流域县（市）人民政府农业农村主管部门", "", "加强对外来水生物种的预警监测，指导和规范水生生物增殖放流，维护水生生物多样性", .duty⟩
theorem rule_4f9ed77475b2_41 (e : Evidence) :
    review check_4f9ed77475b2_41 e = outcome check_4f9ed77475b2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f9ed77475b2_41.context = .yes ∧ e.party check_4f9ed77475b2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f9ed77475b2_41.action = .yes ∧ qualification check_4f9ed77475b2_41 e = .yes :=
  review_iff check_4f9ed77475b2_41 e
example : tests check_4f9ed77475b2_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
