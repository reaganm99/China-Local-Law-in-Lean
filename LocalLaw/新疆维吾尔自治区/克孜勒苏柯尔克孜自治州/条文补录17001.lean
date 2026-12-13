import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第七条（节选）　自治州和阿图什市人民政府应当加强阿图什无花果种质资源保护利用，完善品种选育和示范推广机制，建立阿图什无花果品种资源繁育基地，鼓励、支持高等院校、科研机构、企业及个人依法建设高标准采穗圃，开展良种繁育、提纯复壮等技术研究，培育、推广阿图什无花果新优品种和脱毒种苗。
同一主体整组行为的履行义务
-/
def check_db9752601df9_7 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州和阿图什市人民政府", "", "加强阿图什无花果种质资源保护利用，完善品种选育和示范推广机制，建立阿图什无花果品种资源繁育基地，鼓励、支持高等院校、科研机构、企业及个人依法建设高标准采穗圃，开展良种繁育、提纯复壮等技术研究，培育、推广阿图什无花果新优品种和脱毒种苗", .duty⟩
theorem rule_db9752601df9_7 (e : Evidence) :
    review check_db9752601df9_7 e = outcome check_db9752601df9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_7.context = .yes ∧ e.party check_db9752601df9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_7.action = .yes ∧ qualification check_db9752601df9_7 e = .yes :=
  review_iff check_db9752601df9_7 e
example : tests check_db9752601df9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
