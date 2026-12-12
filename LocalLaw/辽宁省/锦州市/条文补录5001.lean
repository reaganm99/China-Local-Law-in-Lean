import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第二条（节选）　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_a29ee4c416a5_2 : Rule := ⟨"本市行政区域内", "大气污染防治", (some "及其监督管理活动")⟩
theorem rule_a29ee4c416a5_2 (e : Evidence) :
    matched (review check_a29ee4c416a5_2 e) ↔ (e check_a29ee4c416a5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a29ee4c416a5_2).excluded = .no ∧
      ((e check_a29ee4c416a5_2).primary "大气污染防治" = .yes ∨ extensionFact check_a29ee4c416a5_2 (e check_a29ee4c416a5_2) = .yes) :=
  review_iff check_a29ee4c416a5_2 e
example : tests check_a29ee4c416a5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第二条（节选）　本条例适用于本市行政区域内畜禽养殖专业户和散养户的养殖污染防治。
地域与主事项核对
-/
def check_8141e4b42705_2 : Rule := ⟨"本市行政区域内", "畜禽养殖专业户和散养户的养殖污染防治", none⟩
theorem rule_8141e4b42705_2 (e : Evidence) :
    matched (review check_8141e4b42705_2 e) ↔ (e check_8141e4b42705_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8141e4b42705_2).excluded = .no ∧
      ((e check_8141e4b42705_2).primary "畜禽养殖专业户和散养户的养殖污染防治" = .yes ∨ extensionFact check_8141e4b42705_2 (e check_8141e4b42705_2) = .yes) :=
  review_iff check_8141e4b42705_2 e
example : tests check_8141e4b42705_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
