import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二条（节选）　本市行政区域内乡村人居环境改善活动，适用本条例。
地域与主事项核对
-/
def check_cea68238e033_2 : Rule := ⟨"本市行政区域内", "乡村人居环境改善活动", none⟩
theorem rule_cea68238e033_2 (e : Evidence) :
    matched (review check_cea68238e033_2 e) ↔ (e check_cea68238e033_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cea68238e033_2).excluded = .no ∧
      ((e check_cea68238e033_2).primary "乡村人居环境改善活动" = .yes ∨ extensionFact check_cea68238e033_2 (e check_cea68238e033_2) = .yes) :=
  review_iff check_cea68238e033_2 e
example : tests check_cea68238e033_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第二条（节选）　本条例适用于本市行政区域内地理标志培育、运用、保护、管理、服务等活动。
地域与主事项核对
-/
def check_c37894ddbe51_2 : Rule := ⟨"本市行政区域内", "地理标志培育、运用、保护、管理、服务等活动", none⟩
theorem rule_c37894ddbe51_2 (e : Evidence) :
    matched (review check_c37894ddbe51_2 e) ↔ (e check_c37894ddbe51_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c37894ddbe51_2).excluded = .no ∧
      ((e check_c37894ddbe51_2).primary "地理标志培育、运用、保护、管理、服务等活动" = .yes ∨ extensionFact check_c37894ddbe51_2 (e check_c37894ddbe51_2) = .yes) :=
  review_iff check_c37894ddbe51_2 e
example : tests check_c37894ddbe51_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二条（节选）　本市行政区域内大运河文化遗产的保护、传承和利用，适用本条例。
地域与主事项核对
-/
def check_6d9eb4f7537e_2 : Rule := ⟨"本市行政区域内", "大运河文化遗产的保护、传承和利用", none⟩
theorem rule_6d9eb4f7537e_2 (e : Evidence) :
    matched (review check_6d9eb4f7537e_2 e) ↔ (e check_6d9eb4f7537e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6d9eb4f7537e_2).excluded = .no ∧
      ((e check_6d9eb4f7537e_2).primary "大运河文化遗产的保护、传承和利用" = .yes ∨ extensionFact check_6d9eb4f7537e_2 (e check_6d9eb4f7537e_2) = .yes) :=
  review_iff check_6d9eb4f7537e_2 e
example : tests check_6d9eb4f7537e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二条（节选）　本市行政区域内永久性绿地的规划、建设、保护和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_9fdb08eda5ed_2 : Rule := ⟨"本市行政区域内", "永久性绿地的规划、建设、保护", (some "和管理")⟩
theorem rule_9fdb08eda5ed_2 (e : Evidence) :
    matched (review check_9fdb08eda5ed_2 e) ↔ (e check_9fdb08eda5ed_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9fdb08eda5ed_2).excluded = .no ∧
      ((e check_9fdb08eda5ed_2).primary "永久性绿地的规划、建设、保护" = .yes ∨ extensionFact check_9fdb08eda5ed_2 (e check_9fdb08eda5ed_2) = .yes) :=
  review_iff check_9fdb08eda5ed_2 e
example : tests check_9fdb08eda5ed_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
