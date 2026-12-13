import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十五条（节选）　政务服务大厅应当推广综合窗口设置，加强窗口服务力量配置和工作人员业务培训，实行前台综合受理、后台分类审批、统一窗口出件。
核对同一事项的多项行动记录
-/
def check_f5e52353b555_15 : Rule :=
  ⟨"政务服务大厅应当", ["推广综合窗口设置", "加强窗口服务力量配置和工作人员业务培训", "实行前台综合受理、后台分类审批、统一窗口出件"]⟩
theorem rule_f5e52353b555_15 (e : Evidence) :
    (review check_f5e52353b555_15 e = .supported ↔
      check_f5e52353b555_15.actions ≠ [] ∧ e.scope check_f5e52353b555_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5e52353b555_15.actions, e.action s = .yes) ∧
    (review check_f5e52353b555_15 e = .gap ↔
      check_f5e52353b555_15.actions ≠ [] ∧ e.scope check_f5e52353b555_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5e52353b555_15.actions, e.action s = .no) :=
  outcomes check_f5e52353b555_15 e
example : tests check_f5e52353b555_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十三条（节选）　有关行业主管部门应当加强对水电气热和通信网络等供应可靠性、稳定性和安全性的监督管理，保证供应质量符合国家、自治区和本市的有关规定。
核对同一事项的多项行动记录
-/
def check_f5e52353b555_33 : Rule :=
  ⟨"有关行业主管部门应当", ["加强对水电气热和通信网络等供应可靠性、稳定性和安全性的监督管理", "保证供应质量符合国家、自治区和本市的有关规定"]⟩
theorem rule_f5e52353b555_33 (e : Evidence) :
    (review check_f5e52353b555_33 e = .supported ↔
      check_f5e52353b555_33.actions ≠ [] ∧ e.scope check_f5e52353b555_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5e52353b555_33.actions, e.action s = .yes) ∧
    (review check_f5e52353b555_33 e = .gap ↔
      check_f5e52353b555_33.actions ≠ [] ∧ e.scope check_f5e52353b555_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5e52353b555_33.actions, e.action s = .no) :=
  outcomes check_f5e52353b555_33 e
example : tests check_f5e52353b555_33 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三条（节选）　文明行为促进工作应当坚持以人民为中心，遵循法治与德治相结合的原则，构建党委统一领导、政府组织实施、部门各负其责、公众共同参与、社会协同推进的工作机制。
核对同一事项的多项行动记录
-/
def check_ca1911cce052_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持以人民为中心", "遵循法治与德治相结合的原则", "构建党委统一领导、政府组织实施、部门各负其责、公众共同参与、社会协同推进的工作机制"]⟩
theorem rule_ca1911cce052_3 (e : Evidence) :
    (review check_ca1911cce052_3 e = .supported ↔
      check_ca1911cce052_3.actions ≠ [] ∧ e.scope check_ca1911cce052_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca1911cce052_3.actions, e.action s = .yes) ∧
    (review check_ca1911cce052_3 e = .gap ↔
      check_ca1911cce052_3.actions ≠ [] ∧ e.scope check_ca1911cce052_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca1911cce052_3.actions, e.action s = .no) :=
  outcomes check_ca1911cce052_3 e
example : tests check_ca1911cce052_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十七条（节选）　市、长城所在地旗县区人民政府及其文物主管部门应当组织科研机构、高等学校、社会组织和专家学者等，开展长城相关专题研究和学术交流，推动研究成果转化应用，提高长城保护管理水平。
核对同一事项的多项行动记录
-/
def check_f87695877851_27 : Rule :=
  ⟨"市、长城所在地旗县区人民政府及其文物主管部门应当", ["组织科研机构、高等学校、社会组织和专家学者等", "开展长城相关专题研究和学术交流", "推动研究成果转化应用", "提高长城保护管理水平"]⟩
theorem rule_f87695877851_27 (e : Evidence) :
    (review check_f87695877851_27 e = .supported ↔
      check_f87695877851_27.actions ≠ [] ∧ e.scope check_f87695877851_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f87695877851_27.actions, e.action s = .yes) ∧
    (review check_f87695877851_27 e = .gap ↔
      check_f87695877851_27.actions ≠ [] ∧ e.scope check_f87695877851_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f87695877851_27.actions, e.action s = .no) :=
  outcomes check_f87695877851_27 e
example : tests check_f87695877851_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
