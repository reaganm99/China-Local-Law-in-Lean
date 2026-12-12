import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二条（节选）　本市行政区域内革命遗址遗迹的认定、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_c429629f25af_2 : Rule := ⟨"本市行政区域内", "革命遗址遗迹的认定、保护、管理和利用", none⟩
theorem rule_c429629f25af_2 (e : Evidence) :
    matched (review check_c429629f25af_2 e) ↔ (e check_c429629f25af_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c429629f25af_2).excluded = .no ∧
      ((e check_c429629f25af_2).primary "革命遗址遗迹的认定、保护、管理和利用" = .yes ∨ extensionFact check_c429629f25af_2 (e check_c429629f25af_2) = .yes) :=
  review_iff check_c429629f25af_2 e
example : tests check_c429629f25af_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第二条（节选）　本市行政区域内社会心理服务工作及其相关活动适用本条例。
地域与主事项核对
-/
def check_c22166a9042d_2 : Rule := ⟨"本市行政区域内", "社会心理服务工作及其相关活动", none⟩
theorem rule_c22166a9042d_2 (e : Evidence) :
    matched (review check_c22166a9042d_2 e) ↔ (e check_c22166a9042d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c22166a9042d_2).excluded = .no ∧
      ((e check_c22166a9042d_2).primary "社会心理服务工作及其相关活动" = .yes ∨ extensionFact check_c22166a9042d_2 (e check_c22166a9042d_2) = .yes) :=
  review_iff check_c22166a9042d_2 e
example : tests check_c22166a9042d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第二条（节选）　本市行政区域内社会治理网格化服务管理及其相关活动适用本条例。
地域与主事项核对
-/
def check_bdce0a67b747_2 : Rule := ⟨"本市行政区域内", "社会治理网格化服务管理及其相关活动", none⟩
theorem rule_bdce0a67b747_2 (e : Evidence) :
    matched (review check_bdce0a67b747_2 e) ↔ (e check_bdce0a67b747_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bdce0a67b747_2).excluded = .no ∧
      ((e check_bdce0a67b747_2).primary "社会治理网格化服务管理及其相关活动" = .yes ∨ extensionFact check_bdce0a67b747_2 (e check_bdce0a67b747_2) = .yes) :=
  review_iff check_bdce0a67b747_2 e
example : tests check_bdce0a67b747_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
