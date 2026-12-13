import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治铁岭建设，保障在法治轨道上实现铁岭全面振兴。
适用语境与履行义务
-/
def check_7ec78885903d_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治铁岭建设，保障在法治轨道上实现铁岭全面振兴", .duty⟩
theorem rule_7ec78885903d_3 (e : Evidence) :
    review check_7ec78885903d_3 e = outcome check_7ec78885903d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec78885903d_3.context = .yes ∧ e.party check_7ec78885903d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec78885903d_3.action = .yes ∧ qualification check_7ec78885903d_3 e = .yes :=
  review_iff check_7ec78885903d_3 e
example : tests check_7ec78885903d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十三条（节选）　设置道路停车泊位应当符合有关标准或者规范。
适用语境与履行义务
-/
def check_b2fa615ae99b_13 : Rule :=
  ⟨"设置道路停车泊位", "设置道路停车泊位", "", "符合有关标准或者规范", .duty⟩
theorem rule_b2fa615ae99b_13 (e : Evidence) :
    review check_b2fa615ae99b_13 e = outcome check_b2fa615ae99b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2fa615ae99b_13.context = .yes ∧ e.party check_b2fa615ae99b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2fa615ae99b_13.action = .yes ∧ qualification check_b2fa615ae99b_13 e = .yes :=
  review_iff check_b2fa615ae99b_13 e
example : tests check_b2fa615ae99b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六条（节选）　有关部门应当建立目标责任机制，强化执法部门进小区执法的责任落实，及时依法处置住宅小区内各类违法行为。
适用语境与履行义务
-/
def check_834934156f6d_6 : Rule :=
  ⟨"有关部门", "有关部门", "", "建立目标责任机制，强化执法部门进小区执法的责任落实，及时依法处置住宅小区内各类违法行为", .duty⟩
theorem rule_834934156f6d_6 (e : Evidence) :
    review check_834934156f6d_6 e = outcome check_834934156f6d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_834934156f6d_6.context = .yes ∧ e.party check_834934156f6d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_834934156f6d_6.action = .yes ∧ qualification check_834934156f6d_6 e = .yes :=
  review_iff check_834934156f6d_6 e
example : tests check_834934156f6d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
