import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十八条（节选）　历史文化街区核心保护范围内，除历史建筑以外的房屋需要修缮的，应当落实保护规划的要求，保持房屋的高度、体量、外观形象、色彩等传统风貌。
核对同一事项的多项行动记录
-/
def check_97295f9ae7d5_18 : Rule :=
  ⟨"历史文化街区核心保护范围内，除历史建筑以外的房屋需要修缮的，应当", ["落实保护规划的要求", "保持房屋的高度、体量、外观形象、色彩等传统风貌"]⟩
theorem rule_97295f9ae7d5_18 (e : Evidence) :
    (review check_97295f9ae7d5_18 e = .supported ↔
      check_97295f9ae7d5_18.actions ≠ [] ∧ e.scope check_97295f9ae7d5_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_97295f9ae7d5_18.actions, e.action s = .yes) ∧
    (review check_97295f9ae7d5_18 e = .gap ↔
      check_97295f9ae7d5_18.actions ≠ [] ∧ e.scope check_97295f9ae7d5_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_97295f9ae7d5_18.actions, e.action s = .no) :=
  outcomes check_97295f9ae7d5_18 e
example : tests check_97295f9ae7d5_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第十一条（节选）　对传统村落和历史建筑保护应当科学规划、保护优先、合理利用，保持传统村落和历史建筑的真实性、完整性。
核对同一事项的多项行动记录
-/
def check_cea68238e033_11 : Rule :=
  ⟨"对传统村落和历史建筑保护应当", ["科学规划、保护优先、合理利用", "保持传统村落和历史建筑的真实性、完整性"]⟩
theorem rule_cea68238e033_11 (e : Evidence) :
    (review check_cea68238e033_11 e = .supported ↔
      check_cea68238e033_11.actions ≠ [] ∧ e.scope check_cea68238e033_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cea68238e033_11.actions, e.action s = .yes) ∧
    (review check_cea68238e033_11 e = .gap ↔
      check_cea68238e033_11.actions ≠ [] ∧ e.scope check_cea68238e033_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cea68238e033_11.actions, e.action s = .no) :=
  outcomes check_cea68238e033_11 e
example : tests check_cea68238e033_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第三条（节选）　市容管理工作应当坚持以人民为中心，遵循统一领导、分级管理、公众参与、社会监督的原则。
核对同一事项的多项行动记录
-/
def check_3abed9de5f4e_3 : Rule :=
  ⟨"市容管理工作应当", ["坚持以人民为中心", "遵循统一领导、分级管理、公众参与、社会监督的原则"]⟩
theorem rule_3abed9de5f4e_3 (e : Evidence) :
    (review check_3abed9de5f4e_3 e = .supported ↔
      check_3abed9de5f4e_3.actions ≠ [] ∧ e.scope check_3abed9de5f4e_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3abed9de5f4e_3.actions, e.action s = .yes) ∧
    (review check_3abed9de5f4e_3 e = .gap ↔
      check_3abed9de5f4e_3.actions ≠ [] ∧ e.scope check_3abed9de5f4e_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3abed9de5f4e_3.actions, e.action s = .no) :=
  outcomes check_3abed9de5f4e_3 e
example : tests check_3abed9de5f4e_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
