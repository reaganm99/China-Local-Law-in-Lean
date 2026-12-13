import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四条（节选）　历史文化名城保护应当遵循科学规划、严格保护、依法管理、合理利用的原则，正确处理历史文化名城保护和经济社会发展的关系，保护整体地理环境以及与之相互依存的山川形胜特征，保持和延续其传统格局和历史风貌，保护历史文化遗产的真实性、完整性，保持居民生活的延续性。
同一义务下的连续要求记录
-/
def check_1729a8f7a203_4 : Rule :=
  ⟨"历史文化名城保护", ["遵循科学规划、严格保护、依法管理、合理利用的原则", "正确处理历史文化名城保护和经济社会发展的关系", "保护整体地理环境以及与之相互依存的山川形胜特征", "保持和延续其传统格局和历史风貌", "保护历史文化遗产的真实性、完整性", "保持居民生活的延续性"]⟩
theorem rule_1729a8f7a203_4 (e : Evidence) :
    complete check_1729a8f7a203_4 e = true ↔ e.sameCase = true ∧ e.context check_1729a8f7a203_4.subject = .yes ∧
      (∃ a ∈ check_1729a8f7a203_4.actions, documented check_1729a8f7a203_4 e a = true) ∧
      ∀ a ∈ check_1729a8f7a203_4.actions, e.applicable a = .no ∨ documented check_1729a8f7a203_4 e a = true :=
  complete_iff check_1729a8f7a203_4 e
set_option maxRecDepth 4096 in
example : tests check_1729a8f7a203_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十六条（节选）　历史文化名城保护利用应当与其历史价值、艺术价值、科学价值、社会价值和文化价值相适应，实现保护利用相协调。
同一义务下的连续要求记录
-/
def check_1729a8f7a203_36 : Rule :=
  ⟨"历史文化名城保护利用", ["与其历史价值、艺术价值、科学价值、社会价值和文化价值相适应", "实现保护利用相协调"]⟩
theorem rule_1729a8f7a203_36 (e : Evidence) :
    complete check_1729a8f7a203_36 e = true ↔ e.sameCase = true ∧ e.context check_1729a8f7a203_36.subject = .yes ∧
      (∃ a ∈ check_1729a8f7a203_36.actions, documented check_1729a8f7a203_36 e a = true) ∧
      ∀ a ∈ check_1729a8f7a203_36.actions, e.applicable a = .no ∨ documented check_1729a8f7a203_36 e a = true :=
  complete_iff check_1729a8f7a203_36 e
set_option maxRecDepth 4096 in
example : tests check_1729a8f7a203_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
