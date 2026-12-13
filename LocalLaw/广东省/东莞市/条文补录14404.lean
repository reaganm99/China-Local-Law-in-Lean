import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第四十条（节选）　报刊、广播、电视、网络等公共媒体应当积极宣传文明行为促进工作，刊播公益广告，宣传先进典型，加强对不文明行为的舆论监督，曝光不文明现象，营造全社会鼓励和促进文明行为的氛围。
适用语境与履行义务
-/
def check_c6ed0a405891_40 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体", "报刊、广播、电视、网络等公共媒体", "", "积极宣传文明行为促进工作，刊播公益广告，宣传先进典型，加强对不文明行为的舆论监督，曝光不文明现象，营造全社会鼓励和促进文明行为的氛围", .duty⟩
theorem rule_c6ed0a405891_40 (e : Evidence) :
    review check_c6ed0a405891_40 e = outcome check_c6ed0a405891_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6ed0a405891_40.context = .yes ∧ e.party check_c6ed0a405891_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6ed0a405891_40.action = .yes ∧ qualification check_c6ed0a405891_40 e = .yes :=
  review_iff check_c6ed0a405891_40 e
example : tests check_c6ed0a405891_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十一条（节选）　本市行政区域内生产、销售的电动自行车应当获得强制性产品认证。
适用语境与履行义务
-/
def check_005da758baf8_11 : Rule :=
  ⟨"本市行政区域内生产、销售的电动自行车", "本市行政区域内生产、销售的电动自行车", "", "获得强制性产品认证", .duty⟩
theorem rule_005da758baf8_11 (e : Evidence) :
    review check_005da758baf8_11 e = outcome check_005da758baf8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_005da758baf8_11.context = .yes ∧ e.party check_005da758baf8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_005da758baf8_11.action = .yes ∧ qualification check_005da758baf8_11 e = .yes :=
  review_iff check_005da758baf8_11 e
example : tests check_005da758baf8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
