import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十二条（节选）　县级以上人民政府应当组织有关部门、企事业单位建立健全农业机械化和农艺结合机制，制定科学合理的农业机械作业和农艺规范，推动农业机械与农业育种、栽培模式等相适应。
明示主体的整句履行义务
-/
def check_1feeab2ab626_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织有关部门、企事业单位建立健全农业机械化和农艺结合机制，制定科学合理的农业机械作业和农艺规范，推动农业机械与农业育种、栽培模式等相适应", .duty⟩
theorem rule_1feeab2ab626_12 (e : Evidence) :
    review check_1feeab2ab626_12 e = outcome check_1feeab2ab626_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_12.context = .yes ∧ e.party check_1feeab2ab626_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_12.action = .yes ∧ qualification check_1feeab2ab626_12 e = .yes :=
  review_iff check_1feeab2ab626_12 e
example : tests check_1feeab2ab626_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十五条（节选）　村民委员会、居民委员会、业主委员会和物业服务企业应当协助做好实有人口和房屋租赁使用中的治安管理相关工作。
明示主体的整句履行义务
-/
def check_3daff42bd4b6_25 : Rule :=
  ⟨"村民委员会、居民委员会、业主委员会和物业服务企业", "村民委员会、居民委员会、业主委员会和物业服务企业", "", "协助做好实有人口和房屋租赁使用中的治安管理相关工作", .duty⟩
theorem rule_3daff42bd4b6_25 (e : Evidence) :
    review check_3daff42bd4b6_25 e = outcome check_3daff42bd4b6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_25.context = .yes ∧ e.party check_3daff42bd4b6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_25.action = .yes ∧ qualification check_3daff42bd4b6_25 e = .yes :=
  review_iff check_3daff42bd4b6_25 e
example : tests check_3daff42bd4b6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第七条（节选）　县级以上人民政府应当扶持和引导野生植物人工培育种植基地建设，支持有条件的单位和个人培育种植珍贵、稀有野生植物。
明示主体的整句履行义务
-/
def check_e2f21b789202_7 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "扶持和引导野生植物人工培育种植基地建设，支持有条件的单位和个人培育种植珍贵、稀有野生植物", .duty⟩
theorem rule_e2f21b789202_7 (e : Evidence) :
    review check_e2f21b789202_7 e = outcome check_e2f21b789202_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f21b789202_7.context = .yes ∧ e.party check_e2f21b789202_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f21b789202_7.action = .yes ∧ qualification check_e2f21b789202_7 e = .yes :=
  review_iff check_e2f21b789202_7 e
example : tests check_e2f21b789202_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
