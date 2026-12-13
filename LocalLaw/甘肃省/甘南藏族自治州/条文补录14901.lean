import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第七条（节选）　自治州、县（市）人民政府应当建立公共文化服务人才引进、培养和激励机制，培养乡土文化人才、文化能人，加强公共文化服务人才队伍建设。
明示主体的整句履行义务
-/
def check_0d34c929c5ad_7 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立公共文化服务人才引进、培养和激励机制，培养乡土文化人才、文化能人，加强公共文化服务人才队伍建设", .duty⟩
theorem rule_0d34c929c5ad_7 (e : Evidence) :
    review check_0d34c929c5ad_7 e = outcome check_0d34c929c5ad_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_7.context = .yes ∧ e.party check_0d34c929c5ad_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_7.action = .yes ∧ qualification check_0d34c929c5ad_7 e = .yes :=
  review_iff check_0d34c929c5ad_7 e
example : tests check_0d34c929c5ad_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十九条（节选）　自治州、县市人民政府应当制定城镇供热应急预案，建立相应的组织指挥系统和资金、物资、设备保障体系，完善供热能源保障、备用热源建设等安全供热保障体系。
明示主体的整句履行义务
-/
def check_8b75c0677101_29 : Rule :=
  ⟨"自治州、县市人民政府", "自治州、县市人民政府", "", "制定城镇供热应急预案，建立相应的组织指挥系统和资金、物资、设备保障体系，完善供热能源保障、备用热源建设等安全供热保障体系", .duty⟩
theorem rule_8b75c0677101_29 (e : Evidence) :
    review check_8b75c0677101_29 e = outcome check_8b75c0677101_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_29.context = .yes ∧ e.party check_8b75c0677101_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_29.action = .yes ∧ qualification check_8b75c0677101_29 e = .yes :=
  review_iff check_8b75c0677101_29 e
example : tests check_8b75c0677101_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十五条（节选）　自治州、县（市）人民政府教育部门应当依法将黄河文化融入中小学教育教学过程，培养青少年对黄河文化的认同感、自豪感和保护传承的使命感，铸牢中华民族共同体意识。
明示主体的整句履行义务
-/
def check_730c99375a64_25 : Rule :=
  ⟨"自治州、县（市）人民政府教育部门", "自治州、县（市）人民政府教育部门", "", "依法将黄河文化融入中小学教育教学过程，培养青少年对黄河文化的认同感、自豪感和保护传承的使命感，铸牢中华民族共同体意识", .duty⟩
theorem rule_730c99375a64_25 (e : Evidence) :
    review check_730c99375a64_25 e = outcome check_730c99375a64_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_25.context = .yes ∧ e.party check_730c99375a64_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_25.action = .yes ∧ qualification check_730c99375a64_25 e = .yes :=
  review_iff check_730c99375a64_25 e
example : tests check_730c99375a64_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
