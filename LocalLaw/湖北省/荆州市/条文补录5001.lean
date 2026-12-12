import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二条（节选）　本条例适用于本市行政区域内沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动。
地域与主事项核对
-/
def check_eec162da5149_2 : Rule := ⟨"本市行政区域内", "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动", none⟩
theorem rule_eec162da5149_2 (e : Evidence) :
    matched (review check_eec162da5149_2 e) ↔ (e check_eec162da5149_2).withinArea "本市行政区域内" = .yes ∧
      (e check_eec162da5149_2).excluded = .no ∧
      ((e check_eec162da5149_2).primary "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动" = .yes ∨ extensionFact check_eec162da5149_2 (e check_eec162da5149_2) = .yes) :=
  review_iff check_eec162da5149_2 e
example : tests check_eec162da5149_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第二条（节选）　本市行政区域内湘鄂西苏区革命遗存的认定、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_cf7f1cc76ff7_2 : Rule := ⟨"本市行政区域内", "湘鄂西苏区革命遗存的认定、保护、管理和利用", none⟩
theorem rule_cf7f1cc76ff7_2 (e : Evidence) :
    matched (review check_cf7f1cc76ff7_2 e) ↔ (e check_cf7f1cc76ff7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cf7f1cc76ff7_2).excluded = .no ∧
      ((e check_cf7f1cc76ff7_2).primary "湘鄂西苏区革命遗存的认定、保护、管理和利用" = .yes ∨ extensionFact check_cf7f1cc76ff7_2 (e check_cf7f1cc76ff7_2) = .yes) :=
  review_iff check_cf7f1cc76ff7_2 e
example : tests check_cf7f1cc76ff7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二条（节选）　本市行政区域内长湖流域的保护和发展适用本条例。
地域与主事项核对
-/
def check_da85bf6c716e_2 : Rule := ⟨"本市行政区域内", "长湖流域的保护和发展", none⟩
theorem rule_da85bf6c716e_2 (e : Evidence) :
    matched (review check_da85bf6c716e_2 e) ↔ (e check_da85bf6c716e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_da85bf6c716e_2).excluded = .no ∧
      ((e check_da85bf6c716e_2).primary "长湖流域的保护和发展" = .yes ∨ extensionFact check_da85bf6c716e_2 (e check_da85bf6c716e_2) = .yes) :=
  review_iff check_da85bf6c716e_2 e
example : tests check_da85bf6c716e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
