import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十九条（节选）　政务服务大厅按照统一入口、统一平台、统一标准的原则推行集成服务，逐步推广综合窗口设置，实行前台综合受理、后台分类审批、统一窗口出件。
并列工作原则逐项记录
-/
def check_1374f146715e_29 : Rule :=
  ⟨"政务服务大厅按照统一入口、统一平台、统一标准的原则推行集成服务，逐步推广综合窗口设置，实行前台综合受理、后台分类审批、统一窗口出件。", ["统一入口", "统一平台", "统一标准"], .plain⟩
theorem rule_1374f146715e_29 (e : Evidence) :
    review check_1374f146715e_29 e = .recorded ↔ e.scope check_1374f146715e_29.passage = .yes ∧ e.sameCase = .yes ∧
      check_1374f146715e_29.items ≠ [] ∧ (∀ x ∈ check_1374f146715e_29.items, e.item x = .yes) ∧
      relationFact check_1374f146715e_29 e = .yes :=
  recorded_iff check_1374f146715e_29 e
example : tests check_1374f146715e_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十三条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_cbc36c1f145c_13 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_cbc36c1f145c_13 (e : Evidence) :
    review check_cbc36c1f145c_13 e = .recorded ↔ e.scope check_cbc36c1f145c_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_cbc36c1f145c_13.items ≠ [] ∧ (∀ x ∈ check_cbc36c1f145c_13.items, e.item x = .yes) ∧
      relationFact check_cbc36c1f145c_13 e = .yes :=
  recorded_iff check_cbc36c1f145c_13 e
example : tests check_cbc36c1f145c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第六条（节选）　实行开发水源、保护水源、计划用水、节约用水、保障水质安全的原则。
并列工作原则逐项记录
-/
def check_f2d8f4d6441a_6 : Rule :=
  ⟨"实行开发水源、保护水源、计划用水、节约用水、保障水质安全的原则。", ["开发水源", "保护水源", "计划用水", "节约用水", "保障水质安全"], .plain⟩
theorem rule_f2d8f4d6441a_6 (e : Evidence) :
    review check_f2d8f4d6441a_6 e = .recorded ↔ e.scope check_f2d8f4d6441a_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_f2d8f4d6441a_6.items ≠ [] ∧ (∀ x ∈ check_f2d8f4d6441a_6.items, e.item x = .yes) ∧
      relationFact check_f2d8f4d6441a_6 e = .yes :=
  recorded_iff check_f2d8f4d6441a_6 e
example : tests check_f2d8f4d6441a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第五条（节选）　城市道路管理实行统一规划、配套建设、协调发展和建设、养护、管理并重的原则。
原则的逐项及关联记录
-/
def check_986a460e49dd_5 : Rule :=
  ⟨"城市道路管理实行统一规划、配套建设、协调发展和建设、养护、管理并重的原则。", ["统一规划", "配套建设", "协调发展和建设", "养护", "管理并重"], .link⟩
theorem rule_986a460e49dd_5 (e : Evidence) :
    review check_986a460e49dd_5 e = .recorded ↔ e.scope check_986a460e49dd_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_986a460e49dd_5.items ≠ [] ∧ (∀ x ∈ check_986a460e49dd_5.items, e.item x = .yes) ∧
      relationFact check_986a460e49dd_5 e = .yes :=
  recorded_iff check_986a460e49dd_5 e
example : tests check_986a460e49dd_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
