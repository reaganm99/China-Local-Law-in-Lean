import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第十七条（节选）　劳动者在法定休假日、带薪年休假、探亲假、婚丧假、产假、节育手术假、依法参加社会活动期间,用人单位应当支付劳动者工资。
适用语境与履行义务
-/
def check_14d503fd401a_17 : Rule :=
  ⟨"劳动者在法定休假日、带薪年休假、探亲假、婚丧假、产假、节育手术假、依法参加社会活动期间,用人单位", "劳动者在法定休假日、带薪年休假、探亲假、婚丧假、产假、节育手术假、依法参加社会活动期间,用人单位", "", "支付劳动者工资", .duty⟩
theorem rule_14d503fd401a_17 (e : Evidence) :
    review check_14d503fd401a_17 e = outcome check_14d503fd401a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_14d503fd401a_17.context = .yes ∧ e.party check_14d503fd401a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14d503fd401a_17.action = .yes ∧ qualification check_14d503fd401a_17 e = .yes :=
  review_iff check_14d503fd401a_17 e
example : tests check_14d503fd401a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第十八条（节选）　劳动者被判处管制、拘役、有期徒刑适用缓刑或者被取保候审、监外执行，劳动关系未解除且提供了正常劳动的，用人单位应当按照国家规定或者劳动合同约定支付工资。
适用语境与履行义务
-/
def check_14d503fd401a_18 : Rule :=
  ⟨"劳动者被判处管制、拘役、有期徒刑适用缓刑或者被取保候审、监外执行，劳动关系未解除且提供了正常劳动的", "用人单位", "", "按照国家规定或者劳动合同约定支付工资", .duty⟩
theorem rule_14d503fd401a_18 (e : Evidence) :
    review check_14d503fd401a_18 e = outcome check_14d503fd401a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_14d503fd401a_18.context = .yes ∧ e.party check_14d503fd401a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14d503fd401a_18.action = .yes ∧ qualification check_14d503fd401a_18 e = .yes :=
  review_iff check_14d503fd401a_18 e
example : tests check_14d503fd401a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十条（节选）　实施完整社区建设的，应当利用居住社区内空地、拆除违法建设腾空土地等配建相关设施，增加公共活动空间。
适用语境与履行义务
-/
def check_ece0151f5db6_20 : Rule :=
  ⟨"实施完整社区建设的", "实施完整社区建设的", "", "利用居住社区内空地、拆除违法建设腾空土地等配建相关设施，增加公共活动空间", .duty⟩
theorem rule_ece0151f5db6_20 (e : Evidence) :
    review check_ece0151f5db6_20 e = outcome check_ece0151f5db6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ece0151f5db6_20.context = .yes ∧ e.party check_ece0151f5db6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ece0151f5db6_20.action = .yes ∧ qualification check_ece0151f5db6_20 e = .yes :=
  review_iff check_ece0151f5db6_20 e
example : tests check_ece0151f5db6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十九条（节选）　在办理房屋所有权证、土地使用权证、土地承包经营权证、林权证以及其他共有权属证时，妇女有权申请联名登记。
适用语境与行使权利
-/
def check_a0e9d924ed5c_39 : Rule :=
  ⟨"在办理房屋所有权证、土地使用权证、土地承包经营权证、林权证以及其他共有权属证时", "妇女", "", "申请联名登记", .right⟩
theorem rule_a0e9d924ed5c_39 (e : Evidence) :
    review check_a0e9d924ed5c_39 e = outcome check_a0e9d924ed5c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0e9d924ed5c_39.context = .yes ∧ e.party check_a0e9d924ed5c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0e9d924ed5c_39.action = .yes ∧ qualification check_a0e9d924ed5c_39 e = .yes :=
  review_iff check_a0e9d924ed5c_39 e
example : tests check_a0e9d924ed5c_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
