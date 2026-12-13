import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第七条（节选）　县级以上人民政府绿化委员会应当按照城乡绿化一体化的要求，制定义务植树规划和年度栽植计划，建立义务植树登记和考核、奖励制度。
整句前提与履行义务
-/
def check_0c077ca88687_7 : Rule :=
  ⟨"县级以上人民政府绿化委员会", "县级以上人民政府绿化委员会", "", "按照城乡绿化一体化的要求，制定义务植树规划和年度栽植计划，建立义务植树登记和考核、奖励制度", .duty⟩
theorem rule_0c077ca88687_7 (e : Evidence) :
    review check_0c077ca88687_7 e = outcome check_0c077ca88687_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c077ca88687_7.context = .yes ∧ e.party check_0c077ca88687_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c077ca88687_7.action = .yes ∧ qualification check_0c077ca88687_7 e = .yes :=
  review_iff check_0c077ca88687_7 e
example : tests check_0c077ca88687_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十四条（节选）　自治区和木卡姆艺术流传地人民政府应当采取措施，保护反映木卡姆艺术历史的特定场所和设施，支持利用旅游景区（点）、民族特色街区（民居）、民族传统节日、木卡姆艺术节，传播、展示木卡姆艺术。
整句前提与履行义务
-/
def check_76852e1327f0_14 : Rule :=
  ⟨"自治区和木卡姆艺术流传地人民政府", "自治区和木卡姆艺术流传地人民政府", "", "采取措施，保护反映木卡姆艺术历史的特定场所和设施，支持利用旅游景区（点）、民族特色街区（民居）、民族传统节日、木卡姆艺术节，传播、展示木卡姆艺术", .duty⟩
theorem rule_76852e1327f0_14 (e : Evidence) :
    review check_76852e1327f0_14 e = outcome check_76852e1327f0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_76852e1327f0_14.context = .yes ∧ e.party check_76852e1327f0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76852e1327f0_14.action = .yes ∧ qualification check_76852e1327f0_14 e = .yes :=
  review_iff check_76852e1327f0_14 e
example : tests check_76852e1327f0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
