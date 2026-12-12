import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二条（节选）　本市行政区域内滏阳河和沿岸公（游）园的规划、治理、开发、建设、管理和保护适用本条例。
地域与主事项核对
-/
def check_f146e5a771be_2 : Rule := ⟨"本市行政区域内", "滏阳河和沿岸公（游）园的规划、治理、开发、建设、管理和保护", none⟩
theorem rule_f146e5a771be_2 (e : Evidence) :
    matched (review check_f146e5a771be_2 e) ↔ (e check_f146e5a771be_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f146e5a771be_2).excluded = .no ∧
      ((e check_f146e5a771be_2).primary "滏阳河和沿岸公（游）园的规划、治理、开发、建设、管理和保护" = .yes ∨ extensionFact check_f146e5a771be_2 (e check_f146e5a771be_2) = .yes) :=
  review_iff check_f146e5a771be_2 e
example : tests check_f146e5a771be_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三条（节选）　本条例适用于本市行政区域内对见义勇为人员的确认、奖励和保障。
地域与主事项核对
-/
def check_4c1e339b97ca_3 : Rule := ⟨"本市行政区域内", "对见义勇为人员的确认、奖励和保障", none⟩
theorem rule_4c1e339b97ca_3 (e : Evidence) :
    matched (review check_4c1e339b97ca_3 e) ↔ (e check_4c1e339b97ca_3).withinArea "本市行政区域内" = .yes ∧
      (e check_4c1e339b97ca_3).excluded = .no ∧
      ((e check_4c1e339b97ca_3).primary "对见义勇为人员的确认、奖励和保障" = .yes ∨ extensionFact check_4c1e339b97ca_3 (e check_4c1e339b97ca_3) = .yes) :=
  review_iff check_4c1e339b97ca_3 e
example : tests check_4c1e339b97ca_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
