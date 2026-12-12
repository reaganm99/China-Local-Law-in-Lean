import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二条（节选）　本市行政区域内住宅小区物业的使用、维护、服务及其相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_09efb66b2d87_2 : Rule := ⟨"本市行政区域内", "住宅小区物业的使用、维护、服务", (some "及其相关监督管理活动")⟩
theorem rule_09efb66b2d87_2 (e : Evidence) :
    matched (review check_09efb66b2d87_2 e) ↔ (e check_09efb66b2d87_2).withinArea "本市行政区域内" = .yes ∧
      (e check_09efb66b2d87_2).excluded = .no ∧
      ((e check_09efb66b2d87_2).primary "住宅小区物业的使用、维护、服务" = .yes ∨ extensionFact check_09efb66b2d87_2 (e check_09efb66b2d87_2) = .yes) :=
  review_iff check_09efb66b2d87_2 e
example : tests check_09efb66b2d87_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第二条（节选）　本市行政区域内古树名木的保护和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_0f193815e908_2 : Rule := ⟨"本市行政区域内", "古树名木的保护", (some "和管理")⟩
theorem rule_0f193815e908_2 (e : Evidence) :
    matched (review check_0f193815e908_2 e) ↔ (e check_0f193815e908_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0f193815e908_2).excluded = .no ∧
      ((e check_0f193815e908_2).primary "古树名木的保护" = .yes ∨ extensionFact check_0f193815e908_2 (e check_0f193815e908_2) = .yes) :=
  review_iff check_0f193815e908_2 e
example : tests check_0f193815e908_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第二条（节选）　本市行政区域内的地名管理工作适用本条例。
地域与主事项核对
-/
def check_9eac690d36ba_2 : Rule := ⟨"本市行政区域内", "的地名管理工作", none⟩
theorem rule_9eac690d36ba_2 (e : Evidence) :
    matched (review check_9eac690d36ba_2 e) ↔ (e check_9eac690d36ba_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9eac690d36ba_2).excluded = .no ∧
      ((e check_9eac690d36ba_2).primary "的地名管理工作" = .yes ∨ extensionFact check_9eac690d36ba_2 (e check_9eac690d36ba_2) = .yes) :=
  review_iff check_9eac690d36ba_2 e
example : tests check_9eac690d36ba_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二条（节选）　本市行政区域内城市供水用水及相关活动适用本条例。
地域与主事项核对
-/
def check_b3d531296679_2 : Rule := ⟨"本市行政区域内", "城市供水用水及相关活动", none⟩
theorem rule_b3d531296679_2 (e : Evidence) :
    matched (review check_b3d531296679_2 e) ↔ (e check_b3d531296679_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b3d531296679_2).excluded = .no ∧
      ((e check_b3d531296679_2).primary "城市供水用水及相关活动" = .yes ∨ extensionFact check_b3d531296679_2 (e check_b3d531296679_2) = .yes) :=
  review_iff check_b3d531296679_2 e
example : tests check_b3d531296679_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_693b3424b1c4_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作及相关活动", none⟩
theorem rule_693b3424b1c4_2 (e : Evidence) :
    matched (review check_693b3424b1c4_2 e) ↔ (e check_693b3424b1c4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_693b3424b1c4_2).excluded = .no ∧
      ((e check_693b3424b1c4_2).primary "的文明行为促进工作及相关活动" = .yes ∨ extensionFact check_693b3424b1c4_2 (e check_693b3424b1c4_2) = .yes) :=
  review_iff check_693b3424b1c4_2 e
example : tests check_693b3424b1c4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二条（节选）　本市行政区域内长城的保护、研究、利用及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_c3a324e72b22_2 : Rule := ⟨"本市行政区域内", "长城的保护、研究、利用", (some "及其监督管理")⟩
theorem rule_c3a324e72b22_2 (e : Evidence) :
    matched (review check_c3a324e72b22_2 e) ↔ (e check_c3a324e72b22_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c3a324e72b22_2).excluded = .no ∧
      ((e check_c3a324e72b22_2).primary "长城的保护、研究、利用" = .yes ∨ extensionFact check_c3a324e72b22_2 (e check_c3a324e72b22_2) = .yes) :=
  review_iff check_c3a324e72b22_2 e
example : tests check_c3a324e72b22_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
