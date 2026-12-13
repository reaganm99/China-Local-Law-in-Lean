import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第二条（节选）　在本市行政区域内对与劳动者形成劳动关系的企业、个体经济组织、民办非企业单位、国家机关、事业单位、社会团体、劳务派遣单位（以下称用人单位）实施劳动保障监察，适用本条例。
地域与主事项核对
-/
def check_0827004afcca_2 : Rule := ⟨"本市行政区域内", "对与劳动者形成劳动关系的企业、个体经济组织、民办非企业单位、国家机关、事业单位、社会团体、劳务派遣单位（以下称用人单位）实施劳动保障监察", none⟩
theorem rule_0827004afcca_2 (e : Evidence) :
    matched (review check_0827004afcca_2 e) ↔ (e check_0827004afcca_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0827004afcca_2).excluded = .no ∧
      ((e check_0827004afcca_2).primary "对与劳动者形成劳动关系的企业、个体经济组织、民办非企业单位、国家机关、事业单位、社会团体、劳务派遣单位（以下称用人单位）实施劳动保障监察" = .yes ∨ extensionFact check_0827004afcca_2 (e check_0827004afcca_2) = .yes) :=
  review_iff check_0827004afcca_2 e
example : tests check_0827004afcca_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
