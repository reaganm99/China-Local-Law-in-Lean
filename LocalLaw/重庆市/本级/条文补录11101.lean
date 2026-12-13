import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四条（节选）　本市将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和发展营造稳定、公平、透明、可预期的良好环境。
并列工作原则逐项记录
-/
def check_01a011b1d5d0_4 : Rule :=
  ⟨"本市将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和发展营造稳定、公平、透明、可预期的良好环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_01a011b1d5d0_4 (e : Evidence) :
    review check_01a011b1d5d0_4 e = .recorded ↔ e.scope check_01a011b1d5d0_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_01a011b1d5d0_4.items ≠ [] ∧ (∀ x ∈ check_01a011b1d5d0_4.items, e.item x = .yes) ∧
      relationFact check_01a011b1d5d0_4 e = .yes :=
  recorded_iff check_01a011b1d5d0_4 e
example : tests check_01a011b1d5d0_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_ec5f7c1f0bbc_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_ec5f7c1f0bbc_2 (e : Evidence) :
    review check_ec5f7c1f0bbc_2 e = .recorded ↔ e.scope check_ec5f7c1f0bbc_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_ec5f7c1f0bbc_2.items ≠ [] ∧ (∀ x ∈ check_ec5f7c1f0bbc_2.items, e.item x = .yes) ∧
      relationFact check_ec5f7c1f0bbc_2 e = .yes :=
  recorded_iff check_ec5f7c1f0bbc_2 e
example : tests check_ec5f7c1f0bbc_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十四条（节选）　移民资金实行统一计划、分级管理、专款专用，区县（自治县）人民政府和有关单位应在包干的限额内安排使用移民资金，并确保移民搬迁安置任务的按期完成。
并列措施记录核对
-/
def check_540e00300e52_44 : Rule :=
  ⟨"移民资金实行统一计划、分级管理、专款专用，区县（自治县）人民政府和有关单位应在包干的限额内安排使用移民资金，并确保移民搬迁安置任务的按期完成。", ["统一计划", "分级管理", "专款专用"], .series⟩
theorem rule_540e00300e52_44 (e : Evidence) :
    review check_540e00300e52_44 e = .recorded ↔ e.scope check_540e00300e52_44.passage = .yes ∧ e.sameCase = .yes ∧
      check_540e00300e52_44.items ≠ [] ∧ (∀ x ∈ check_540e00300e52_44.items, e.item x = .yes) ∧
      relationFact check_540e00300e52_44 e = .yes :=
  recorded_iff check_540e00300e52_44 e
example : tests check_540e00300e52_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三条（节选）　本市把扩大就业放在经济社会发展的突出位置，实施就业优先战略，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，以创业带动就业，保障重点群体就业，多渠道扩大就业。
并列工作原则逐项记录
-/
def check_e3ea40d64a96_3 : Rule :=
  ⟨"本市把扩大就业放在经济社会发展的突出位置，实施就业优先战略，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，以创业带动就业，保障重点群体就业，多渠道扩大就业。", ["劳动者自主择业", "市场调节就业", "政府促进就业"], .plain⟩
theorem rule_e3ea40d64a96_3 (e : Evidence) :
    review check_e3ea40d64a96_3 e = .recorded ↔ e.scope check_e3ea40d64a96_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e3ea40d64a96_3.items ≠ [] ∧ (∀ x ∈ check_e3ea40d64a96_3.items, e.item x = .yes) ∧
      relationFact check_e3ea40d64a96_3 e = .yes :=
  recorded_iff check_e3ea40d64a96_3 e
example : tests check_e3ea40d64a96_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四条（节选）　村镇供水坚持城乡供水一体化方向，实行政府主导与市场化运行相结合、生活用水优先与兼顾生产用水相结合、确保水质与保障水量相结合的原则。
原则的逐项及关联记录
-/
def check_c4c5ea623b58_4 : Rule :=
  ⟨"村镇供水坚持城乡供水一体化方向，实行政府主导与市场化运行相结合、生活用水优先与兼顾生产用水相结合、确保水质与保障水量相结合的原则。", ["政府主导与市场化运行相结合", "生活用水优先与兼顾生产用水相结合", "确保水质与保障水量相结合"], .link⟩
theorem rule_c4c5ea623b58_4 (e : Evidence) :
    review check_c4c5ea623b58_4 e = .recorded ↔ e.scope check_c4c5ea623b58_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_c4c5ea623b58_4.items ≠ [] ∧ (∀ x ∈ check_c4c5ea623b58_4.items, e.item x = .yes) ∧
      relationFact check_c4c5ea623b58_4 e = .yes :=
  recorded_iff check_c4c5ea623b58_4 e
example : tests check_c4c5ea623b58_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
