import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第九条（节选）　乡村旅游的规划和建设应当坚持绿色低碳、生态环保、节约集约利用资源，培育特色化、差异化乡村旅游品牌，避免同质化。
适用语境与履行义务
-/
def check_63da0db82e1a_9 : Rule :=
  ⟨"乡村旅游的规划和建设", "乡村旅游的规划和建设", "", "坚持绿色低碳、生态环保、节约集约利用资源，培育特色化、差异化乡村旅游品牌，避免同质化", .duty⟩
theorem rule_63da0db82e1a_9 (e : Evidence) :
    review check_63da0db82e1a_9 e = outcome check_63da0db82e1a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_63da0db82e1a_9.context = .yes ∧ e.party check_63da0db82e1a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63da0db82e1a_9.action = .yes ∧ qualification check_63da0db82e1a_9 e = .yes :=
  review_iff check_63da0db82e1a_9 e
example : tests check_63da0db82e1a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十条（节选）　县（区）人民政府及其相关部门应当建立健全信息安全保障体系，建立和实施信息使用管理分级准入授权制度，确保数据和服务管理对象信息安全。
适用语境与履行义务
-/
def check_f0e6ee2ddbb1_20 : Rule :=
  ⟨"县（区）人民政府及其相关部门", "县（区）人民政府及其相关部门", "", "建立健全信息安全保障体系，建立和实施信息使用管理分级准入授权制度，确保数据和服务管理对象信息安全", .duty⟩
theorem rule_f0e6ee2ddbb1_20 (e : Evidence) :
    review check_f0e6ee2ddbb1_20 e = outcome check_f0e6ee2ddbb1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0e6ee2ddbb1_20.context = .yes ∧ e.party check_f0e6ee2ddbb1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0e6ee2ddbb1_20.action = .yes ∧ qualification check_f0e6ee2ddbb1_20 e = .yes :=
  review_iff check_f0e6ee2ddbb1_20 e
example : tests check_f0e6ee2ddbb1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十八条（节选）　市、县（区）人民政府、人民法院、人民检察院应当坚持和发展新时代枫桥经验，将矛盾纠纷预防与化解贯穿重大决策、行政执法、司法等全过程，加强矛盾纠纷源头预防和诉源治理。
适用语境与履行义务
-/
def check_f0e6ee2ddbb1_28 : Rule :=
  ⟨"市、县（区）人民政府、人民法院、人民检察院", "市、县（区）人民政府、人民法院、人民检察院", "", "坚持和发展新时代枫桥经验，将矛盾纠纷预防与化解贯穿重大决策、行政执法、司法等全过程，加强矛盾纠纷源头预防和诉源治理", .duty⟩
theorem rule_f0e6ee2ddbb1_28 (e : Evidence) :
    review check_f0e6ee2ddbb1_28 e = outcome check_f0e6ee2ddbb1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0e6ee2ddbb1_28.context = .yes ∧ e.party check_f0e6ee2ddbb1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0e6ee2ddbb1_28.action = .yes ∧ qualification check_f0e6ee2ddbb1_28 e = .yes :=
  review_iff check_f0e6ee2ddbb1_28 e
example : tests check_f0e6ee2ddbb1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四十二条（节选）　村（居）民委员会可以依托社区公共服务设施搭建志愿者服务平台，开展志愿服务。
适用语境与选择办理
-/
def check_f0e6ee2ddbb1_42 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "依托社区公共服务设施搭建志愿者服务平台，开展志愿服务", .choice⟩
theorem rule_f0e6ee2ddbb1_42 (e : Evidence) :
    review check_f0e6ee2ddbb1_42 e = outcome check_f0e6ee2ddbb1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0e6ee2ddbb1_42.context = .yes ∧ e.party check_f0e6ee2ddbb1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0e6ee2ddbb1_42.action = .yes ∧ qualification check_f0e6ee2ddbb1_42 e = .yes :=
  review_iff check_f0e6ee2ddbb1_42 e
example : tests check_f0e6ee2ddbb1_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十五条（节选）　市、区人民政府应当合理设置废旧农资回收网点，组织实施土壤污染风险管控和修复。
适用语境与履行义务
-/
def check_bb8826a2bb84_35 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "合理设置废旧农资回收网点，组织实施土壤污染风险管控和修复", .duty⟩
theorem rule_bb8826a2bb84_35 (e : Evidence) :
    review check_bb8826a2bb84_35 e = outcome check_bb8826a2bb84_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb8826a2bb84_35.context = .yes ∧ e.party check_bb8826a2bb84_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb8826a2bb84_35.action = .yes ∧ qualification check_bb8826a2bb84_35 e = .yes :=
  review_iff check_bb8826a2bb84_35 e
example : tests check_bb8826a2bb84_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
