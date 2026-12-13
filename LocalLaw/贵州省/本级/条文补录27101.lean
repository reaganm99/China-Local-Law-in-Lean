import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第四条（节选）　反家庭暴力是全社会和每个家庭的共同责任，任何单位和个人有权对正在发生的家庭暴力予以劝阻、制止。
整句前提与行使权利
-/
def check_3bca8d2c5830_4 : Rule :=
  ⟨"反家庭暴力是全社会和每个家庭的共同责任", "任何单位和个人", "", "对正在发生的家庭暴力予以劝阻、制止", .right⟩
theorem rule_3bca8d2c5830_4 (e : Evidence) :
    review check_3bca8d2c5830_4 e = outcome check_3bca8d2c5830_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bca8d2c5830_4.context = .yes ∧ e.party check_3bca8d2c5830_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bca8d2c5830_4.action = .yes ∧ qualification check_3bca8d2c5830_4 e = .yes :=
  review_iff check_3bca8d2c5830_4 e
example : tests check_3bca8d2c5830_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当通过以案释法、发布家庭暴力典型案例等形式，开展对家庭成员防范家庭暴力和自我保护宣传教育；
整句前提与履行义务
-/
def check_3bca8d2c5830_10 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门", "公安机关、人民检察院、人民法院、司法行政部门", "", "通过以案释法、发布家庭暴力典型案例等形式，开展对家庭成员防范家庭暴力和自我保护宣传教育", .duty⟩
theorem rule_3bca8d2c5830_10 (e : Evidence) :
    review check_3bca8d2c5830_10 e = outcome check_3bca8d2c5830_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bca8d2c5830_10.context = .yes ∧ e.party check_3bca8d2c5830_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bca8d2c5830_10.action = .yes ∧ qualification check_3bca8d2c5830_10 e = .yes :=
  review_iff check_3bca8d2c5830_10 e
example : tests check_3bca8d2c5830_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十七条（节选）　幼儿园、学校等教育机构应当开展家庭美德、反家庭暴力宣传教育，树立儿童、学生的反家庭暴力意识，提高自我保护能力，并通过家校共建活动，向其父母或者其他监护人普及反家庭暴力法律和家庭教育知识。
整句前提与履行义务
-/
def check_3bca8d2c5830_17 : Rule :=
  ⟨"幼儿园、学校等教育机构", "幼儿园、学校等教育机构", "", "开展家庭美德、反家庭暴力宣传教育，树立儿童、学生的反家庭暴力意识，提高自我保护能力，并通过家校共建活动，向其父母或者其他监护人普及反家庭暴力法律和家庭教育知识", .duty⟩
theorem rule_3bca8d2c5830_17 (e : Evidence) :
    review check_3bca8d2c5830_17 e = outcome check_3bca8d2c5830_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bca8d2c5830_17.context = .yes ∧ e.party check_3bca8d2c5830_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bca8d2c5830_17.action = .yes ∧ qualification check_3bca8d2c5830_17 e = .yes :=
  review_iff check_3bca8d2c5830_17 e
example : tests check_3bca8d2c5830_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十九条（节选）　有关部门因履行职责需要，按照有关法律、法规的规定要求提供掌握的宏观经济、社会管理、网络安全等数据的，有关单位和个人应当及时提供。
整句前提与履行义务
-/
def check_a29264758ec6_39 : Rule :=
  ⟨"有关部门因履行职责需要，按照有关法律、法规的规定要求提供掌握的宏观经济、社会管理、网络安全等数据的", "有关单位和个人", "", "及时提供", .duty⟩
theorem rule_a29264758ec6_39 (e : Evidence) :
    review check_a29264758ec6_39 e = outcome check_a29264758ec6_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_39.context = .yes ∧ e.party check_a29264758ec6_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_39.action = .yes ∧ qualification check_a29264758ec6_39 e = .yes :=
  review_iff check_a29264758ec6_39 e
example : tests check_a29264758ec6_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
