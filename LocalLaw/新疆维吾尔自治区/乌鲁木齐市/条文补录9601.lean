import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五条（节选）　制定地方性法规应当坚持以人民为中心，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_4fb05441b184_5 : Rule :=
  ⟨"制定地方性法规应当", ["坚持以人民为中心", "坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_4fb05441b184_5 (e : Evidence) :
    (review check_4fb05441b184_5 e = .supported ↔
      check_4fb05441b184_5.actions ≠ [] ∧ e.scope check_4fb05441b184_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4fb05441b184_5.actions, e.action s = .yes) ∧
    (review check_4fb05441b184_5 e = .gap ↔
      check_4fb05441b184_5.actions ≠ [] ∧ e.scope check_4fb05441b184_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4fb05441b184_5.actions, e.action s = .no) :=
  outcomes check_4fb05441b184_5 e
example : tests check_4fb05441b184_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十条（节选）　城市绿地规划建设应当优化植物配置，加强植物物种保育，加大对珍稀、濒危植物的保护和繁衍。
核对同一事项的多项行动记录
-/
def check_ac4ce39fa7fc_10 : Rule :=
  ⟨"城市绿地规划建设应当", ["优化植物配置", "加强植物物种保育", "加大对珍稀、濒危植物的保护和繁衍"]⟩
theorem rule_ac4ce39fa7fc_10 (e : Evidence) :
    (review check_ac4ce39fa7fc_10 e = .supported ↔
      check_ac4ce39fa7fc_10.actions ≠ [] ∧ e.scope check_ac4ce39fa7fc_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ac4ce39fa7fc_10.actions, e.action s = .yes) ∧
    (review check_ac4ce39fa7fc_10 e = .gap ↔
      check_ac4ce39fa7fc_10.actions ≠ [] ∧ e.scope check_ac4ce39fa7fc_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ac4ce39fa7fc_10.actions, e.action s = .no) :=
  outcomes check_ac4ce39fa7fc_10 e
example : tests check_ac4ce39fa7fc_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十四条（节选）　开发区管委会应当开展管理服务创新，建立创新容错免责机制。
核对同一事项的多项行动记录
-/
def check_e5b16929f94c_24 : Rule :=
  ⟨"开发区管委会应当", ["开展管理服务创新", "建立创新容错免责机制"]⟩
theorem rule_e5b16929f94c_24 (e : Evidence) :
    (review check_e5b16929f94c_24 e = .supported ↔
      check_e5b16929f94c_24.actions ≠ [] ∧ e.scope check_e5b16929f94c_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5b16929f94c_24.actions, e.action s = .yes) ∧
    (review check_e5b16929f94c_24 e = .gap ↔
      check_e5b16929f94c_24.actions ≠ [] ∧ e.scope check_e5b16929f94c_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5b16929f94c_24.actions, e.action s = .no) :=
  outcomes check_e5b16929f94c_24 e
example : tests check_e5b16929f94c_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
