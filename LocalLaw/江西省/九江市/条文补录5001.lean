import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二条（节选）　本市行政区域内城市居住区配套设施的规划、建设、移交和监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_dc5044daa8a9_2 : Rule := ⟨"本市行政区域内", "城市居住区配套设施的规划、建设、移交", (some "和监督管理活动")⟩
theorem rule_dc5044daa8a9_2 (e : Evidence) :
    matched (review check_dc5044daa8a9_2 e) ↔ (e check_dc5044daa8a9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_dc5044daa8a9_2).excluded = .no ∧
      ((e check_dc5044daa8a9_2).primary "城市居住区配套设施的规划、建设、移交" = .yes ∨ extensionFact check_dc5044daa8a9_2 (e check_dc5044daa8a9_2) = .yes) :=
  review_iff check_dc5044daa8a9_2 e
example : tests check_dc5044daa8a9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第二条（节选）　本条例适用于本市行政区域内圩堤、水库、大坝、水闸、泵站、灌区渠道、水电站等在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程及其配套设施的管理。
地域与主事项核对
-/
def check_100dfc0d8cc8_2 : Rule := ⟨"本市行政区域内", "圩堤、水库、大坝、水闸、泵站、灌区渠道、水电站等在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程及其配套设施的管理", none⟩
theorem rule_100dfc0d8cc8_2 (e : Evidence) :
    matched (review check_100dfc0d8cc8_2 e) ↔ (e check_100dfc0d8cc8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_100dfc0d8cc8_2).excluded = .no ∧
      ((e check_100dfc0d8cc8_2).primary "圩堤、水库、大坝、水闸、泵站、灌区渠道、水电站等在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程及其配套设施的管理" = .yes ∨ extensionFact check_100dfc0d8cc8_2 (e check_100dfc0d8cc8_2) = .yes) :=
  review_iff check_100dfc0d8cc8_2 e
example : tests check_100dfc0d8cc8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第二条（节选）　本市行政区域内的物业管理活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_5bcb7bb5ae93_2 : Rule := ⟨"本市行政区域内", "的物业管理活动", (some "及其监督管理")⟩
theorem rule_5bcb7bb5ae93_2 (e : Evidence) :
    matched (review check_5bcb7bb5ae93_2 e) ↔ (e check_5bcb7bb5ae93_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5bcb7bb5ae93_2).excluded = .no ∧
      ((e check_5bcb7bb5ae93_2).primary "的物业管理活动" = .yes ∨ extensionFact check_5bcb7bb5ae93_2 (e check_5bcb7bb5ae93_2) = .yes) :=
  review_iff check_5bcb7bb5ae93_2 e
example : tests check_5bcb7bb5ae93_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
