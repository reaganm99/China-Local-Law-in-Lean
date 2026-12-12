import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二条（节选）　本市行政区域内大运河文化遗产的保护、传承和利用，适用本条例。
地域与主事项核对
-/
def check_cf5176a3d232_2 : Rule := ⟨"本市行政区域内", "大运河文化遗产的保护、传承和利用", none⟩
theorem rule_cf5176a3d232_2 (e : Evidence) :
    matched (review check_cf5176a3d232_2 e) ↔ (e check_cf5176a3d232_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cf5176a3d232_2).excluded = .no ∧
      ((e check_cf5176a3d232_2).primary "大运河文化遗产的保护、传承和利用" = .yes ∨ extensionFact check_cf5176a3d232_2 (e check_cf5176a3d232_2) = .yes) :=
  review_iff check_cf5176a3d232_2 e
example : tests check_cf5176a3d232_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第二条（节选）　本条例适用于本市行政区域内畜禽养殖场（小区）、畜禽养殖户的畜禽养殖污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_71acaa7a4db3_2 : Rule := ⟨"本市行政区域内", "畜禽养殖场（小区）、畜禽养殖户的畜禽养殖污染防治", (some "及其监督管理活动")⟩
theorem rule_71acaa7a4db3_2 (e : Evidence) :
    matched (review check_71acaa7a4db3_2 e) ↔ (e check_71acaa7a4db3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_71acaa7a4db3_2).excluded = .no ∧
      ((e check_71acaa7a4db3_2).primary "畜禽养殖场（小区）、畜禽养殖户的畜禽养殖污染防治" = .yes ∨ extensionFact check_71acaa7a4db3_2 (e check_71acaa7a4db3_2) = .yes) :=
  review_iff check_71acaa7a4db3_2 e
example : tests check_71acaa7a4db3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二条（节选）　本市行政区域内老年人优待工作适用本条例。
地域与主事项核对
-/
def check_cf29c02bb1a5_2 : Rule := ⟨"本市行政区域内", "老年人优待工作", none⟩
theorem rule_cf29c02bb1a5_2 (e : Evidence) :
    matched (review check_cf29c02bb1a5_2 e) ↔ (e check_cf29c02bb1a5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cf29c02bb1a5_2).excluded = .no ∧
      ((e check_cf29c02bb1a5_2).primary "老年人优待工作" = .yes ∨ extensionFact check_cf29c02bb1a5_2 (e check_cf29c02bb1a5_2) = .yes) :=
  review_iff check_cf29c02bb1a5_2 e
example : tests check_cf29c02bb1a5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
