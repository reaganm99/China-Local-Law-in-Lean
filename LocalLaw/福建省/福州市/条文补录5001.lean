import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二条（节选）　本市行政区域内住宅专项维修资金的交存、使用和监督等相关管理活动，适用本办法。
地域与主事项核对
-/
def check_a7b399073dfb_2 : Rule := ⟨"本市行政区域内", "住宅专项维修资金的交存、使用和监督等相关管理活动", none⟩
theorem rule_a7b399073dfb_2 (e : Evidence) :
    matched (review check_a7b399073dfb_2 e) ↔ (e check_a7b399073dfb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a7b399073dfb_2).excluded = .no ∧
      ((e check_a7b399073dfb_2).primary "住宅专项维修资金的交存、使用和监督等相关管理活动" = .yes ∨ extensionFact check_a7b399073dfb_2 (e check_a7b399073dfb_2) = .yes) :=
  review_iff check_a7b399073dfb_2 e
example : tests check_a7b399073dfb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二条（节选）　在本市行政区域内实施水灾害防治、水生态保护、水资源配置、水文化建设等治水活动适用本条例。
地域与主事项核对
-/
def check_7b43cc60864e_2 : Rule := ⟨"本市行政区域内", "实施水灾害防治、水生态保护、水资源配置、水文化建设等治水活动", none⟩
theorem rule_7b43cc60864e_2 (e : Evidence) :
    matched (review check_7b43cc60864e_2 e) ↔ (e check_7b43cc60864e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7b43cc60864e_2).excluded = .no ∧
      ((e check_7b43cc60864e_2).primary "实施水灾害防治、水生态保护、水资源配置、水文化建设等治水活动" = .yes ∨ extensionFact check_7b43cc60864e_2 (e check_7b43cc60864e_2) = .yes) :=
  review_iff check_7b43cc60864e_2 e
example : tests check_7b43cc60864e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第二条（节选）　本市行政区域内开展志愿服务活动适用本条例。
地域与主事项核对
-/
def check_7493a0f21be0_2 : Rule := ⟨"本市行政区域内", "开展志愿服务活动", none⟩
theorem rule_7493a0f21be0_2 (e : Evidence) :
    matched (review check_7493a0f21be0_2 e) ↔ (e check_7493a0f21be0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7493a0f21be0_2).excluded = .no ∧
      ((e check_7493a0f21be0_2).primary "开展志愿服务活动" = .yes ∨ extensionFact check_7493a0f21be0_2 (e check_7493a0f21be0_2) = .yes) :=
  review_iff check_7493a0f21be0_2 e
example : tests check_7493a0f21be0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二条（节选）　本市行政区域内摩崖石刻的保护、管理、利用、研究适用本规定。
地域与主事项核对
-/
def check_f727615c6232_2 : Rule := ⟨"本市行政区域内", "摩崖石刻的保护、管理、利用、研究", none⟩
theorem rule_f727615c6232_2 (e : Evidence) :
    matched (review check_f727615c6232_2 e) ↔ (e check_f727615c6232_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f727615c6232_2).excluded = .no ∧
      ((e check_f727615c6232_2).primary "摩崖石刻的保护、管理、利用、研究" = .yes ∨ extensionFact check_f727615c6232_2 (e check_f727615c6232_2) = .yes) :=
  review_iff check_f727615c6232_2 e
example : tests check_f727615c6232_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第二条（节选）　本市行政区域内闽菜技艺文化的保护、传承、推广、创新等工作适用本规定。
地域与主事项核对
-/
def check_00618cc66b09_2 : Rule := ⟨"本市行政区域内", "闽菜技艺文化的保护、传承、推广、创新等工作", none⟩
theorem rule_00618cc66b09_2 (e : Evidence) :
    matched (review check_00618cc66b09_2 e) ↔ (e check_00618cc66b09_2).withinArea "本市行政区域内" = .yes ∧
      (e check_00618cc66b09_2).excluded = .no ∧
      ((e check_00618cc66b09_2).primary "闽菜技艺文化的保护、传承、推广、创新等工作" = .yes ∨ extensionFact check_00618cc66b09_2 (e check_00618cc66b09_2) = .yes) :=
  review_iff check_00618cc66b09_2 e
example : tests check_00618cc66b09_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
