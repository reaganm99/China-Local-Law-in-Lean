import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第二条（节选）　本条例适用于本市行政区域内古树名木以及古树后备资源的保护管理。
地域与主事项核对
-/
def check_2933b2590f2b_2 : Rule := ⟨"本市行政区域内", "古树名木以及古树后备资源的保护管理", none⟩
theorem rule_2933b2590f2b_2 (e : Evidence) :
    matched (review check_2933b2590f2b_2 e) ↔ (e check_2933b2590f2b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2933b2590f2b_2).excluded = .no ∧
      ((e check_2933b2590f2b_2).primary "古树名木以及古树后备资源的保护管理" = .yes ∨ extensionFact check_2933b2590f2b_2 (e check_2933b2590f2b_2) = .yes) :=
  review_iff check_2933b2590f2b_2 e
example : tests check_2933b2590f2b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二条（节选）　本市行政区域内大运河文化遗产的保护传承利用，适用本条例。
地域与主事项核对
-/
def check_3f97e241c666_2 : Rule := ⟨"本市行政区域内", "大运河文化遗产的保护传承利用", none⟩
theorem rule_3f97e241c666_2 (e : Evidence) :
    matched (review check_3f97e241c666_2 e) ↔ (e check_3f97e241c666_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3f97e241c666_2).excluded = .no ∧
      ((e check_3f97e241c666_2).primary "大运河文化遗产的保护传承利用" = .yes ∨ extensionFact check_3f97e241c666_2 (e check_3f97e241c666_2) = .yes) :=
  review_iff check_3f97e241c666_2 e
example : tests check_3f97e241c666_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第二条（节选）　本市行政区域内失能老年人的照护服务和相关扶持保障、监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_ce119d5a9910_2 : Rule := ⟨"本市行政区域内", "失能老年人的照护服务和相关扶持保障、监督管理等活动", none⟩
theorem rule_ce119d5a9910_2 (e : Evidence) :
    matched (review check_ce119d5a9910_2 e) ↔ (e check_ce119d5a9910_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ce119d5a9910_2).excluded = .no ∧
      ((e check_ce119d5a9910_2).primary "失能老年人的照护服务和相关扶持保障、监督管理等活动" = .yes ∨ extensionFact check_ce119d5a9910_2 (e check_ce119d5a9910_2) = .yes) :=
  review_iff check_ce119d5a9910_2 e
example : tests check_ce119d5a9910_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_fe26c23acc48_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_fe26c23acc48_2 (e : Evidence) :
    matched (review check_fe26c23acc48_2 e) ↔ (e check_fe26c23acc48_2).withinArea "本市行政区域内" = .yes ∧
      (e check_fe26c23acc48_2).excluded = .no ∧
      ((e check_fe26c23acc48_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_fe26c23acc48_2 (e check_fe26c23acc48_2) = .yes) :=
  review_iff check_fe26c23acc48_2 e
example : tests check_fe26c23acc48_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
