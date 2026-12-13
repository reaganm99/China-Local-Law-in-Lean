import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五条（节选）　自治区级立法应当坚持以人民为中心，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_a43a4efdddf9_5 : Rule :=
  ⟨"自治区级立法应当", ["坚持以人民为中心", "坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_a43a4efdddf9_5 (e : Evidence) :
    (review check_a43a4efdddf9_5 e = .supported ↔
      check_a43a4efdddf9_5.actions ≠ [] ∧ e.scope check_a43a4efdddf9_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a43a4efdddf9_5.actions, e.action s = .yes) ∧
    (review check_a43a4efdddf9_5 e = .gap ↔
      check_a43a4efdddf9_5.actions ≠ [] ∧ e.scope check_a43a4efdddf9_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a43a4efdddf9_5.actions, e.action s = .no) :=
  outcomes check_a43a4efdddf9_5 e
example : tests check_a43a4efdddf9_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第八条（节选）　自治区级立法应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法。
核对同一事项的多项行动记录
-/
def check_a43a4efdddf9_8 : Rule :=
  ⟨"自治区级立法应当", ["坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", "完善立法制度", "健全立法机制", "推进科学立法、民主立法、依法立法"]⟩
theorem rule_a43a4efdddf9_8 (e : Evidence) :
    (review check_a43a4efdddf9_8 e = .supported ↔
      check_a43a4efdddf9_8.actions ≠ [] ∧ e.scope check_a43a4efdddf9_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a43a4efdddf9_8.actions, e.action s = .yes) ∧
    (review check_a43a4efdddf9_8 e = .gap ↔
      check_a43a4efdddf9_8.actions ≠ [] ∧ e.scope check_a43a4efdddf9_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a43a4efdddf9_8.actions, e.action s = .no) :=
  outcomes check_a43a4efdddf9_8 e
example : tests check_a43a4efdddf9_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第二十八条（节选）　各族群众应当增强国家意识、公民意识、法治意识、中华民族共同体意识，自觉维护国家利益和民族团结大局。
核对同一事项的多项行动记录
-/
def check_4959a571f2ad_28 : Rule :=
  ⟨"各族群众应当", ["增强国家意识、公民意识、法治意识、中华民族共同体意识", "自觉维护国家利益和民族团结大局"]⟩
theorem rule_4959a571f2ad_28 (e : Evidence) :
    (review check_4959a571f2ad_28 e = .supported ↔
      check_4959a571f2ad_28.actions ≠ [] ∧ e.scope check_4959a571f2ad_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4959a571f2ad_28.actions, e.action s = .yes) ∧
    (review check_4959a571f2ad_28 e = .gap ↔
      check_4959a571f2ad_28.actions ≠ [] ∧ e.scope check_4959a571f2ad_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4959a571f2ad_28.actions, e.action s = .no) :=
  outcomes check_4959a571f2ad_28 e
example : tests check_4959a571f2ad_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
