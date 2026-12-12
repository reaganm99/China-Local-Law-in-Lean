import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二条（节选）　本市行政区域内的人体器官捐献及其相关活动适用本条例。
地域与主事项核对
-/
def check_d49b3a6daff5_2 : Rule := ⟨"本市行政区域内", "的人体器官捐献及其相关活动", none⟩
theorem rule_d49b3a6daff5_2 (e : Evidence) :
    matched (review check_d49b3a6daff5_2 e) ↔ (e check_d49b3a6daff5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d49b3a6daff5_2).excluded = .no ∧
      ((e check_d49b3a6daff5_2).primary "的人体器官捐献及其相关活动" = .yes ∨ extensionFact check_d49b3a6daff5_2 (e check_d49b3a6daff5_2) = .yes) :=
  review_iff check_d49b3a6daff5_2 e
example : tests check_d49b3a6daff5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第二条（节选）　本市行政区域内海水淡化产业发展以及相关活动适用本规定。
地域与主事项核对
-/
def check_7dd19bbaff8f_2 : Rule := ⟨"本市行政区域内", "海水淡化产业发展以及相关活动", none⟩
theorem rule_7dd19bbaff8f_2 (e : Evidence) :
    matched (review check_7dd19bbaff8f_2 e) ↔ (e check_7dd19bbaff8f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7dd19bbaff8f_2).excluded = .no ∧
      ((e check_7dd19bbaff8f_2).primary "海水淡化产业发展以及相关活动" = .yes ∨ extensionFact check_7dd19bbaff8f_2 (e check_7dd19bbaff8f_2) = .yes) :=
  review_iff check_7dd19bbaff8f_2 e
example : tests check_7dd19bbaff8f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二条（节选）　本条例适用于本市行政区域内公路的规划、建设、养护、经营、使用和管理。
地域和管理活动扩展核对
-/
def check_14204e7dde11_2 : Rule := ⟨"本市行政区域内", "公路的规划、建设、养护、经营、使用", (some "和管理")⟩
theorem rule_14204e7dde11_2 (e : Evidence) :
    matched (review check_14204e7dde11_2 e) ↔ (e check_14204e7dde11_2).withinArea "本市行政区域内" = .yes ∧
      (e check_14204e7dde11_2).excluded = .no ∧
      ((e check_14204e7dde11_2).primary "公路的规划、建设、养护、经营、使用" = .yes ∨ extensionFact check_14204e7dde11_2 (e check_14204e7dde11_2) = .yes) :=
  review_iff check_14204e7dde11_2 e
example : tests check_14204e7dde11_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第二条（节选）　本市行政区域内客运公共交通的规划、建设、管理、运营、服务及其相关活动，适用本条例。
地域与主事项核对
-/
def check_1c2db3962bd1_2 : Rule := ⟨"本市行政区域内", "客运公共交通的规划、建设、管理、运营、服务及其相关活动", none⟩
theorem rule_1c2db3962bd1_2 (e : Evidence) :
    matched (review check_1c2db3962bd1_2 e) ↔ (e check_1c2db3962bd1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1c2db3962bd1_2).excluded = .no ∧
      ((e check_1c2db3962bd1_2).primary "客运公共交通的规划、建设、管理、运营、服务及其相关活动" = .yes ∨ extensionFact check_1c2db3962bd1_2 (e check_1c2db3962bd1_2) = .yes) :=
  review_iff check_1c2db3962bd1_2 e
example : tests check_1c2db3962bd1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二条（节选）　本市行政区域内文物的保护、利用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_1168d93fa383_2 : Rule := ⟨"本市行政区域内", "文物的保护、利用", (some "和管理")⟩
theorem rule_1168d93fa383_2 (e : Evidence) :
    matched (review check_1168d93fa383_2 e) ↔ (e check_1168d93fa383_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1168d93fa383_2).excluded = .no ∧
      ((e check_1168d93fa383_2).primary "文物的保护、利用" = .yes ∨ extensionFact check_1168d93fa383_2 (e check_1168d93fa383_2) = .yes) :=
  review_iff check_1168d93fa383_2 e
example : tests check_1168d93fa383_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二条（节选）　本市行政区域内促进旅游业发展的规划与开发、培育与扶持、管理与监督等活动，适用本条例。
地域与主事项核对
-/
def check_5945dc7423fb_2 : Rule := ⟨"本市行政区域内", "促进旅游业发展的规划与开发、培育与扶持、管理与监督等活动", none⟩
theorem rule_5945dc7423fb_2 (e : Evidence) :
    matched (review check_5945dc7423fb_2 e) ↔ (e check_5945dc7423fb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5945dc7423fb_2).excluded = .no ∧
      ((e check_5945dc7423fb_2).primary "促进旅游业发展的规划与开发、培育与扶持、管理与监督等活动" = .yes ∨ extensionFact check_5945dc7423fb_2 (e check_5945dc7423fb_2) = .yes) :=
  review_iff check_5945dc7423fb_2 e
example : tests check_5945dc7423fb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二条（节选）　本条例适用于本市行政区域内的河流、湖泊、渠道、水库等地表水体和地下水体的污染防治。
地域与主事项核对
-/
def check_6796228f520e_2 : Rule := ⟨"本市行政区域内", "的河流、湖泊、渠道、水库等地表水体和地下水体的污染防治", none⟩
theorem rule_6796228f520e_2 (e : Evidence) :
    matched (review check_6796228f520e_2 e) ↔ (e check_6796228f520e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6796228f520e_2).excluded = .no ∧
      ((e check_6796228f520e_2).primary "的河流、湖泊、渠道、水库等地表水体和地下水体的污染防治" = .yes ∨ extensionFact check_6796228f520e_2 (e check_6796228f520e_2) = .yes) :=
  review_iff check_6796228f520e_2 e
