import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五条（节选）　知识城管委会应当鼓励和保护创新创业，促进国际创新合作。
核对同一事项的多项行动记录
-/
def check_49c462488d24_5 : Rule :=
  ⟨"知识城管委会应当", ["鼓励和保护创新创业", "促进国际创新合作"]⟩
theorem rule_49c462488d24_5 (e : Evidence) :
    (review check_49c462488d24_5 e = .supported ↔
      check_49c462488d24_5.actions ≠ [] ∧ e.scope check_49c462488d24_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_49c462488d24_5.actions, e.action s = .yes) ∧
    (review check_49c462488d24_5 e = .gap ↔
      check_49c462488d24_5.actions ≠ [] ∧ e.scope check_49c462488d24_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_49c462488d24_5.actions, e.action s = .no) :=
  outcomes check_49c462488d24_5 e
example : tests check_49c462488d24_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第七条（节选）　依法行政工作应当坚持以人民为中心，优化工作流程，提高行政效能，规范文明执法，注重行政效果和社会效果相统一。
核对同一事项的多项行动记录
-/
def check_d6ee9170b8fc_7 : Rule :=
  ⟨"依法行政工作应当", ["坚持以人民为中心", "优化工作流程", "提高行政效能", "规范文明执法", "注重行政效果和社会效果相统一"]⟩
theorem rule_d6ee9170b8fc_7 (e : Evidence) :
    (review check_d6ee9170b8fc_7 e = .supported ↔
      check_d6ee9170b8fc_7.actions ≠ [] ∧ e.scope check_d6ee9170b8fc_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d6ee9170b8fc_7.actions, e.action s = .yes) ∧
    (review check_d6ee9170b8fc_7 e = .gap ↔
      check_d6ee9170b8fc_7.actions ≠ [] ∧ e.scope check_d6ee9170b8fc_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d6ee9170b8fc_7.actions, e.action s = .no) :=
  outcomes check_d6ee9170b8fc_7 e
example : tests check_d6ee9170b8fc_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十九条（节选）　市规划和自然资源行政主管部门应当建立规划编制成果档案分类管理制度，规划组织编制机关在规划编制过程中同步收集整理档案。
核对同一事项的多项行动记录
-/
def check_394abda6a156_29 : Rule :=
  ⟨"市规划和自然资源行政主管部门应当", ["建立规划编制成果档案分类管理制度", "规划组织编制机关在规划编制过程中同步收集整理档案"]⟩
theorem rule_394abda6a156_29 (e : Evidence) :
    (review check_394abda6a156_29 e = .supported ↔
      check_394abda6a156_29.actions ≠ [] ∧ e.scope check_394abda6a156_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_394abda6a156_29.actions, e.action s = .yes) ∧
    (review check_394abda6a156_29 e = .gap ↔
      check_394abda6a156_29.actions ≠ [] ∧ e.scope check_394abda6a156_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_394abda6a156_29.actions, e.action s = .no) :=
  outcomes check_394abda6a156_29 e
example : tests check_394abda6a156_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十四条（节选）　市、区人民政府及其行政管理部门在城中村改造中应当加强和创新社会治理，完善社会综合治理体制，建立健全跨部门信息共享、协同预警的信息交流和联防联控机制，维护社会稳定。
核对同一事项的多项行动记录
-/
def check_b0f3d1000090_34 : Rule :=
  ⟨"市、区人民政府及其行政管理部门在城中村改造中应当", ["加强和创新社会治理", "完善社会综合治理体制", "建立健全跨部门信息共享、协同预警的信息交流和联防联控机制", "维护社会稳定"]⟩
theorem rule_b0f3d1000090_34 (e : Evidence) :
    (review check_b0f3d1000090_34 e = .supported ↔
      check_b0f3d1000090_34.actions ≠ [] ∧ e.scope check_b0f3d1000090_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b0f3d1000090_34.actions, e.action s = .yes) ∧
    (review check_b0f3d1000090_34 e = .gap ↔
      check_b0f3d1000090_34.actions ≠ [] ∧ e.scope check_b0f3d1000090_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b0f3d1000090_34.actions, e.action s = .no) :=
  outcomes check_b0f3d1000090_34 e
example : tests check_b0f3d1000090_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十五条（节选）　管委会应当坚持可持续发展，落实生态环境分区管控，实施环境影响评价和排污许可管理制度，推进园区循环化改造和绿色工厂建设，推广应用清洁能源和节能减排降碳等环境保护技术，推行清洁生产，支持企业节能减排、降耗增效和减污降碳协同创新，发展低碳绿色产业。
核对同一事项的多项行动记录
-/
def check_fcb849798720_15 : Rule :=
  ⟨"管委会应当", ["坚持可持续发展", "落实生态环境分区管控", "实施环境影响评价和排污许可管理制度", "推进园区循环化改造和绿色工厂建设", "推广应用清洁能源和节能减排降碳等环境保护技术", "推行清洁生产", "支持企业节能减排、降耗增效和减污降碳协同创新", "发展低碳绿色产业"]⟩
theorem rule_fcb849798720_15 (e : Evidence) :
    (review check_fcb849798720_15 e = .supported ↔
      check_fcb849798720_15.actions ≠ [] ∧ e.scope check_fcb849798720_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fcb849798720_15.actions, e.action s = .yes) ∧
    (review check_fcb849798720_15 e = .gap ↔
      check_fcb849798720_15.actions ≠ [] ∧ e.scope check_fcb849798720_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fcb849798720_15.actions, e.action s = .no) :=
  outcomes check_fcb849798720_15 e
example : tests check_fcb849798720_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第三十一条（节选）　管委会应当依法制定奖励、资助等惠企惠民措施，编制公布政策兑现事项清单和办事指南并精准推送。
核对同一事项的多项行动记录
-/
def check_fcb849798720_31 : Rule :=
  ⟨"管委会应当", ["依法制定奖励、资助等惠企惠民措施", "编制公布政策兑现事项清单和办事指南并精准推送"]⟩
theorem rule_fcb849798720_31 (e : Evidence) :
    (review check_fcb849798720_31 e = .supported ↔
      check_fcb849798720_31.actions ≠ [] ∧ e.scope check_fcb849798720_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fcb849798720_31.actions, e.action s = .yes) ∧
    (review check_fcb849798720_31 e = .gap ↔
      check_fcb849798720_31.actions ≠ [] ∧ e.scope check_fcb849798720_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fcb849798720_31.actions, e.action s = .no) :=
  outcomes check_fcb849798720_31 e
example : tests check_fcb849798720_31 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
