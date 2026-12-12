import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第二条（节选）　本条例适用于本市行政区域内清水河流域协同保护及其监督管理活动。
地域和管理活动扩展核对
-/
def check_d2570a9d85b9_2 : Rule := ⟨"本市行政区域内", "清水河流域协同保护", (some "及其监督管理活动")⟩
theorem rule_d2570a9d85b9_2 (e : Evidence) :
    matched (review check_d2570a9d85b9_2 e) ↔ (e check_d2570a9d85b9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d2570a9d85b9_2).excluded = .no ∧
      ((e check_d2570a9d85b9_2).primary "清水河流域协同保护" = .yes ∨ extensionFact check_d2570a9d85b9_2 (e check_d2570a9d85b9_2) = .yes) :=
  review_iff check_d2570a9d85b9_2 e
example : tests check_d2570a9d85b9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第二条（节选）　本市行政区域内移风易俗促进工作及其相关活动适用本条例。
地域与主事项核对
-/
def check_52b903b3ab1c_2 : Rule := ⟨"本市行政区域内", "移风易俗促进工作及其相关活动", none⟩
theorem rule_52b903b3ab1c_2 (e : Evidence) :
    matched (review check_52b903b3ab1c_2 e) ↔ (e check_52b903b3ab1c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_52b903b3ab1c_2).excluded = .no ∧
      ((e check_52b903b3ab1c_2).primary "移风易俗促进工作及其相关活动" = .yes ∨ extensionFact check_52b903b3ab1c_2 (e check_52b903b3ab1c_2) = .yes) :=
  review_iff check_52b903b3ab1c_2 e
example : tests check_52b903b3ab1c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二条（节选）　本市行政区域内红色文化遗址的认定、保护、利用及其管理，适用本条例。
地域和管理活动扩展核对
-/
def check_131dc940e8c6_2 : Rule := ⟨"本市行政区域内", "红色文化遗址的认定、保护、利用", (some "及其管理")⟩
theorem rule_131dc940e8c6_2 (e : Evidence) :
    matched (review check_131dc940e8c6_2 e) ↔ (e check_131dc940e8c6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_131dc940e8c6_2).excluded = .no ∧
      ((e check_131dc940e8c6_2).primary "红色文化遗址的认定、保护、利用" = .yes ∨ extensionFact check_131dc940e8c6_2 (e check_131dc940e8c6_2) = .yes) :=
  review_iff check_131dc940e8c6_2 e
example : tests check_131dc940e8c6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
