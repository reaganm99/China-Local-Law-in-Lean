import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十六条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
核对同一事项的多项行动记录
-/
def check_d3f3ca786257_46 : Rule :=
  ⟨"提出地方性法规案，应当", ["同时提出地方性法规草案文本及其说明", "并提供必要的参阅资料"]⟩
theorem rule_d3f3ca786257_46 (e : Evidence) :
    (review check_d3f3ca786257_46 e = .supported ↔
      check_d3f3ca786257_46.actions ≠ [] ∧ e.scope check_d3f3ca786257_46.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d3f3ca786257_46.actions, e.action s = .yes) ∧
    (review check_d3f3ca786257_46 e = .gap ↔
      check_d3f3ca786257_46.actions ≠ [] ∧ e.scope check_d3f3ca786257_46.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d3f3ca786257_46.actions, e.action s = .no) :=
  outcomes check_d3f3ca786257_46 e
example : tests check_d3f3ca786257_46 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第七条（节选）　灰汤地热资源保护利用规划应当注重资源的保护和持续利用，注重地质环境、区域水环境和地表风貌的保护。
核对同一事项的多项行动记录
-/
def check_6e79316bbad8_7 : Rule :=
  ⟨"灰汤地热资源保护利用规划应当", ["注重资源的保护和持续利用", "注重地质环境、区域水环境和地表风貌的保护"]⟩
theorem rule_6e79316bbad8_7 (e : Evidence) :
    (review check_6e79316bbad8_7 e = .supported ↔
      check_6e79316bbad8_7.actions ≠ [] ∧ e.scope check_6e79316bbad8_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e79316bbad8_7.actions, e.action s = .yes) ∧
    (review check_6e79316bbad8_7 e = .gap ↔
      check_6e79316bbad8_7.actions ≠ [] ∧ e.scope check_6e79316bbad8_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e79316bbad8_7.actions, e.action s = .no) :=
  outcomes check_6e79316bbad8_7 e
example : tests check_6e79316bbad8_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第八条（节选）　编制、修订灰汤地热资源保护利用规划，应当广泛听取社会各界意见，组织专家进行论证。
核对同一事项的多项行动记录
-/
def check_6e79316bbad8_8 : Rule :=
  ⟨"编制、修订灰汤地热资源保护利用规划，应当", ["广泛听取社会各界意见", "组织专家进行论证"]⟩
theorem rule_6e79316bbad8_8 (e : Evidence) :
    (review check_6e79316bbad8_8 e = .supported ↔
      check_6e79316bbad8_8.actions ≠ [] ∧ e.scope check_6e79316bbad8_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e79316bbad8_8.actions, e.action s = .yes) ∧
    (review check_6e79316bbad8_8 e = .gap ↔
      check_6e79316bbad8_8.actions ≠ [] ∧ e.scope check_6e79316bbad8_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e79316bbad8_8.actions, e.action s = .no) :=
  outcomes check_6e79316bbad8_8 e
example : tests check_6e79316bbad8_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第十二条（节选）　编制、修订遗址保护总体规划及遗址专项保护方案，应当广泛听取社会各界的意见，组织专家论证。
核对同一事项的多项行动记录
-/
def check_fe561022b93d_12 : Rule :=
  ⟨"编制、修订遗址保护总体规划及遗址专项保护方案，应当", ["广泛听取社会各界的意见", "组织专家论证"]⟩
theorem rule_fe561022b93d_12 (e : Evidence) :
    (review check_fe561022b93d_12 e = .supported ↔
      check_fe561022b93d_12.actions ≠ [] ∧ e.scope check_fe561022b93d_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fe561022b93d_12.actions, e.action s = .yes) ∧
    (review check_fe561022b93d_12 e = .gap ↔
      check_fe561022b93d_12.actions ≠ [] ∧ e.scope check_fe561022b93d_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fe561022b93d_12.actions, e.action s = .no) :=
  outcomes check_fe561022b93d_12 e
example : tests check_fe561022b93d_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第十条（节选）　编制、修订遗址保护总体规划及遗址专项保护方案，应当广泛听取社会各界的意见，组织专家进行论证。
核对同一事项的多项行动记录
-/
def check_ccf8c61819f7_10 : Rule :=
  ⟨"编制、修订遗址保护总体规划及遗址专项保护方案，应当", ["广泛听取社会各界的意见", "组织专家进行论证"]⟩
theorem rule_ccf8c61819f7_10 (e : Evidence) :
    (review check_ccf8c61819f7_10 e = .supported ↔
      check_ccf8c61819f7_10.actions ≠ [] ∧ e.scope check_ccf8c61819f7_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ccf8c61819f7_10.actions, e.action s = .yes) ∧
    (review check_ccf8c61819f7_10 e = .gap ↔
      check_ccf8c61819f7_10.actions ≠ [] ∧ e.scope check_ccf8c61819f7_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ccf8c61819f7_10.actions, e.action s = .no) :=
  outcomes check_ccf8c61819f7_10 e
example : tests check_ccf8c61819f7_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
