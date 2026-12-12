import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第二条（节选）　本条例适用于本市行政区域内乡村人居环境治理及其有关管理活动。
地域和管理活动扩展核对
-/
def check_89e75b2d1ba3_2 : Rule := ⟨"本市行政区域内", "乡村人居环境治理", (some "及其有关管理活动")⟩
theorem rule_89e75b2d1ba3_2 (e : Evidence) :
    matched (review check_89e75b2d1ba3_2 e) ↔ (e check_89e75b2d1ba3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_89e75b2d1ba3_2).excluded = .no ∧
      ((e check_89e75b2d1ba3_2).primary "乡村人居环境治理" = .yes ∨ extensionFact check_89e75b2d1ba3_2 (e check_89e75b2d1ba3_2) = .yes) :=
  review_iff check_89e75b2d1ba3_2 e
example : tests check_89e75b2d1ba3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第二条（节选）　本市行政区域内供热用热及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_efd72403a056_2 : Rule := ⟨"本市行政区域内", "供热用热", (some "及相关管理活动")⟩
theorem rule_efd72403a056_2 (e : Evidence) :
    matched (review check_efd72403a056_2 e) ↔ (e check_efd72403a056_2).withinArea "本市行政区域内" = .yes ∧
      (e check_efd72403a056_2).excluded = .no ∧
      ((e check_efd72403a056_2).primary "供热用热" = .yes ∨ extensionFact check_efd72403a056_2 (e check_efd72403a056_2) = .yes) :=
  review_iff check_efd72403a056_2 e
example : tests check_efd72403a056_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第二条（节选）　本市行政区域内与矛盾纠纷化解有关的工作和活动适用本条例。
地域与主事项核对
-/
def check_61c55e089472_2 : Rule := ⟨"本市行政区域内", "与矛盾纠纷化解有关的工作和活动", none⟩
theorem rule_61c55e089472_2 (e : Evidence) :
    matched (review check_61c55e089472_2 e) ↔ (e check_61c55e089472_2).withinArea "本市行政区域内" = .yes ∧
      (e check_61c55e089472_2).excluded = .no ∧
      ((e check_61c55e089472_2).primary "与矛盾纠纷化解有关的工作和活动" = .yes ∨ extensionFact check_61c55e089472_2 (e check_61c55e089472_2) = .yes) :=
  review_iff check_61c55e089472_2 e
example : tests check_61c55e089472_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第二条（节选）　本条例适用于本市行政区域内辽河流域水环境协同保护及其他有关活动。
地域与主事项核对
-/
def check_de4a95e35f95_2 : Rule := ⟨"本市行政区域内", "辽河流域水环境协同保护及其他有关活动", none⟩
theorem rule_de4a95e35f95_2 (e : Evidence) :
    matched (review check_de4a95e35f95_2 e) ↔ (e check_de4a95e35f95_2).withinArea "本市行政区域内" = .yes ∧
      (e check_de4a95e35f95_2).excluded = .no ∧
      ((e check_de4a95e35f95_2).primary "辽河流域水环境协同保护及其他有关活动" = .yes ∨ extensionFact check_de4a95e35f95_2 (e check_de4a95e35f95_2) = .yes) :=
  review_iff check_de4a95e35f95_2 e
example : tests check_de4a95e35f95_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
