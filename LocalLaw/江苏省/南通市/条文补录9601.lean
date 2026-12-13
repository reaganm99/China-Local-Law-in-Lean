import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第八条（节选）　全社会应当弘扬中华民族养老、孝老、敬老、助老的传统美德，积极践行社会主义核心价值观，树立尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_0b0128ef2a8e_8 : Rule :=
  ⟨"全社会应当", ["弘扬中华民族养老、孝老、敬老、助老的传统美德", "积极践行社会主义核心价值观", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_0b0128ef2a8e_8 (e : Evidence) :
    (review check_0b0128ef2a8e_8 e = .supported ↔
      check_0b0128ef2a8e_8.actions ≠ [] ∧ e.scope check_0b0128ef2a8e_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0b0128ef2a8e_8.actions, e.action s = .yes) ∧
    (review check_0b0128ef2a8e_8 e = .gap ↔
      check_0b0128ef2a8e_8.actions ≠ [] ∧ e.scope check_0b0128ef2a8e_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0b0128ef2a8e_8.actions, e.action s = .no) :=
  outcomes check_0b0128ef2a8e_8 e
example : tests check_0b0128ef2a8e_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三条（节选）　科技创新应当坚持中国共产党的领导，坚持创新在现代化建设全局中的核心地位，深入实施科教兴市战略、人才强市战略、创新驱动发展战略，强化企业创新主体地位，构建和完善以政府为引导、企业为主体、市场为导向、高等学校和科研机构为支撑、产学研深度融合的科技创新体系。
核对同一事项的多项行动记录
-/
def check_84f95c50e780_3 : Rule :=
  ⟨"科技创新应当", ["坚持中国共产党的领导", "坚持创新在现代化建设全局中的核心地位", "深入实施科教兴市战略、人才强市战略、创新驱动发展战略", "强化企业创新主体地位", "构建和完善以政府为引导、企业为主体、市场为导向、高等学校和科研机构为支撑、产学研深度融合的科技创新体系"]⟩
theorem rule_84f95c50e780_3 (e : Evidence) :
    (review check_84f95c50e780_3 e = .supported ↔
      check_84f95c50e780_3.actions ≠ [] ∧ e.scope check_84f95c50e780_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_84f95c50e780_3.actions, e.action s = .yes) ∧
    (review check_84f95c50e780_3 e = .gap ↔
      check_84f95c50e780_3.actions ≠ [] ∧ e.scope check_84f95c50e780_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_84f95c50e780_3.actions, e.action s = .no) :=
  outcomes check_84f95c50e780_3 e
example : tests check_84f95c50e780_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
