import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第二条（节选）　在自治区行政区域内开展促进乡村振兴活动，适用本条例。
地域与主事项核对
-/
def check_bf45ff4b7389_2 : Rule := ⟨"自治区行政区域内", "开展促进乡村振兴活动", none⟩
theorem rule_bf45ff4b7389_2 (e : Evidence) :
    matched (review check_bf45ff4b7389_2 e) ↔ (e check_bf45ff4b7389_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_bf45ff4b7389_2).excluded = .no ∧
      ((e check_bf45ff4b7389_2).primary "开展促进乡村振兴活动" = .yes ∨ extensionFact check_bf45ff4b7389_2 (e check_bf45ff4b7389_2) = .yes) :=
  review_iff check_bf45ff4b7389_2 e
example : tests check_bf45ff4b7389_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第二条（节选）　自治区行政区域内开展民族团结进步模范区创建工作，适用本条例。
地域与主事项核对
-/
def check_4959a571f2ad_2 : Rule := ⟨"自治区行政区域内", "开展民族团结进步模范区创建工作", none⟩
theorem rule_4959a571f2ad_2 (e : Evidence) :
    matched (review check_4959a571f2ad_2 e) ↔ (e check_4959a571f2ad_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_4959a571f2ad_2).excluded = .no ∧
      ((e check_4959a571f2ad_2).primary "开展民族团结进步模范区创建工作" = .yes ∨ extensionFact check_4959a571f2ad_2 (e check_4959a571f2ad_2) = .yes) :=
  review_iff check_4959a571f2ad_2 e
example : tests check_4959a571f2ad_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二条（节选）　自治区行政区域内开展矛盾纠纷多元化解工作和有关活动适用本条例。
地域与主事项核对
-/
def check_ddd6bba47abd_2 : Rule := ⟨"自治区行政区域内", "开展矛盾纠纷多元化解工作和有关活动", none⟩
theorem rule_ddd6bba47abd_2 (e : Evidence) :
    matched (review check_ddd6bba47abd_2 e) ↔ (e check_ddd6bba47abd_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ddd6bba47abd_2).excluded = .no ∧
      ((e check_ddd6bba47abd_2).primary "开展矛盾纠纷多元化解工作和有关活动" = .yes ∨ extensionFact check_ddd6bba47abd_2 (e check_ddd6bba47abd_2) = .yes) :=
  review_iff check_ddd6bba47abd_2 e
example : tests check_ddd6bba47abd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二条（节选）　在自治区行政区域内开展科技创新及其管理服务活动，适用本条例。
地域与主事项核对
-/
def check_a983a44f3999_2 : Rule := ⟨"自治区行政区域内", "开展科技创新及其管理服务活动", none⟩
theorem rule_a983a44f3999_2 (e : Evidence) :
    matched (review check_a983a44f3999_2 e) ↔ (e check_a983a44f3999_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a983a44f3999_2).excluded = .no ∧
      ((e check_a983a44f3999_2).primary "开展科技创新及其管理服务活动" = .yes ∨ extensionFact check_a983a44f3999_2 (e check_a983a44f3999_2) = .yes) :=
  review_iff check_a983a44f3999_2 e
example : tests check_a983a44f3999_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二条（节选）　自治区行政区域内通信设施建设和保护活动，适用本条例。
地域与主事项核对
-/
def check_3afcb192b6e7_2 : Rule := ⟨"自治区行政区域内", "通信设施建设和保护活动", none⟩
theorem rule_3afcb192b6e7_2 (e : Evidence) :
    matched (review check_3afcb192b6e7_2 e) ↔ (e check_3afcb192b6e7_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_3afcb192b6e7_2).excluded = .no ∧
      ((e check_3afcb192b6e7_2).primary "通信设施建设和保护活动" = .yes ∨ extensionFact check_3afcb192b6e7_2 (e check_3afcb192b6e7_2) = .yes) :=
  review_iff check_3afcb192b6e7_2 e
example : tests check_3afcb192b6e7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
