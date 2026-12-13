import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第三条（节选）　农村公路的发展应当坚持因地制宜、统筹规划、保障投入、建养并重、安全畅通的原则，实行政府主导、社会参与、分级负责。
核对同一事项的多项行动记录
-/
def check_52e8080f99df_3 : Rule :=
  ⟨"农村公路的发展应当", ["坚持因地制宜、统筹规划、保障投入、建养并重、安全畅通的原则", "实行政府主导、社会参与、分级负责"]⟩
theorem rule_52e8080f99df_3 (e : Evidence) :
    (review check_52e8080f99df_3 e = .supported ↔
      check_52e8080f99df_3.actions ≠ [] ∧ e.scope check_52e8080f99df_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_52e8080f99df_3.actions, e.action s = .yes) ∧
    (review check_52e8080f99df_3 e = .gap ↔
      check_52e8080f99df_3.actions ≠ [] ∧ e.scope check_52e8080f99df_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_52e8080f99df_3.actions, e.action s = .no) :=
  outcomes check_52e8080f99df_3 e
example : tests check_52e8080f99df_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三条（节选）　水资源开发、利用、节约、保护和管理，应当坚持以水定城、以水定地、以水定人、以水定产，全面规划、统筹兼顾、科学配置、综合利用，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_c2dd07cbd482_3 : Rule :=
  ⟨"水资源开发、利用、节约、保护和管理，应当", ["坚持以水定城、以水定地、以水定人、以水定产", "全面规划、统筹兼顾、科学配置、综合利用", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_c2dd07cbd482_3 (e : Evidence) :
    (review check_c2dd07cbd482_3 e = .supported ↔
      check_c2dd07cbd482_3.actions ≠ [] ∧ e.scope check_c2dd07cbd482_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c2dd07cbd482_3.actions, e.action s = .yes) ∧
    (review check_c2dd07cbd482_3 e = .gap ↔
      check_c2dd07cbd482_3.actions ≠ [] ∧ e.scope check_c2dd07cbd482_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c2dd07cbd482_3.actions, e.action s = .no) :=
  outcomes check_c2dd07cbd482_3 e
example : tests check_c2dd07cbd482_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
