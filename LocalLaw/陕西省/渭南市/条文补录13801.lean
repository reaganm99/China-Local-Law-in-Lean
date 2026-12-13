import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十六条（节选）　北部山区范围内破坏山体修复治理工作应当坚持实行“谁管理谁负责、谁开发谁修复、谁破坏谁治理”的责任机制。
适用语境与履行义务
-/
def check_0373655375c3_46 : Rule :=
  ⟨"北部山区范围内破坏山体修复治理工作", "北部山区范围内破坏山体修复治理工作", "", "坚持实行“谁管理谁负责、谁开发谁修复、谁破坏谁治理”的责任机制", .duty⟩
theorem rule_0373655375c3_46 (e : Evidence) :
    review check_0373655375c3_46 e = outcome check_0373655375c3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0373655375c3_46.context = .yes ∧ e.party check_0373655375c3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0373655375c3_46.action = .yes ∧ qualification check_0373655375c3_46 e = .yes :=
  review_iff check_0373655375c3_46 e
example : tests check_0373655375c3_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第十九条（节选）　市、县（市、区）建筑工地扬尘污染防治行政主管部门应当建立健全建筑工地扬尘污染防治投诉、举报和奖励制度。
适用语境与履行义务
-/
def check_f964e7431002_19 : Rule :=
  ⟨"市、县（市、区）建筑工地扬尘污染防治行政主管部门", "市、县（市、区）建筑工地扬尘污染防治行政主管部门", "", "建立健全建筑工地扬尘污染防治投诉、举报和奖励制度", .duty⟩
theorem rule_f964e7431002_19 (e : Evidence) :
    review check_f964e7431002_19 e = outcome check_f964e7431002_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f964e7431002_19.context = .yes ∧ e.party check_f964e7431002_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f964e7431002_19.action = .yes ∧ qualification check_f964e7431002_19 e = .yes :=
  review_iff check_f964e7431002_19 e
example : tests check_f964e7431002_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当坚持系统治理，加强湿地修复工作，坚持自然恢复为主、自然恢复与人工修复相结合，恢复湿地面积，提高湿地生态系统质量，对破碎化严重或者功能退化的自然湿地进行综合整治和修复，优先修复生态功能严重退化的重要湿地。
适用语境与履行义务
-/
def check_fa2fa2b150d9_23 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "坚持系统治理，加强湿地修复工作，坚持自然恢复为主、自然恢复与人工修复相结合，恢复湿地面积，提高湿地生态系统质量，对破碎化严重或者功能退化的自然湿地进行综合整治和修复，优先修复生态功能严重退化的重要湿地", .duty⟩
theorem rule_fa2fa2b150d9_23 (e : Evidence) :
    review check_fa2fa2b150d9_23 e = outcome check_fa2fa2b150d9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa2fa2b150d9_23.context = .yes ∧ e.party check_fa2fa2b150d9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa2fa2b150d9_23.action = .yes ∧ qualification check_fa2fa2b150d9_23 e = .yes :=
  review_iff check_fa2fa2b150d9_23 e
example : tests check_fa2fa2b150d9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
