import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十一条（节选）　编制城市地下空间专项规划，应当坚持合理分层开发建设的原则，实行竖向分层立体综合开发、横向相关空间互相连通、地面建筑与地下工程协调配合。
核对同一事项的多项行动记录
-/
def check_d8950c058a24_11 : Rule :=
  ⟨"编制城市地下空间专项规划，应当", ["坚持合理分层开发建设的原则", "实行竖向分层立体综合开发、横向相关空间互相连通、地面建筑与地下工程协调配合"]⟩
theorem rule_d8950c058a24_11 (e : Evidence) :
    (review check_d8950c058a24_11 e = .supported ↔
      check_d8950c058a24_11.actions ≠ [] ∧ e.scope check_d8950c058a24_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d8950c058a24_11.actions, e.action s = .yes) ∧
    (review check_d8950c058a24_11 e = .gap ↔
      check_d8950c058a24_11.actions ≠ [] ∧ e.scope check_d8950c058a24_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d8950c058a24_11.actions, e.action s = .no) :=
  outcomes check_d8950c058a24_11 e
example : tests check_d8950c058a24_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第五条（节选）　城市供水应当坚持合理开发水源和计划用水、节约用水相结合，优先保障居民生活用水，统筹兼顾生产用水和其他用水。
核对同一事项的多项行动记录
-/
def check_5134dad0058b_5 : Rule :=
  ⟨"城市供水应当", ["坚持合理开发水源和计划用水、节约用水相结合", "优先保障居民生活用水", "统筹兼顾生产用水和其他用水"]⟩
theorem rule_5134dad0058b_5 (e : Evidence) :
    (review check_5134dad0058b_5 e = .supported ↔
      check_5134dad0058b_5.actions ≠ [] ∧ e.scope check_5134dad0058b_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5134dad0058b_5.actions, e.action s = .yes) ∧
    (review check_5134dad0058b_5 e = .gap ↔
      check_5134dad0058b_5.actions ≠ [] ∧ e.scope check_5134dad0058b_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5134dad0058b_5.actions, e.action s = .no) :=
  outcomes check_5134dad0058b_5 e
example : tests check_5134dad0058b_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十条（节选）　旅游资源开发应当注重突出本市地方特色，支持投资者培育新型旅游业态，开发具有创新性、对地方经济社会发展带动性强的旅游项目和产品。
核对同一事项的多项行动记录
-/
def check_6749ea80942f_10 : Rule :=
  ⟨"旅游资源开发应当", ["注重突出本市地方特色", "支持投资者培育新型旅游业态", "开发具有创新性、对地方经济社会发展带动性强的旅游项目和产品"]⟩
theorem rule_6749ea80942f_10 (e : Evidence) :
    (review check_6749ea80942f_10 e = .supported ↔
      check_6749ea80942f_10.actions ≠ [] ∧ e.scope check_6749ea80942f_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6749ea80942f_10.actions, e.action s = .yes) ∧
    (review check_6749ea80942f_10 e = .gap ↔
      check_6749ea80942f_10.actions ≠ [] ∧ e.scope check_6749ea80942f_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6749ea80942f_10.actions, e.action s = .no) :=
  outcomes check_6749ea80942f_10 e
example : tests check_6749ea80942f_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
