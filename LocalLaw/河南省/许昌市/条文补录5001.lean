import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二条（节选）　本市行政区域内城乡规划的制定、修改、实施及其监督检查，以及在规划区内进行各项城乡建设活动，适用本条例。
地域与主事项核对
-/
def check_751fefcb07a5_2 : Rule := ⟨"本市行政区域内", "城乡规划的制定、修改、实施及其监督检查，以及在规划区内进行各项城乡建设活动", none⟩
theorem rule_751fefcb07a5_2 (e : Evidence) :
    matched (review check_751fefcb07a5_2 e) ↔ (e check_751fefcb07a5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_751fefcb07a5_2).excluded = .no ∧
      ((e check_751fefcb07a5_2).primary "城乡规划的制定、修改、实施及其监督检查，以及在规划区内进行各项城乡建设活动" = .yes ∨ extensionFact check_751fefcb07a5_2 (e check_751fefcb07a5_2) = .yes) :=
  review_iff check_751fefcb07a5_2 e
example : tests check_751fefcb07a5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二条（节选）　本市行政区域内的政务服务工作，适用本条例。
地域与主事项核对
-/
def check_c8ebe208d210_2 : Rule := ⟨"本市行政区域内", "的政务服务工作", none⟩
theorem rule_c8ebe208d210_2 (e : Evidence) :
    matched (review check_c8ebe208d210_2 e) ↔ (e check_c8ebe208d210_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c8ebe208d210_2).excluded = .no ∧
      ((e check_c8ebe208d210_2).primary "的政务服务工作" = .yes ∨ extensionFact check_c8ebe208d210_2 (e check_c8ebe208d210_2) = .yes) :=
  review_iff check_c8ebe208d210_2 e
example : tests check_c8ebe208d210_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二条（节选）　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域与主事项核对
-/
def check_f5baf8e9b95c_2 : Rule := ⟨"本市行政区域内", "的文明行为促进及其相关工作", none⟩
theorem rule_f5baf8e9b95c_2 (e : Evidence) :
    matched (review check_f5baf8e9b95c_2 e) ↔ (e check_f5baf8e9b95c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f5baf8e9b95c_2).excluded = .no ∧
      ((e check_f5baf8e9b95c_2).primary "的文明行为促进及其相关工作" = .yes ∨ extensionFact check_f5baf8e9b95c_2 (e check_f5baf8e9b95c_2) = .yes) :=
  review_iff check_f5baf8e9b95c_2 e
example : tests check_f5baf8e9b95c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二条（节选）　本市行政区域内的机动车和非道路移动机械排气污染防治，适用本条例。
地域与主事项核对
-/
def check_52e7d72d2274_2 : Rule := ⟨"本市行政区域内", "的机动车和非道路移动机械排气污染防治", none⟩
theorem rule_52e7d72d2274_2 (e : Evidence) :
    matched (review check_52e7d72d2274_2 e) ↔ (e check_52e7d72d2274_2).withinArea "本市行政区域内" = .yes ∧
      (e check_52e7d72d2274_2).excluded = .no ∧
      ((e check_52e7d72d2274_2).primary "的机动车和非道路移动机械排气污染防治" = .yes ∨ extensionFact check_52e7d72d2274_2 (e check_52e7d72d2274_2) = .yes) :=
  review_iff check_52e7d72d2274_2 e
example : tests check_52e7d72d2274_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二条（节选）　本市行政区域内贾鲁河流域水生态保护、水灾害防治、水资源节约集约利用、跨行政区域协同保护及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_603d82e533de_2 : Rule := ⟨"本市行政区域内", "贾鲁河流域水生态保护、水灾害防治、水资源节约集约利用、跨行政区域协同保护及其监督管理等活动", none⟩
theorem rule_603d82e533de_2 (e : Evidence) :
    matched (review check_603d82e533de_2 e) ↔ (e check_603d82e533de_2).withinArea "本市行政区域内" = .yes ∧
      (e check_603d82e533de_2).excluded = .no ∧
      ((e check_603d82e533de_2).primary "贾鲁河流域水生态保护、水灾害防治、水资源节约集约利用、跨行政区域协同保护及其监督管理等活动" = .yes ∨ extensionFact check_603d82e533de_2 (e check_603d82e533de_2) = .yes) :=
  review_iff check_603d82e533de_2 e
example : tests check_603d82e533de_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二条（节选）　本市行政区域内钧瓷文化的保护利用和传承发展等活动，适用本条例。
地域与主事项核对
-/
def check_947351cf4aa2_2 : Rule := ⟨"本市行政区域内", "钧瓷文化的保护利用和传承发展等活动", none⟩
theorem rule_947351cf4aa2_2 (e : Evidence) :
    matched (review check_947351cf4aa2_2 e) ↔ (e check_947351cf4aa2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_947351cf4aa2_2).excluded = .no ∧
      ((e check_947351cf4aa2_2).primary "钧瓷文化的保护利用和传承发展等活动" = .yes ∨ extensionFact check_947351cf4aa2_2 (e check_947351cf4aa2_2) = .yes) :=
  review_iff check_947351cf4aa2_2 e
example : tests check_947351cf4aa2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
