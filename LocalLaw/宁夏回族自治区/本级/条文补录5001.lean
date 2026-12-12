import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第二条（节选）　在自治区行政区域内开展黄河流域生态保护和高质量发展先行区（以下简称先行区）建设以及相关活动，适用本条例。
地域与主事项核对
-/
def check_14ccc0c73646_2 : Rule := ⟨"自治区行政区域内", "开展黄河流域生态保护和高质量发展先行区（以下简称先行区）建设以及相关活动", none⟩
theorem rule_14ccc0c73646_2 (e : Evidence) :
    matched (review check_14ccc0c73646_2 e) ↔ (e check_14ccc0c73646_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_14ccc0c73646_2).excluded = .no ∧
      ((e check_14ccc0c73646_2).primary "开展黄河流域生态保护和高质量发展先行区（以下简称先行区）建设以及相关活动" = .yes ∨ extensionFact check_14ccc0c73646_2 (e check_14ccc0c73646_2) = .yes) :=
  review_iff check_14ccc0c73646_2 e
example : tests check_14ccc0c73646_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二条（节选）　在自治区行政区域内开展社会救助以及相关监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_719fa6e5c2d3_2 : Rule := ⟨"自治区行政区域内", "开展社会救助以及相关监督管理等活动", none⟩
theorem rule_719fa6e5c2d3_2 (e : Evidence) :
    matched (review check_719fa6e5c2d3_2 e) ↔ (e check_719fa6e5c2d3_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_719fa6e5c2d3_2).excluded = .no ∧
      ((e check_719fa6e5c2d3_2).primary "开展社会救助以及相关监督管理等活动" = .yes ∨ extensionFact check_719fa6e5c2d3_2 (e check_719fa6e5c2d3_2) = .yes) :=
  review_iff check_719fa6e5c2d3_2 e
example : tests check_719fa6e5c2d3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
