import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治丹东建设，保障在法治轨道上实现丹东全面振兴发展。
适用语境与履行义务
-/
def check_ceb1fe453721_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治丹东建设，保障在法治轨道上实现丹东全面振兴发展", .duty⟩
theorem rule_ceb1fe453721_3 (e : Evidence) :
    review check_ceb1fe453721_3 e = outcome check_ceb1fe453721_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ceb1fe453721_3.context = .yes ∧ e.party check_ceb1fe453721_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ceb1fe453721_3.action = .yes ∧ qualification check_ceb1fe453721_3 e = .yes :=
  review_iff check_ceb1fe453721_3 e
example : tests check_ceb1fe453721_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第六十三条（节选）　市、县（市、区）人民政府及其有关部门应当对养老服务领域非法集资、诈骗等违法行为的有关情况进行监测和分析，加强风险提示。
适用语境与履行义务
-/
def check_76b65bc62918_63 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "对养老服务领域非法集资、诈骗等违法行为的有关情况进行监测和分析，加强风险提示", .duty⟩
theorem rule_76b65bc62918_63 (e : Evidence) :
    review check_76b65bc62918_63 e = outcome check_76b65bc62918_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_76b65bc62918_63.context = .yes ∧ e.party check_76b65bc62918_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76b65bc62918_63.action = .yes ∧ qualification check_76b65bc62918_63 e = .yes :=
  review_iff check_76b65bc62918_63 e
example : tests check_76b65bc62918_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第十四条（节选）　设置道路停车泊位应当符合区域道路停放总量控制要求，与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应。
适用语境与履行义务
-/
def check_29cafb5215a4_14 : Rule :=
  ⟨"设置道路停车泊位", "设置道路停车泊位", "", "符合区域道路停放总量控制要求，与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应", .duty⟩
theorem rule_29cafb5215a4_14 (e : Evidence) :
    review check_29cafb5215a4_14 e = outcome check_29cafb5215a4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_29cafb5215a4_14.context = .yes ∧ e.party check_29cafb5215a4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29cafb5215a4_14.action = .yes ∧ qualification check_29cafb5215a4_14 e = .yes :=
  review_iff check_29cafb5215a4_14 e
example : tests check_29cafb5215a4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
