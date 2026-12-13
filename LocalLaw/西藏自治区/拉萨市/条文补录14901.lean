import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十九条（节选）　市、县（区）文化和旅游主管部门应当会同公安、交通运输等部门在通往景区（点）的道路设置位置科学、布局合理、指向清晰的旅游标识、标牌，并根据需要及时更新和增补。
明示主体的整句履行义务
-/
def check_f15b0f499e32_39 : Rule :=
  ⟨"市、县（区）文化和旅游主管部门", "市、县（区）文化和旅游主管部门", "", "会同公安、交通运输等部门在通往景区（点）的道路设置位置科学、布局合理、指向清晰的旅游标识、标牌，并根据需要及时更新和增补", .duty⟩
theorem rule_f15b0f499e32_39 (e : Evidence) :
    review check_f15b0f499e32_39 e = outcome check_f15b0f499e32_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f15b0f499e32_39.context = .yes ∧ e.party check_f15b0f499e32_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f15b0f499e32_39.action = .yes ∧ qualification check_f15b0f499e32_39 e = .yes :=
  review_iff check_f15b0f499e32_39 e
example : tests check_f15b0f499e32_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第四条（节选）　市、县（区）人民政府应当加强领导，建立由公安、城市管理、农业农村、卫生健康、市场监督管理和其他相关部门参加的养犬管理工作协调机制，将养犬管理作为创建文明城市和社会综合治理的重要内容。
明示主体的整句履行义务
-/
def check_d62ee5de5ed7_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加强领导，建立由公安、城市管理、农业农村、卫生健康、市场监督管理和其他相关部门参加的养犬管理工作协调机制，将养犬管理作为创建文明城市和社会综合治理的重要内容", .duty⟩
theorem rule_d62ee5de5ed7_4 (e : Evidence) :
    review check_d62ee5de5ed7_4 e = outcome check_d62ee5de5ed7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62ee5de5ed7_4.context = .yes ∧ e.party check_d62ee5de5ed7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62ee5de5ed7_4.action = .yes ∧ qualification check_d62ee5de5ed7_4 e = .yes :=
  review_iff check_d62ee5de5ed7_4 e
example : tests check_d62ee5de5ed7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第八条（节选）　公安、农业农村、卫生健康等部门应当通过多种形式，加强养犬公德教育，开展依法文明养犬和预防狂犬病的宣传。
明示主体的整句履行义务
-/
def check_d62ee5de5ed7_8 : Rule :=
  ⟨"公安、农业农村、卫生健康等部门", "公安、农业农村、卫生健康等部门", "", "通过多种形式，加强养犬公德教育，开展依法文明养犬和预防狂犬病的宣传", .duty⟩
theorem rule_d62ee5de5ed7_8 (e : Evidence) :
    review check_d62ee5de5ed7_8 e = outcome check_d62ee5de5ed7_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62ee5de5ed7_8.context = .yes ∧ e.party check_d62ee5de5ed7_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62ee5de5ed7_8.action = .yes ∧ qualification check_d62ee5de5ed7_8 e = .yes :=
  review_iff check_d62ee5de5ed7_8 e
example : tests check_d62ee5de5ed7_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
