import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第三条（节选）　传统地方戏剧保护传承应当坚持政府主导、社会参与，保护为主、传承发展的原则。
核对同一事项的多项行动记录
-/
def check_16727c12d46f_3 : Rule :=
  ⟨"传统地方戏剧保护传承应当", ["坚持政府主导、社会参与", "保护为主、传承发展的原则"]⟩
theorem rule_16727c12d46f_3 (e : Evidence) :
    (review check_16727c12d46f_3 e = .supported ↔
      check_16727c12d46f_3.actions ≠ [] ∧ e.scope check_16727c12d46f_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_16727c12d46f_3.actions, e.action s = .yes) ∧
    (review check_16727c12d46f_3 e = .gap ↔
      check_16727c12d46f_3.actions ≠ [] ∧ e.scope check_16727c12d46f_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_16727c12d46f_3.actions, e.action s = .no) :=
  outcomes check_16727c12d46f_3 e
example : tests check_16727c12d46f_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十三条（节选）　历史文化名城、名镇、名村和传统村落应当注重整体保护，传承传统营造技艺，保护其传统格局、历史风貌、空间尺度、人文环境及其所依托的地形地貌、河湖水系等自然景观环境。
核对同一事项的多项行动记录
-/
def check_35a9ae37604f_23 : Rule :=
  ⟨"历史文化名城、名镇、名村和传统村落应当", ["注重整体保护", "传承传统营造技艺", "保护其传统格局、历史风貌、空间尺度、人文环境及其所依托的地形地貌、河湖水系等自然景观环境"]⟩
theorem rule_35a9ae37604f_23 (e : Evidence) :
    (review check_35a9ae37604f_23 e = .supported ↔
      check_35a9ae37604f_23.actions ≠ [] ∧ e.scope check_35a9ae37604f_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_35a9ae37604f_23.actions, e.action s = .yes) ∧
    (review check_35a9ae37604f_23 e = .gap ↔
      check_35a9ae37604f_23.actions ≠ [] ∧ e.scope check_35a9ae37604f_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_35a9ae37604f_23.actions, e.action s = .no) :=
  outcomes check_35a9ae37604f_23 e
example : tests check_35a9ae37604f_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第八条（节选）　市、县级人民政府及有关部门、新闻媒体应当加强社会宣传，鼓励和引导社会公众优先选择城市公共汽车、公共自行车、互联网租赁自行车等绿色低碳的公共出行方式。
核对同一事项的多项行动记录
-/
def check_ff77a28c0f33_8 : Rule :=
  ⟨"市、县级人民政府及有关部门、新闻媒体应当", ["加强社会宣传", "鼓励和引导社会公众优先选择城市公共汽车、公共自行车、互联网租赁自行车等绿色低碳的公共出行方式"]⟩
theorem rule_ff77a28c0f33_8 (e : Evidence) :
    (review check_ff77a28c0f33_8 e = .supported ↔
      check_ff77a28c0f33_8.actions ≠ [] ∧ e.scope check_ff77a28c0f33_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ff77a28c0f33_8.actions, e.action s = .yes) ∧
    (review check_ff77a28c0f33_8 e = .gap ↔
      check_ff77a28c0f33_8.actions ≠ [] ∧ e.scope check_ff77a28c0f33_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ff77a28c0f33_8.actions, e.action s = .no) :=
  outcomes check_ff77a28c0f33_8 e
example : tests check_ff77a28c0f33_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三条（节选）　城市更新应当坚持人民至上、系统观念、规划引领，坚持统筹发展和安全、保护历史文化、保护生态环境，坚持实事求是、因地制宜，遵循民生优先、提质增效、政府引导、市场运作、文化传承、绿色发展、多元参与、共建共享的原则。
核对同一事项的多项行动记录
-/
def check_6e7ba13f4f1d_3 : Rule :=
  ⟨"城市更新应当", ["坚持人民至上、系统观念、规划引领", "坚持统筹发展和安全、保护历史文化、保护生态环境", "坚持实事求是、因地制宜", "遵循民生优先、提质增效、政府引导、市场运作、文化传承、绿色发展、多元参与、共建共享的原则"]⟩
theorem rule_6e7ba13f4f1d_3 (e : Evidence) :
    (review check_6e7ba13f4f1d_3 e = .supported ↔
      check_6e7ba13f4f1d_3.actions ≠ [] ∧ e.scope check_6e7ba13f4f1d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e7ba13f4f1d_3.actions, e.action s = .yes) ∧
    (review check_6e7ba13f4f1d_3 e = .gap ↔
      check_6e7ba13f4f1d_3.actions ≠ [] ∧ e.scope check_6e7ba13f4f1d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e7ba13f4f1d_3.actions, e.action s = .no) :=
  outcomes check_6e7ba13f4f1d_3 e
example : tests check_6e7ba13f4f1d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
