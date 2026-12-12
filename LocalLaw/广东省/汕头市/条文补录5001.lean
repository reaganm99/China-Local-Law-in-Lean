import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二条（节选）　本市行政区域内旅游资源的保护和开发管理适用本条例。
地域与主事项核对
-/
def check_80080adb45c9_2 : Rule := ⟨"本市行政区域内", "旅游资源的保护和开发管理", none⟩
theorem rule_80080adb45c9_2 (e : Evidence) :
    matched (review check_80080adb45c9_2 e) ↔ (e check_80080adb45c9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_80080adb45c9_2).excluded = .no ∧
      ((e check_80080adb45c9_2).primary "旅游资源的保护和开发管理" = .yes ∨ extensionFact check_80080adb45c9_2 (e check_80080adb45c9_2) = .yes) :=
  review_iff check_80080adb45c9_2 e
example : tests check_80080adb45c9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二条（节选）　本市行政区域内的殡葬活动及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_f739e30f605d_2 : Rule := ⟨"本市行政区域内", "的殡葬活动", (some "及其管理")⟩
theorem rule_f739e30f605d_2 (e : Evidence) :
    matched (review check_f739e30f605d_2 e) ↔ (e check_f739e30f605d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f739e30f605d_2).excluded = .no ∧
      ((e check_f739e30f605d_2).primary "的殡葬活动" = .yes ∨ extensionFact check_f739e30f605d_2 (e check_f739e30f605d_2) = .yes) :=
  review_iff check_f739e30f605d_2 e
example : tests check_f739e30f605d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二条（节选）　本条例适用于本市行政区域内练江流域地表水体和地下水体的污染防治及相关的生态保护活动。
地域与主事项核对
-/
def check_1a86ba00de2b_2 : Rule := ⟨"本市行政区域内", "练江流域地表水体和地下水体的污染防治及相关的生态保护活动", none⟩
theorem rule_1a86ba00de2b_2 (e : Evidence) :
    matched (review check_1a86ba00de2b_2 e) ↔ (e check_1a86ba00de2b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1a86ba00de2b_2).excluded = .no ∧
      ((e check_1a86ba00de2b_2).primary "练江流域地表水体和地下水体的污染防治及相关的生态保护活动" = .yes ∨ extensionFact check_1a86ba00de2b_2 (e check_1a86ba00de2b_2) = .yes) :=
  review_iff check_1a86ba00de2b_2 e
example : tests check_1a86ba00de2b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二条（节选）　本市行政区域内的青年志愿服务组织、青年志愿者及其服务活动适用本条例。
地域与主事项核对
-/
def check_5c67d4ab7ea2_2 : Rule := ⟨"本市行政区域内", "的青年志愿服务组织、青年志愿者及其服务活动", none⟩
theorem rule_5c67d4ab7ea2_2 (e : Evidence) :
    matched (review check_5c67d4ab7ea2_2 e) ↔ (e check_5c67d4ab7ea2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5c67d4ab7ea2_2).excluded = .no ∧
      ((e check_5c67d4ab7ea2_2).primary "的青年志愿服务组织、青年志愿者及其服务活动" = .yes ∨ extensionFact check_5c67d4ab7ea2_2 (e check_5c67d4ab7ea2_2) = .yes) :=
  review_iff check_5c67d4ab7ea2_2 e
example : tests check_5c67d4ab7ea2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
