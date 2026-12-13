import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第三条（节选）　公园事业发展应当坚持政府主导、规划引领、规范建设、科学管理、社会参与、充分利用的原则，建设全域公园体系。
核对同一事项的多项行动记录
-/
def check_d615cb1ded8d_3 : Rule :=
  ⟨"公园事业发展应当", ["坚持政府主导、规划引领、规范建设、科学管理、社会参与、充分利用的原则", "建设全域公园体系"]⟩
theorem rule_d615cb1ded8d_3 (e : Evidence) :
    (review check_d615cb1ded8d_3 e = .supported ↔
      check_d615cb1ded8d_3.actions ≠ [] ∧ e.scope check_d615cb1ded8d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d615cb1ded8d_3.actions, e.action s = .yes) ∧
    (review check_d615cb1ded8d_3 e = .gap ↔
      check_d615cb1ded8d_3.actions ≠ [] ∧ e.scope check_d615cb1ded8d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d615cb1ded8d_3.actions, e.action s = .no) :=
  outcomes check_d615cb1ded8d_3 e
example : tests check_d615cb1ded8d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十五条（节选）　城市更新应当修复完善湖泊、河流、湿地以及城市生态基础设施，改善城市生态环境。
核对同一事项的多项行动记录
-/
def check_efbf6f3cbffc_25 : Rule :=
  ⟨"城市更新应当", ["修复完善湖泊、河流、湿地以及城市生态基础设施", "改善城市生态环境"]⟩
theorem rule_efbf6f3cbffc_25 (e : Evidence) :
    (review check_efbf6f3cbffc_25 e = .supported ↔
      check_efbf6f3cbffc_25.actions ≠ [] ∧ e.scope check_efbf6f3cbffc_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_efbf6f3cbffc_25.actions, e.action s = .yes) ∧
    (review check_efbf6f3cbffc_25 e = .gap ↔
      check_efbf6f3cbffc_25.actions ≠ [] ∧ e.scope check_efbf6f3cbffc_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_efbf6f3cbffc_25.actions, e.action s = .no) :=
  outcomes check_efbf6f3cbffc_25 e
example : tests check_efbf6f3cbffc_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第六条（节选）　全社会应当积极践行社会主义核心价值观，弘扬中华民族敬老、养老、助老的传统美德，树立尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_de787ca0874e_6 : Rule :=
  ⟨"全社会应当", ["积极践行社会主义核心价值观", "弘扬中华民族敬老、养老、助老的传统美德", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_de787ca0874e_6 (e : Evidence) :
    (review check_de787ca0874e_6 e = .supported ↔
      check_de787ca0874e_6.actions ≠ [] ∧ e.scope check_de787ca0874e_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_de787ca0874e_6.actions, e.action s = .yes) ∧
    (review check_de787ca0874e_6 e = .gap ↔
      check_de787ca0874e_6.actions ≠ [] ∧ e.scope check_de787ca0874e_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_de787ca0874e_6.actions, e.action s = .no) :=
  outcomes check_de787ca0874e_6 e
example : tests check_de787ca0874e_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第四条（节选）　开发、利用、节约、保护水资源和防治水害，应当全面规划、统筹兼顾、标本兼治、综合利用、有效保护、讲求效益，发挥水资源的多种功能，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_c6737056e579_4 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害，应当", ["全面规划、统筹兼顾、标本兼治、综合利用、有效保护、讲求效益", "发挥水资源的多种功能", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_c6737056e579_4 (e : Evidence) :
    (review check_c6737056e579_4 e = .supported ↔
      check_c6737056e579_4.actions ≠ [] ∧ e.scope check_c6737056e579_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c6737056e579_4.actions, e.action s = .yes) ∧
    (review check_c6737056e579_4 e = .gap ↔
      check_c6737056e579_4.actions ≠ [] ∧ e.scope check_c6737056e579_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c6737056e579_4.actions, e.action s = .no) :=
  outcomes check_c6737056e579_4 e
example : tests check_c6737056e579_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
