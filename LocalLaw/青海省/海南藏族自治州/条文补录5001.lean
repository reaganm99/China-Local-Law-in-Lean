import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二条（节选）　本条例适用于自治州行政区域内不可降解塑料制品的污染防治和监督管理等活动。
地域与主事项核对
-/
def check_91f41f89ee51_2 : Rule := ⟨"自治州行政区域内", "不可降解塑料制品的污染防治和监督管理等活动", none⟩
theorem rule_91f41f89ee51_2 (e : Evidence) :
    matched (review check_91f41f89ee51_2 e) ↔ (e check_91f41f89ee51_2).withinArea "自治州行政区域内" = .yes ∧
      (e check_91f41f89ee51_2).excluded = .no ∧
      ((e check_91f41f89ee51_2).primary "不可降解塑料制品的污染防治和监督管理等活动" = .yes ∨ extensionFact check_91f41f89ee51_2 (e check_91f41f89ee51_2) = .yes) :=
  review_iff check_91f41f89ee51_2 e
example : tests check_91f41f89ee51_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二条（节选）　自治州行政区域内从事城镇集中供热规划、建设、经营、管理、服务和用热等相关活动，适用本条例。
地域与主事项核对
-/
def check_9c863a61df97_2 : Rule := ⟨"自治州行政区域内", "从事城镇集中供热规划、建设、经营、管理、服务和用热等相关活动", none⟩
theorem rule_9c863a61df97_2 (e : Evidence) :
    matched (review check_9c863a61df97_2 e) ↔ (e check_9c863a61df97_2).withinArea "自治州行政区域内" = .yes ∧
      (e check_9c863a61df97_2).excluded = .no ∧
      ((e check_9c863a61df97_2).primary "从事城镇集中供热规划、建设、经营、管理、服务和用热等相关活动" = .yes ∨ extensionFact check_9c863a61df97_2 (e check_9c863a61df97_2) = .yes) :=
  review_iff check_9c863a61df97_2 e
example : tests check_9c863a61df97_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二条（节选）　自治州行政区域内水库库区（以下简称库区）的管理、保护和开发利用，适用本条例。
地域与主事项核对
-/
def check_cc3f7da3c0f6_2 : Rule := ⟨"自治州行政区域内", "水库库区（以下简称库区）的管理、保护和开发利用", none⟩
theorem rule_cc3f7da3c0f6_2 (e : Evidence) :
    matched (review check_cc3f7da3c0f6_2 e) ↔ (e check_cc3f7da3c0f6_2).withinArea "自治州行政区域内" = .yes ∧
      (e check_cc3f7da3c0f6_2).excluded = .no ∧
      ((e check_cc3f7da3c0f6_2).primary "水库库区（以下简称库区）的管理、保护和开发利用" = .yes ∨ extensionFact check_cc3f7da3c0f6_2 (e check_cc3f7da3c0f6_2) = .yes) :=
  review_iff check_cc3f7da3c0f6_2 e
example : tests check_cc3f7da3c0f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
