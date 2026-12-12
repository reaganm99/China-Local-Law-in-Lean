import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第二条（节选）　本市行政区域内的专利管理及其相关活动适用本条例。
地域与主事项核对
-/
def check_d78400280e99_2 : Rule := ⟨"本市行政区域内", "的专利管理及其相关活动", none⟩
theorem rule_d78400280e99_2 (e : Evidence) :
    matched (review check_d78400280e99_2 e) ↔ (e check_d78400280e99_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d78400280e99_2).excluded = .no ∧
      ((e check_d78400280e99_2).primary "的专利管理及其相关活动" = .yes ∨ extensionFact check_d78400280e99_2 (e check_d78400280e99_2) = .yes) :=
  review_iff check_d78400280e99_2 e
example : tests check_d78400280e99_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二条（节选）　本条例适用于本市行政区域内乡村振兴促进工作。
地域与主事项核对
-/
def check_d99aee4c0f45_2 : Rule := ⟨"本市行政区域内", "乡村振兴促进工作", none⟩
theorem rule_d99aee4c0f45_2 (e : Evidence) :
    matched (review check_d99aee4c0f45_2 e) ↔ (e check_d99aee4c0f45_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d99aee4c0f45_2).excluded = .no ∧
      ((e check_d99aee4c0f45_2).primary "乡村振兴促进工作" = .yes ∨ extensionFact check_d99aee4c0f45_2 (e check_d99aee4c0f45_2) = .yes) :=
  review_iff check_d99aee4c0f45_2 e
example : tests check_d99aee4c0f45_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第二条（节选）　本市行政区域内农村供水以及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_6c3174938729_2 : Rule := ⟨"本市行政区域内", "农村供水", (some "以及相关管理活动")⟩
theorem rule_6c3174938729_2 (e : Evidence) :
    matched (review check_6c3174938729_2 e) ↔ (e check_6c3174938729_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6c3174938729_2).excluded = .no ∧
      ((e check_6c3174938729_2).primary "农村供水" = .yes ∨ extensionFact check_6c3174938729_2 (e check_6c3174938729_2) = .yes) :=
  review_iff check_6c3174938729_2 e
example : tests check_6c3174938729_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二条（节选）　本市行政区域内的城乡社区治理活动适用本条例。
地域与主事项核对
-/
def check_913c11d90d70_2 : Rule := ⟨"本市行政区域内", "的城乡社区治理活动", none⟩
theorem rule_913c11d90d70_2 (e : Evidence) :
    matched (review check_913c11d90d70_2 e) ↔ (e check_913c11d90d70_2).withinArea "本市行政区域内" = .yes ∧
      (e check_913c11d90d70_2).excluded = .no ∧
      ((e check_913c11d90d70_2).primary "的城乡社区治理活动" = .yes ∨ extensionFact check_913c11d90d70_2 (e check_913c11d90d70_2) = .yes) :=
  review_iff check_913c11d90d70_2 e
example : tests check_913c11d90d70_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二条（节选）　本市行政区域内学前教育的实施和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_d9106782bc39_2 : Rule := ⟨"本市行政区域内", "学前教育的实施", (some "和管理")⟩
theorem rule_d9106782bc39_2 (e : Evidence) :
    matched (review check_d9106782bc39_2 e) ↔ (e check_d9106782bc39_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d9106782bc39_2).excluded = .no ∧
      ((e check_d9106782bc39_2).primary "学前教育的实施" = .yes ∨ extensionFact check_d9106782bc39_2 (e check_d9106782bc39_2) = .yes) :=
  review_iff check_d9106782bc39_2 e
example : tests check_d9106782bc39_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二条（节选）　本市行政区域内实施生活垃圾分类管理区域的生活垃圾的分类投放、收集、运输、处置和源头减量及相关管理活动,适用本条例。
地域与主事项核对
-/
def check_37a5d2476fb6_2 : Rule := ⟨"本市行政区域内", "实施生活垃圾分类管理区域的生活垃圾的分类投放、收集、运输、处置和源头减量及相关管理活动,", none⟩
theorem rule_37a5d2476fb6_2 (e : Evidence) :
    matched (review check_37a5d2476fb6_2 e) ↔ (e check_37a5d2476fb6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_37a5d2476fb6_2).excluded = .no ∧
      ((e check_37a5d2476fb6_2).primary "实施生活垃圾分类管理区域的生活垃圾的分类投放、收集、运输、处置和源头减量及相关管理活动," = .yes ∨ extensionFact check_37a5d2476fb6_2 (e check_37a5d2476fb6_2) = .yes) :=
  review_iff check_37a5d2476fb6_2 e
example : tests check_37a5d2476fb6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第二条（节选）　本条例适用于本市行政区域内辽河流域的水污染防治、水资源保护、水生态修复等保护活动。
地域与主事项核对
-/
def check_a5f58f2ad871_2 : Rule := ⟨"本市行政区域内", "辽河流域的水污染防治、水资源保护、水生态修复等保护活动", none⟩
theorem rule_a5f58f2ad871_2 (e : Evidence) :
    matched (review check_a5f58f2ad871_2 e) ↔ (e check_a5f58f2ad871_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a5f58f2ad871_2).excluded = .no ∧
      ((e check_a5f58f2ad871_2).primary "辽河流域的水污染防治、水资源保护、水生态修复等保护活动" = .yes ∨ extensionFact check_a5f58f2ad871_2 (e check_a5f58f2ad871_2) = .yes) :=
  review_iff check_a5f58f2ad871_2 e
example : tests check_a5f58f2ad871_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
