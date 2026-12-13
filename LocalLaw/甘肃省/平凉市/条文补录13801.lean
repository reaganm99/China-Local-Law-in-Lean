import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第四条（节选）　县（市、区）人民政府应当将养犬管理工作纳入基层治理网格化管理体系。
适用语境与履行义务
-/
def check_30107d6f4044_4 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "将养犬管理工作纳入基层治理网格化管理体系", .duty⟩
theorem rule_30107d6f4044_4 (e : Evidence) :
    review check_30107d6f4044_4 e = outcome check_30107d6f4044_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_30107d6f4044_4.context = .yes ∧ e.party check_30107d6f4044_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30107d6f4044_4.action = .yes ∧ qualification check_30107d6f4044_4 e = .yes :=
  review_iff check_30107d6f4044_4 e
example : tests check_30107d6f4044_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第三十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作机构以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
适用语境与选择办理
-/
def check_3b295c1678ae_39 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作机构以及县（市、区）人民代表大会常务委员会", "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作机构以及县（市、区）人民代表大会常务委员会", "", "向市人民代表大会常务委员会提出地方性法规解释的要求", .choice⟩
theorem rule_3b295c1678ae_39 (e : Evidence) :
    review check_3b295c1678ae_39 e = outcome check_3b295c1678ae_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b295c1678ae_39.context = .yes ∧ e.party check_3b295c1678ae_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b295c1678ae_39.action = .yes ∧ qualification check_3b295c1678ae_39 e = .yes :=
  review_iff check_3b295c1678ae_39 e
example : tests check_3b295c1678ae_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十六条（节选）　市、县（市、区）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。
适用语境与履行义务
-/
def check_b9227ab85a19_26 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门", "市、县（市、区）人民政府有关部门", "", "建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为", .duty⟩
theorem rule_b9227ab85a19_26 (e : Evidence) :
    review check_b9227ab85a19_26 e = outcome check_b9227ab85a19_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9227ab85a19_26.context = .yes ∧ e.party check_b9227ab85a19_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9227ab85a19_26.action = .yes ∧ qualification check_b9227ab85a19_26 e = .yes :=
  review_iff check_b9227ab85a19_26 e
example : tests check_b9227ab85a19_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第十一条（节选）　限制燃放区域应当随着城市的发展依法及时调整并公布。
适用语境与履行义务
-/
def check_aa4beb8c4c6f_11 : Rule :=
  ⟨"限制燃放区域", "限制燃放区域", "", "随着城市的发展依法及时调整并公布", .duty⟩
theorem rule_aa4beb8c4c6f_11 (e : Evidence) :
    review check_aa4beb8c4c6f_11 e = outcome check_aa4beb8c4c6f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4beb8c4c6f_11.context = .yes ∧ e.party check_aa4beb8c4c6f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4beb8c4c6f_11.action = .yes ∧ qualification check_aa4beb8c4c6f_11 e = .yes :=
  review_iff check_aa4beb8c4c6f_11 e
example : tests check_aa4beb8c4c6f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
