import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十四条（节选）　市人民政府、革命老区所在地的区人民政府应当完善与农村扶贫制度相衔接的革命老区社会保障制度，加强革命老区养老设施建设，提升农村养老服务水平，完善养老照料中心功能，提高容纳能力。
核对同一事项的多项行动记录
-/
def check_c3fad2fc045b_14 : Rule :=
  ⟨"市人民政府、革命老区所在地的区人民政府应当", ["完善与农村扶贫制度相衔接的革命老区社会保障制度", "加强革命老区养老设施建设", "提升农村养老服务水平", "完善养老照料中心功能", "提高容纳能力"]⟩
theorem rule_c3fad2fc045b_14 (e : Evidence) :
    (review check_c3fad2fc045b_14 e = .supported ↔
      check_c3fad2fc045b_14.actions ≠ [] ∧ e.scope check_c3fad2fc045b_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c3fad2fc045b_14.actions, e.action s = .yes) ∧
    (review check_c3fad2fc045b_14 e = .gap ↔
      check_c3fad2fc045b_14.actions ≠ [] ∧ e.scope check_c3fad2fc045b_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c3fad2fc045b_14.actions, e.action s = .no) :=
  outcomes check_c3fad2fc045b_14 e
example : tests check_c3fad2fc045b_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第八条（节选）　人大街道工委应当建立健全会议制度、代表活动制度、代表联系选民制度、代表履职管理制度等，推动人大街道工委工作的制度化和规范化建设。
核对同一事项的多项行动记录
-/
def check_e756dbbe1a81_8 : Rule :=
  ⟨"人大街道工委应当", ["建立健全会议制度、代表活动制度、代表联系选民制度、代表履职管理制度等", "推动人大街道工委工作的制度化和规范化建设"]⟩
theorem rule_e756dbbe1a81_8 (e : Evidence) :
    (review check_e756dbbe1a81_8 e = .supported ↔
      check_e756dbbe1a81_8.actions ≠ [] ∧ e.scope check_e756dbbe1a81_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e756dbbe1a81_8.actions, e.action s = .yes) ∧
    (review check_e756dbbe1a81_8 e = .gap ↔
      check_e756dbbe1a81_8.actions ≠ [] ∧ e.scope check_e756dbbe1a81_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e756dbbe1a81_8.actions, e.action s = .no) :=
  outcomes check_e756dbbe1a81_8 e
example : tests check_e756dbbe1a81_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十条（节选）　制定和实施城乡规划，应当注重生态宜居和可持续发展，突出滨江、滨湖和国家历史文化名城的特色。
核对同一事项的多项行动记录
-/
def check_052e8e0f0cf3_10 : Rule :=
  ⟨"制定和实施城乡规划，应当", ["注重生态宜居和可持续发展", "突出滨江、滨湖和国家历史文化名城的特色"]⟩
theorem rule_052e8e0f0cf3_10 (e : Evidence) :
    (review check_052e8e0f0cf3_10 e = .supported ↔
      check_052e8e0f0cf3_10.actions ≠ [] ∧ e.scope check_052e8e0f0cf3_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_052e8e0f0cf3_10.actions, e.action s = .yes) ∧
    (review check_052e8e0f0cf3_10 e = .gap ↔
      check_052e8e0f0cf3_10.actions ≠ [] ∧ e.scope check_052e8e0f0cf3_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_052e8e0f0cf3_10.actions, e.action s = .no) :=
  outcomes check_052e8e0f0cf3_10 e
example : tests check_052e8e0f0cf3_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十二条（节选）　建设单位和施工单位应当采取保护措施，防止对周边建筑物、构筑物及其他设施造成损害。
核对同一事项的多项行动记录
-/
def check_3af3303b7a9b_22 : Rule :=
  ⟨"建设单位和施工单位应当", ["采取保护措施", "防止对周边建筑物、构筑物及其他设施造成损害"]⟩
theorem rule_3af3303b7a9b_22 (e : Evidence) :
    (review check_3af3303b7a9b_22 e = .supported ↔
      check_3af3303b7a9b_22.actions ≠ [] ∧ e.scope check_3af3303b7a9b_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3af3303b7a9b_22.actions, e.action s = .yes) ∧
    (review check_3af3303b7a9b_22 e = .gap ↔
      check_3af3303b7a9b_22.actions ≠ [] ∧ e.scope check_3af3303b7a9b_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3af3303b7a9b_22.actions, e.action s = .no) :=
  outcomes check_3af3303b7a9b_22 e
example : tests check_3af3303b7a9b_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
