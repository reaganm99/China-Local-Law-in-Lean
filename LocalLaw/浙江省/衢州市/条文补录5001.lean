import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二条（节选）　本规定适用于本市行政区域内优化涉企服务工作。
地域与主事项核对
-/
def check_99ca78556179_2 : Rule := ⟨"本市行政区域内", "优化涉企服务工作", none⟩
theorem rule_99ca78556179_2 (e : Evidence) :
    matched (review check_99ca78556179_2 e) ↔ (e check_99ca78556179_2).withinArea "本市行政区域内" = .yes ∧
      (e check_99ca78556179_2).excluded = .no ∧
      ((e check_99ca78556179_2).primary "优化涉企服务工作" = .yes ∨ extensionFact check_99ca78556179_2 (e check_99ca78556179_2) = .yes) :=
  review_iff check_99ca78556179_2 e
example : tests check_99ca78556179_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第二条（节选）　本市行政区域内南孔文化的保护、传承、发展等活动，适用本条例。
地域与主事项核对
-/
def check_a7216d840af1_2 : Rule := ⟨"本市行政区域内", "南孔文化的保护、传承、发展等活动", none⟩
theorem rule_a7216d840af1_2 (e : Evidence) :
    matched (review check_a7216d840af1_2 e) ↔ (e check_a7216d840af1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a7216d840af1_2).excluded = .no ∧
      ((e check_a7216d840af1_2).primary "南孔文化的保护、传承、发展等活动" = .yes ∨ extensionFact check_a7216d840af1_2 (e check_a7216d840af1_2) = .yes) :=
  review_iff check_a7216d840af1_2 e
example : tests check_a7216d840af1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二条（节选）　本市行政区域内的物业管理、使用及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_40bd46e35bce_2 : Rule := ⟨"本市行政区域内", "的物业管理、使用", (some "及其监督管理活动")⟩
theorem rule_40bd46e35bce_2 (e : Evidence) :
    matched (review check_40bd46e35bce_2 e) ↔ (e check_40bd46e35bce_2).withinArea "本市行政区域内" = .yes ∧
      (e check_40bd46e35bce_2).excluded = .no ∧
      ((e check_40bd46e35bce_2).primary "的物业管理、使用" = .yes ∨ extensionFact check_40bd46e35bce_2 (e check_40bd46e35bce_2) = .yes) :=
  review_iff check_40bd46e35bce_2 e
example : tests check_40bd46e35bce_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第三条（节选）　本条例适用于本市行政区域内城市建成区的餐厨垃圾投放、收运、处置及相关管理活动。
地域和管理活动扩展核对
-/
def check_63cf93276334_3 : Rule := ⟨"本市行政区域内", "城市建成区的餐厨垃圾投放、收运、处置", (some "及相关管理活动")⟩
theorem rule_63cf93276334_3 (e : Evidence) :
    matched (review check_63cf93276334_3 e) ↔ (e check_63cf93276334_3).withinArea "本市行政区域内" = .yes ∧
      (e check_63cf93276334_3).excluded = .no ∧
      ((e check_63cf93276334_3).primary "城市建成区的餐厨垃圾投放、收运、处置" = .yes ∨ extensionFact check_63cf93276334_3 (e check_63cf93276334_3) = .yes) :=
  review_iff check_63cf93276334_3 e
example : tests check_63cf93276334_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
