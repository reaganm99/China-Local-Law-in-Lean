import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第三条（节选）　本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创造政策优、成本低、服务好、办事快的营商环境。
并列工作原则逐项记录
-/
def check_b953d58365b5_3 : Rule :=
  ⟨"本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创造政策优、成本低、服务好、办事快的营商环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_b953d58365b5_3 (e : Evidence) :
    review check_b953d58365b5_3 e = .recorded ↔ e.scope check_b953d58365b5_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_b953d58365b5_3.items ≠ [] ∧ (∀ x ∈ check_b953d58365b5_3.items, e.item x = .yes) ∧
      relationFact check_b953d58365b5_3 e = .yes :=
  recorded_iff check_b953d58365b5_3 e
example : tests check_b953d58365b5_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十条（节选）　本条例规定应当使用散装水泥、预拌混凝土的工程建设项目，其建设、设计和施工单位在编制概算、预算和上报计划时，应当按照使用散装水泥、预拌混凝土的要求编制。
并列工作原则逐项记录
-/
def check_e9342f51833b_10 : Rule :=
  ⟨"本条例规定应当使用散装水泥、预拌混凝土的工程建设项目，其建设、设计和施工单位在编制概算、预算和上报计划时，应当按照使用散装水泥、预拌混凝土的要求编制。", ["使用散装水泥", "预拌混凝土"], .plain⟩
theorem rule_e9342f51833b_10 (e : Evidence) :
    review check_e9342f51833b_10 e = .recorded ↔ e.scope check_e9342f51833b_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_e9342f51833b_10.items ≠ [] ∧ (∀ x ∈ check_e9342f51833b_10.items, e.item x = .yes) ∧
      relationFact check_e9342f51833b_10 e = .yes :=
  recorded_iff check_e9342f51833b_10 e
example : tests check_e9342f51833b_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第十五条（节选）　栖息地保护实行自然恢复为主、自然恢复与人工修复相结合的原则，恢复栖息地功能，提高栖息地质量。
原则的逐项及关联记录
-/
def check_8654a3aeaf9c_15 : Rule :=
  ⟨"栖息地保护实行自然恢复为主、自然恢复与人工修复相结合的原则，恢复栖息地功能，提高栖息地质量。", ["自然恢复为主", "自然恢复与人工修复相结合"], .link⟩
theorem rule_8654a3aeaf9c_15 (e : Evidence) :
    review check_8654a3aeaf9c_15 e = .recorded ↔ e.scope check_8654a3aeaf9c_15.passage = .yes ∧ e.sameCase = .yes ∧
      check_8654a3aeaf9c_15.items ≠ [] ∧ (∀ x ∈ check_8654a3aeaf9c_15.items, e.item x = .yes) ∧
      relationFact check_8654a3aeaf9c_15 e = .yes :=
  recorded_iff check_8654a3aeaf9c_15 e
example : tests check_8654a3aeaf9c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三十条（节选）　城市管理部门应当会同自然资源、市场监督管理等有关部门，按照方便群众、合理布局的原则，根据城乡规划，统筹考虑安全、市容、交通、环保等方面的因素，在征求社会公众意见后，确定本行政区域的食品小摊贩经营地点和时段，报本级人民政府批准后公布实施。
并列工作原则逐项记录
-/
def check_b335a1bc4d0c_30 : Rule :=
  ⟨"城市管理部门应当会同自然资源、市场监督管理等有关部门，按照方便群众、合理布局的原则，根据城乡规划，统筹考虑安全、市容、交通、环保等方面的因素，在征求社会公众意见后，确定本行政区域的食品小摊贩经营地点和时段，报本级人民政府批准后公布实施。", ["方便群众", "合理布局"], .plain⟩
theorem rule_b335a1bc4d0c_30 (e : Evidence) :
    review check_b335a1bc4d0c_30 e = .recorded ↔ e.scope check_b335a1bc4d0c_30.passage = .yes ∧ e.sameCase = .yes ∧
      check_b335a1bc4d0c_30.items ≠ [] ∧ (∀ x ∈ check_b335a1bc4d0c_30.items, e.item x = .yes) ∧
      relationFact check_b335a1bc4d0c_30 e = .yes :=
  recorded_iff check_b335a1bc4d0c_30 e
example : tests check_b335a1bc4d0c_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
