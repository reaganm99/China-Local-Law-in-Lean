import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强社会心理服务线上平台建设，依托精神卫生医疗机构或者其他具备条件的社会心理服务机构建立线上公益性心理援助平台，开通心理援助热线电话，提供专业化、个性化的心理健康服务。
明示主体的整句履行义务
-/
def check_c22166a9042d_13 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强社会心理服务线上平台建设，依托精神卫生医疗机构或者其他具备条件的社会心理服务机构建立线上公益性心理援助平台，开通心理援助热线电话，提供专业化、个性化的心理健康服务", .duty⟩
theorem rule_c22166a9042d_13 (e : Evidence) :
    review check_c22166a9042d_13 e = outcome check_c22166a9042d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c22166a9042d_13.context = .yes ∧ e.party check_c22166a9042d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c22166a9042d_13.action = .yes ∧ qualification check_c22166a9042d_13 e = .yes :=
  review_iff check_c22166a9042d_13 e
example : tests check_c22166a9042d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
