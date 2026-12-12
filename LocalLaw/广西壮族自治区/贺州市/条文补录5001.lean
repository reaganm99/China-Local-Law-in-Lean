import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二条（节选）　本市行政区域内历史文化街区和历史建筑的认定、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_cea88217bc4f_2 : Rule := ⟨"本市行政区域内", "历史文化街区和历史建筑的认定、保护、管理和利用", none⟩
theorem rule_cea88217bc4f_2 (e : Evidence) :
    matched (review check_cea88217bc4f_2 e) ↔ (e check_cea88217bc4f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cea88217bc4f_2).excluded = .no ∧
      ((e check_cea88217bc4f_2).primary "历史文化街区和历史建筑的认定、保护、管理和利用" = .yes ∨ extensionFact check_cea88217bc4f_2 (e check_cea88217bc4f_2) = .yes) :=
  review_iff check_cea88217bc4f_2 e
example : tests check_cea88217bc4f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第二条（节选）　本市行政区域内违法建设的防控和查处及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_feb7e2f8412a_2 : Rule := ⟨"本市行政区域内", "违法建设的防控和查处", (some "及相关管理活动")⟩
theorem rule_feb7e2f8412a_2 (e : Evidence) :
    matched (review check_feb7e2f8412a_2 e) ↔ (e check_feb7e2f8412a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_feb7e2f8412a_2).excluded = .no ∧
      ((e check_feb7e2f8412a_2).primary "违法建设的防控和查处" = .yes ∨ extensionFact check_feb7e2f8412a_2 (e check_feb7e2f8412a_2) = .yes) :=
  review_iff check_feb7e2f8412a_2 e
example : tests check_feb7e2f8412a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
