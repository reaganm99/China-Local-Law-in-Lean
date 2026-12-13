import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第四条（节选）　制定和实施城乡规划，应当注重生态宜居和可持续发展，依法保护和利用自然资源和历史文化遗产，突出民族风格和地方特色。
核对同一事项的多项行动记录
-/
def check_086cb1fe16be_4 : Rule :=
  ⟨"制定和实施城乡规划，应当", ["注重生态宜居和可持续发展", "依法保护和利用自然资源和历史文化遗产", "突出民族风格和地方特色"]⟩
theorem rule_086cb1fe16be_4 (e : Evidence) :
    (review check_086cb1fe16be_4 e = .supported ↔
      check_086cb1fe16be_4.actions ≠ [] ∧ e.scope check_086cb1fe16be_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_086cb1fe16be_4.actions, e.action s = .yes) ∧
    (review check_086cb1fe16be_4 e = .gap ↔
      check_086cb1fe16be_4.actions ≠ [] ∧ e.scope check_086cb1fe16be_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_086cb1fe16be_4.actions, e.action s = .no) :=
  outcomes check_086cb1fe16be_4 e
example : tests check_086cb1fe16be_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十六条（节选）　市、县级人民政府商务主管部门应当制定相关政策措施，支持桂林米粉品牌形象门店建设，优化桂林米粉即食门店餐饮服务环境，增强美食体验感。
核对同一事项的多项行动记录
-/
def check_5b2b4ccb410b_16 : Rule :=
  ⟨"市、县级人民政府商务主管部门应当", ["制定相关政策措施", "支持桂林米粉品牌形象门店建设", "优化桂林米粉即食门店餐饮服务环境", "增强美食体验感"]⟩
theorem rule_5b2b4ccb410b_16 (e : Evidence) :
    (review check_5b2b4ccb410b_16 e = .supported ↔
      check_5b2b4ccb410b_16.actions ≠ [] ∧ e.scope check_5b2b4ccb410b_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5b2b4ccb410b_16.actions, e.action s = .yes) ∧
    (review check_5b2b4ccb410b_16 e = .gap ↔
      check_5b2b4ccb410b_16.actions ≠ [] ∧ e.scope check_5b2b4ccb410b_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5b2b4ccb410b_16.actions, e.action s = .no) :=
  outcomes check_5b2b4ccb410b_16 e
example : tests check_5b2b4ccb410b_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
