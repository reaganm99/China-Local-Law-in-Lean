import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第十七条（节选）　红碱淖保护区生态修复应当坚持山水林田湖草沙一体化保护与修复，实行自然恢复为主、自然恢复和人工修复相结合的系统治理，科学开展生态系统保护修复工作，提高红碱淖保护区生态系统质量。
核对同一事项的多项行动记录
-/
def check_78dccac06942_17 : Rule :=
  ⟨"红碱淖保护区生态修复应当", ["坚持山水林田湖草沙一体化保护与修复", "实行自然恢复为主、自然恢复和人工修复相结合的系统治理", "科学开展生态系统保护修复工作", "提高红碱淖保护区生态系统质量"]⟩
theorem rule_78dccac06942_17 (e : Evidence) :
    (review check_78dccac06942_17 e = .supported ↔
      check_78dccac06942_17.actions ≠ [] ∧ e.scope check_78dccac06942_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_78dccac06942_17.actions, e.action s = .yes) ∧
    (review check_78dccac06942_17 e = .gap ↔
      check_78dccac06942_17.actions ≠ [] ∧ e.scope check_78dccac06942_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_78dccac06942_17.actions, e.action s = .no) :=
  outcomes check_78dccac06942_17 e
example : tests check_78dccac06942_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十二条（节选）　编制城市总体规划，重大建设项目的布局规划，电力开发、石油化工、煤炭等高用水行业的专项规划以及法律、法规等规定的其他规划，应当依法进行水资源论证，保证规划的布局和规模与当地水资源条件相适应。
核对同一事项的多项行动记录
-/
def check_749cf656eb43_12 : Rule :=
  ⟨"编制城市总体规划，重大建设项目的布局规划，电力开发、石油化工、煤炭等高用水行业的专项规划以及法律、法规等规定的其他规划，应当", ["依法进行水资源论证", "保证规划的布局和规模与当地水资源条件相适应"]⟩
theorem rule_749cf656eb43_12 (e : Evidence) :
    (review check_749cf656eb43_12 e = .supported ↔
      check_749cf656eb43_12.actions ≠ [] ∧ e.scope check_749cf656eb43_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_749cf656eb43_12.actions, e.action s = .yes) ∧
    (review check_749cf656eb43_12 e = .gap ↔
      check_749cf656eb43_12.actions ≠ [] ∧ e.scope check_749cf656eb43_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_749cf656eb43_12.actions, e.action s = .no) :=
  outcomes check_749cf656eb43_12 e
example : tests check_749cf656eb43_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
