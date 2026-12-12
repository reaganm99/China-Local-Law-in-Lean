import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第二条（节选）　本条例适用于本市行政区域内城乡网格化服务管理以及相关活动。
地域与主事项核对
-/
def check_618d67787c0f_2 : Rule := ⟨"本市行政区域内", "城乡网格化服务管理以及相关活动", none⟩
theorem rule_618d67787c0f_2 (e : Evidence) :
    matched (review check_618d67787c0f_2 e) ↔ (e check_618d67787c0f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_618d67787c0f_2).excluded = .no ∧
      ((e check_618d67787c0f_2).primary "城乡网格化服务管理以及相关活动" = .yes ∨ extensionFact check_618d67787c0f_2 (e check_618d67787c0f_2) = .yes) :=
  review_iff check_618d67787c0f_2 e
example : tests check_618d67787c0f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第二条（节选）　本市行政区域内的城市管理综合行政执法活动，适用本条例。
地域与主事项核对
-/
def check_41f9608dc501_2 : Rule := ⟨"本市行政区域内", "的城市管理综合行政执法活动", none⟩
theorem rule_41f9608dc501_2 (e : Evidence) :
    matched (review check_41f9608dc501_2 e) ↔ (e check_41f9608dc501_2).withinArea "本市行政区域内" = .yes ∧
      (e check_41f9608dc501_2).excluded = .no ∧
      ((e check_41f9608dc501_2).primary "的城市管理综合行政执法活动" = .yes ∨ extensionFact check_41f9608dc501_2 (e check_41f9608dc501_2) = .yes) :=
  review_iff check_41f9608dc501_2 e
example : tests check_41f9608dc501_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第二条（节选）　本市行政区域内文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_d9f392250866_2 : Rule := ⟨"本市行政区域内", "文明行为促进工作", none⟩
theorem rule_d9f392250866_2 (e : Evidence) :
    matched (review check_d9f392250866_2 e) ↔ (e check_d9f392250866_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d9f392250866_2).excluded = .no ∧
      ((e check_d9f392250866_2).primary "文明行为促进工作" = .yes ∨ extensionFact check_d9f392250866_2 (e check_d9f392250866_2) = .yes) :=
  review_iff check_d9f392250866_2 e
example : tests check_d9f392250866_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二条（节选）　本市行政区域内红色资源的调查认定、保护管理、传承利用，适用本条例。
地域与主事项核对
-/
def check_aa0101900a5b_2 : Rule := ⟨"本市行政区域内", "红色资源的调查认定、保护管理、传承利用", none⟩
theorem rule_aa0101900a5b_2 (e : Evidence) :
    matched (review check_aa0101900a5b_2 e) ↔ (e check_aa0101900a5b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_aa0101900a5b_2).excluded = .no ∧
      ((e check_aa0101900a5b_2).primary "红色资源的调查认定、保护管理、传承利用" = .yes ∨ extensionFact check_aa0101900a5b_2 (e check_aa0101900a5b_2) = .yes) :=
  review_iff check_aa0101900a5b_2 e
example : tests check_aa0101900a5b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
