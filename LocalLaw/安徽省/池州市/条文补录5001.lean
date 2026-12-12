import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第二条（节选）　本条例适用于本市行政区域内农村供水及其监督管理等活动。
地域与主事项核对
-/
def check_6ff258f3d1be_2 : Rule := ⟨"本市行政区域内", "农村供水及其监督管理等活动", none⟩
theorem rule_6ff258f3d1be_2 (e : Evidence) :
    matched (review check_6ff258f3d1be_2 e) ↔ (e check_6ff258f3d1be_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6ff258f3d1be_2).excluded = .no ∧
      ((e check_6ff258f3d1be_2).primary "农村供水及其监督管理等活动" = .yes ∨ extensionFact check_6ff258f3d1be_2 (e check_6ff258f3d1be_2) = .yes) :=
  review_iff check_6ff258f3d1be_2 e
example : tests check_6ff258f3d1be_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三条（节选）　本条例适用于本市行政区域内的古建筑及其构件的保护、利用等管理活动。
地域与主事项核对
-/
def check_d8df5b731ae0_3 : Rule := ⟨"本市行政区域内", "的古建筑及其构件的保护、利用等管理活动", none⟩
theorem rule_d8df5b731ae0_3 (e : Evidence) :
    matched (review check_d8df5b731ae0_3 e) ↔ (e check_d8df5b731ae0_3).withinArea "本市行政区域内" = .yes ∧
      (e check_d8df5b731ae0_3).excluded = .no ∧
      ((e check_d8df5b731ae0_3).primary "的古建筑及其构件的保护、利用等管理活动" = .yes ∨ extensionFact check_d8df5b731ae0_3 (e check_d8df5b731ae0_3) = .yes) :=
  review_iff check_d8df5b731ae0_3 e
example : tests check_d8df5b731ae0_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
