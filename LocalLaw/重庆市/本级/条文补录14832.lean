import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四条（节选）　赔偿请求人申请国家赔偿，符合法律、法规规定条件的，可以依法向法律援助机构申请法律援助。
限定方式与选择办理
-/
def check_c9128369c006_4 : Rule :=
  ⟨"赔偿请求人申请国家赔偿，符合法律、法规规定条件的", "赔偿请求人申请国家赔偿，符合法律、法规规定条件的", "依法", "向法律援助机构申请法律援助", .choice⟩
theorem rule_c9128369c006_4 (e : Evidence) :
    review check_c9128369c006_4 e = outcome check_c9128369c006_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9128369c006_4.context = .yes ∧ e.party check_c9128369c006_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9128369c006_4.action = .yes ∧ qualification check_c9128369c006_4 e = .yes :=
  review_iff check_c9128369c006_4 e
example : tests check_c9128369c006_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十五条（节选）　赔偿义务机关应当自作出赔偿决定之日起十日内将决定书送达赔偿请求人。
适用语境与履行义务
-/
def check_c9128369c006_15 : Rule :=
  ⟨"赔偿义务机关", "赔偿义务机关", "", "自作出赔偿决定之日起十日内将决定书送达赔偿请求人", .duty⟩
theorem rule_c9128369c006_15 (e : Evidence) :
    review check_c9128369c006_15 e = outcome check_c9128369c006_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9128369c006_15.context = .yes ∧ e.party check_c9128369c006_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9128369c006_15.action = .yes ∧ qualification check_c9128369c006_15 e = .yes :=
  review_iff check_c9128369c006_15 e
example : tests check_c9128369c006_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第三十条（节选）　每个票箱应当有三名以上监票人负责监督。
适用语境与履行义务
-/
def check_8932e57a0540_30 : Rule :=
  ⟨"每个票箱", "每个票箱", "", "有三名以上监票人负责监督", .duty⟩
theorem rule_8932e57a0540_30 (e : Evidence) :
    review check_8932e57a0540_30 e = outcome check_8932e57a0540_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8932e57a0540_30.context = .yes ∧ e.party check_8932e57a0540_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8932e57a0540_30.action = .yes ∧ qualification check_8932e57a0540_30 e = .yes :=
  review_iff check_8932e57a0540_30 e
example : tests check_8932e57a0540_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十二条（节选）　市、区县（自治县）人民政府及其有关部门应当及时向社会公开涉及经营主体的优惠政策适用范围、标准、条件和申请程序等。
适用语境与履行义务
-/
def check_b9136bcbbbc2_42 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", "市、区县（自治县）人民政府及其有关部门", "", "及时向社会公开涉及经营主体的优惠政策适用范围、标准、条件和申请程序等", .duty⟩
theorem rule_b9136bcbbbc2_42 (e : Evidence) :
    review check_b9136bcbbbc2_42 e = outcome check_b9136bcbbbc2_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9136bcbbbc2_42.context = .yes ∧ e.party check_b9136bcbbbc2_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9136bcbbbc2_42.action = .yes ∧ qualification check_b9136bcbbbc2_42 e = .yes :=
  review_iff check_b9136bcbbbc2_42 e
example : tests check_b9136bcbbbc2_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四条（节选）　全社会应当尊重、理解、关爱精神障碍患者，维护精神障碍患者的合法权益。
适用语境与履行义务
-/
def check_a2c7177e9fd0_4 : Rule :=
  ⟨"全社会", "全社会", "", "尊重、理解、关爱精神障碍患者，维护精神障碍患者的合法权益", .duty⟩
theorem rule_a2c7177e9fd0_4 (e : Evidence) :
    review check_a2c7177e9fd0_4 e = outcome check_a2c7177e9fd0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_4.context = .yes ∧ e.party check_a2c7177e9fd0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_4.action = .yes ∧ qualification check_a2c7177e9fd0_4 e = .yes :=
  review_iff check_a2c7177e9fd0_4 e
example : tests check_a2c7177e9fd0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
