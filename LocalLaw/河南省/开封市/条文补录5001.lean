import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二条（节选）　本市行政区域内中小学校、幼儿园的规划建设适用本条例。
地域与主事项核对
-/
def check_07ae270b0e0c_2 : Rule := ⟨"本市行政区域内", "中小学校、幼儿园的规划建设", none⟩
theorem rule_07ae270b0e0c_2 (e : Evidence) :
    matched (review check_07ae270b0e0c_2 e) ↔ (e check_07ae270b0e0c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_07ae270b0e0c_2).excluded = .no ∧
      ((e check_07ae270b0e0c_2).primary "中小学校、幼儿园的规划建设" = .yes ∨ extensionFact check_07ae270b0e0c_2 (e check_07ae270b0e0c_2) = .yes) :=
  review_iff check_07ae270b0e0c_2 e
example : tests check_07ae270b0e0c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二条（节选）　本市行政区域内的优化营商环境工作适用本条例。
地域与主事项核对
-/
def check_d65569935e14_2 : Rule := ⟨"本市行政区域内", "的优化营商环境工作", none⟩
theorem rule_d65569935e14_2 (e : Evidence) :
    matched (review check_d65569935e14_2 e) ↔ (e check_d65569935e14_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d65569935e14_2).excluded = .no ∧
      ((e check_d65569935e14_2).primary "的优化营商环境工作" = .yes ∨ extensionFact check_d65569935e14_2 (e check_d65569935e14_2) = .yes) :=
  review_iff check_d65569935e14_2 e
example : tests check_d65569935e14_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二条（节选）　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_c89daa6b24a1_2 : Rule := ⟨"本市行政区域内", "扬尘污染防治", (some "及其监督管理活动")⟩
theorem rule_c89daa6b24a1_2 (e : Evidence) :
    matched (review check_c89daa6b24a1_2 e) ↔ (e check_c89daa6b24a1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c89daa6b24a1_2).excluded = .no ∧
      ((e check_c89daa6b24a1_2).primary "扬尘污染防治" = .yes ∨ extensionFact check_c89daa6b24a1_2 (e check_c89daa6b24a1_2) = .yes) :=
  review_iff check_c89daa6b24a1_2 e
example : tests check_c89daa6b24a1_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二条（节选）　本市行政区域内文明行为促进及其相关工作，适用本条例。
地域与主事项核对
-/
def check_5f2e532f03ce_2 : Rule := ⟨"本市行政区域内", "文明行为促进及其相关工作", none⟩
theorem rule_5f2e532f03ce_2 (e : Evidence) :
    matched (review check_5f2e532f03ce_2 e) ↔ (e check_5f2e532f03ce_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5f2e532f03ce_2).excluded = .no ∧
      ((e check_5f2e532f03ce_2).primary "文明行为促进及其相关工作" = .yes ∨ extensionFact check_5f2e532f03ce_2 (e check_5f2e532f03ce_2) = .yes) :=
  review_iff check_5f2e532f03ce_2 e
example : tests check_5f2e532f03ce_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二条（节选）　本市行政区域内贾鲁河流域规划与管控、水生态保护、水灾害防治、文化保护传承（区）域协同及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_f66a9407ccef_2 : Rule := ⟨"本市行政区域内", "贾鲁河流域规划与管控、水生态保护、水灾害防治、文化保护传承（区）域协同及其监督管理等活动", none⟩
theorem rule_f66a9407ccef_2 (e : Evidence) :
    matched (review check_f66a9407ccef_2 e) ↔ (e check_f66a9407ccef_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f66a9407ccef_2).excluded = .no ∧
      ((e check_f66a9407ccef_2).primary "贾鲁河流域规划与管控、水生态保护、水灾害防治、文化保护传承（区）域协同及其监督管理等活动" = .yes ∨ extensionFact check_f66a9407ccef_2 (e check_f66a9407ccef_2) = .yes) :=
  review_iff check_f66a9407ccef_2 e
example : tests check_f66a9407ccef_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
