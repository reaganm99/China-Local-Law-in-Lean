import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二条（节选）　本条例适用于本市行政区域内既有住宅加装电梯及其相关活动。
地域与主事项核对
-/
def check_4f107cc1857d_2 : Rule := ⟨"本市行政区域内", "既有住宅加装电梯及其相关活动", none⟩
theorem rule_4f107cc1857d_2 (e : Evidence) :
    matched (review check_4f107cc1857d_2 e) ↔ (e check_4f107cc1857d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4f107cc1857d_2).excluded = .no ∧
      ((e check_4f107cc1857d_2).primary "既有住宅加装电梯及其相关活动" = .yes ∨ extensionFact check_4f107cc1857d_2 (e check_4f107cc1857d_2) = .yes) :=
  review_iff check_4f107cc1857d_2 e
example : tests check_4f107cc1857d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第二条（节选）　本条例适用于本市行政区域内沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动。
地域与主事项核对
-/
def check_ba0116bd5c90_2 : Rule := ⟨"本市行政区域内", "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动", none⟩
theorem rule_ba0116bd5c90_2 (e : Evidence) :
    matched (review check_ba0116bd5c90_2 e) ↔ (e check_ba0116bd5c90_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ba0116bd5c90_2).excluded = .no ∧
      ((e check_ba0116bd5c90_2).primary "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动" = .yes ∨ extensionFact check_ba0116bd5c90_2 (e check_ba0116bd5c90_2) = .yes) :=
  review_iff check_ba0116bd5c90_2 e
example : tests check_ba0116bd5c90_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第二条（节选）　本市行政区域内的长湖流域保护和发展适用本条例。
地域与主事项核对
-/
def check_855748727ad2_2 : Rule := ⟨"本市行政区域内", "的长湖流域保护和发展", none⟩
theorem rule_855748727ad2_2 (e : Evidence) :
    matched (review check_855748727ad2_2 e) ↔ (e check_855748727ad2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_855748727ad2_2).excluded = .no ∧
      ((e check_855748727ad2_2).primary "的长湖流域保护和发展" = .yes ∨ extensionFact check_855748727ad2_2 (e check_855748727ad2_2) = .yes) :=
  review_iff check_855748727ad2_2 e
example : tests check_855748727ad2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