example : tests check_6796228f520e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二条（节选）　本条例适用于本市行政区域内永定河流域防洪减灾、水资源保护利用、生态保护修复、文化保护传承以及相关监督管理活动。
地域和管理活动扩展核对
-/
def check_1565e1b7abde_2 : Rule := ⟨"本市行政区域内", "永定河流域防洪减灾、水资源保护利用、生态保护修复、文化保护传承", (some "以及相关监督管理活动")⟩
theorem rule_1565e1b7abde_2 (e : Evidence) :
    matched (review check_1565e1b7abde_2 e) ↔ (e check_1565e1b7abde_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1565e1b7abde_2).excluded = .no ∧
      ((e check_1565e1b7abde_2).primary "永定河流域防洪减灾、水资源保护利用、生态保护修复、文化保护传承" = .yes ∨ extensionFact check_1565e1b7abde_2 (e check_1565e1b7abde_2) = .yes) :=
  review_iff check_1565e1b7abde_2 e
example : tests check_1565e1b7abde_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二条（节选）　本条例适用于本市行政区域内河道（包括湖泊、水库、人工水道）的整治、保护、利用和其他相关管理活动。
地域与主事项核对
-/
def check_f3f9cd133403_2 : Rule := ⟨"本市行政区域内", "河道（包括湖泊、水库、人工水道）的整治、保护、利用和其他相关管理活动", none⟩
theorem rule_f3f9cd133403_2 (e : Evidence) :
    matched (review check_f3f9cd133403_2 e) ↔ (e check_f3f9cd133403_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f3f9cd133403_2).excluded = .no ∧
      ((e check_f3f9cd133403_2).primary "河道（包括湖泊、水库、人工水道）的整治、保护、利用和其他相关管理活动" = .yes ∨ extensionFact check_f3f9cd133403_2 (e check_f3f9cd133403_2) = .yes) :=
  review_iff check_f3f9cd133403_2 e
example : tests check_f3f9cd133403_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二条（节选）　本市行政区域内的矛盾纠纷源头预防、多元化解、监督保障和有关活动适用本条例。
地域与主事项核对
-/
def check_2aa8d306f41a_2 : Rule := ⟨"本市行政区域内", "的矛盾纠纷源头预防、多元化解、监督保障和有关活动", none⟩
theorem rule_2aa8d306f41a_2 (e : Evidence) :
    matched (review check_2aa8d306f41a_2 e) ↔ (e check_2aa8d306f41a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2aa8d306f41a_2).excluded = .no ∧
      ((e check_2aa8d306f41a_2).primary "的矛盾纠纷源头预防、多元化解、监督保障和有关活动" = .yes ∨ extensionFact check_2aa8d306f41a_2 (e check_2aa8d306f41a_2) = .yes) :=
  review_iff check_2aa8d306f41a_2 e
example : tests check_2aa8d306f41a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二条（节选）　本市行政区域内输送石油、天然气的管道的保护，适用本条例。
地域与主事项核对
-/
def check_90dd59f693af_2 : Rule := ⟨"本市行政区域内", "输送石油、天然气的管道的保护", none⟩
theorem rule_90dd59f693af_2 (e : Evidence) :
    matched (review check_90dd59f693af_2 e) ↔ (e check_90dd59f693af_2).withinArea "本市行政区域内" = .yes ∧
      (e check_90dd59f693af_2).excluded = .no ∧
      ((e check_90dd59f693af_2).primary "输送石油、天然气的管道的保护" = .yes ∨ extensionFact check_90dd59f693af_2 (e check_90dd59f693af_2) = .yes) :=
  review_iff check_90dd59f693af_2 e
example : tests check_90dd59f693af_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二条（节选）　本条例适用于本市行政区域内职业学校教育、职业培训及其相关管理活动。
地域和管理活动扩展核对
-/
def check_8b2b9d4ca953_2 : Rule := ⟨"本市行政区域内", "职业学校教育、职业培训", (some "及其相关管理活动")⟩
theorem rule_8b2b9d4ca953_2 (e : Evidence) :
    matched (review check_8b2b9d4ca953_2 e) ↔ (e check_8b2b9d4ca953_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8b2b9d4ca953_2).excluded = .no ∧
      ((e check_8b2b9d4ca953_2).primary "职业学校教育、职业培训" = .yes ∨ extensionFact check_8b2b9d4ca953_2 (e check_8b2b9d4ca953_2) = .yes) :=
  review_iff check_8b2b9d4ca953_2 e
example : tests check_8b2b9d4ca953_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二条（节选）　本条例适用于本市行政区域内野生动物保护及相关活动。
地域与主事项核对
-/
def check_898ca07b41fa_2 : Rule := ⟨"本市行政区域内", "野生动物保护及相关活动", none⟩
theorem rule_898ca07b41fa_2 (e : Evidence) :
    matched (review check_898ca07b41fa_2 e) ↔ (e check_898ca07b41fa_2).withinArea "本市行政区域内" = .yes ∧
      (e check_898ca07b41fa_2).excluded = .no ∧
      ((e check_898ca07b41fa_2).primary "野生动物保护及相关活动" = .yes ∨ extensionFact check_898ca07b41fa_2 (e check_898ca07b41fa_2) = .yes) :=
  review_iff check_898ca07b41fa_2 e
example : tests check_898ca07b41fa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
