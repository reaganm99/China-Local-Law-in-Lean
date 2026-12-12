import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二条（节选）　本市行政区域内的城乡清洁适用本条例。
地域与主事项核对
-/
def check_8ddda9670c42_2 : Rule := ⟨"本市行政区域内", "的城乡清洁", none⟩
theorem rule_8ddda9670c42_2 (e : Evidence) :
    matched (review check_8ddda9670c42_2 e) ↔ (e check_8ddda9670c42_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8ddda9670c42_2).excluded = .no ∧
      ((e check_8ddda9670c42_2).primary "的城乡清洁" = .yes ∨ extensionFact check_8ddda9670c42_2 (e check_8ddda9670c42_2) = .yes) :=
  review_iff check_8ddda9670c42_2 e
example : tests check_8ddda9670c42_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_3a5fdf284e94_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_3a5fdf284e94_2 (e : Evidence) :
    matched (review check_3a5fdf284e94_2 e) ↔ (e check_3a5fdf284e94_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3a5fdf284e94_2).excluded = .no ∧
      ((e check_3a5fdf284e94_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_3a5fdf284e94_2 (e check_3a5fdf284e94_2) = .yes) :=
  review_iff check_3a5fdf284e94_2 e
example : tests check_3a5fdf284e94_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第二条（节选）　本市行政区域内的爱国卫生工作及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_4811a425e0f0_2 : Rule := ⟨"本市行政区域内", "的爱国卫生工作", (some "及其监督管理")⟩
theorem rule_4811a425e0f0_2 (e : Evidence) :
    matched (review check_4811a425e0f0_2 e) ↔ (e check_4811a425e0f0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4811a425e0f0_2).excluded = .no ∧
      ((e check_4811a425e0f0_2).primary "的爱国卫生工作" = .yes ∨ extensionFact check_4811a425e0f0_2 (e check_4811a425e0f0_2) = .yes) :=
  review_iff check_4811a425e0f0_2 e
example : tests check_4811a425e0f0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
