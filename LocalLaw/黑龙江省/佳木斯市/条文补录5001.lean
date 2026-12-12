import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第二条（节选）　本条例适用于本市行政区域内嘟噜河流域湿地保护、利用、修复及相关管理活动。
地域和管理活动扩展核对
-/
def check_238ce48a37bd_2 : Rule := ⟨"本市行政区域内", "嘟噜河流域湿地保护、利用、修复", (some "及相关管理活动")⟩
theorem rule_238ce48a37bd_2 (e : Evidence) :
    matched (review check_238ce48a37bd_2 e) ↔ (e check_238ce48a37bd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_238ce48a37bd_2).excluded = .no ∧
      ((e check_238ce48a37bd_2).primary "嘟噜河流域湿地保护、利用、修复" = .yes ∨ extensionFact check_238ce48a37bd_2 (e check_238ce48a37bd_2) = .yes) :=
  review_iff check_238ce48a37bd_2 e
example : tests check_238ce48a37bd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二条（节选）　本市行政区域内的城市、镇以及其他实行城市化管理的区域的市容和环境卫生管理活动适用本条例。
地域与主事项核对
-/
def check_a084b2183d8e_2 : Rule := ⟨"本市行政区域内", "的城市、镇以及其他实行城市化管理的区域的市容和环境卫生管理活动", none⟩
theorem rule_a084b2183d8e_2 (e : Evidence) :
    matched (review check_a084b2183d8e_2 e) ↔ (e check_a084b2183d8e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a084b2183d8e_2).excluded = .no ∧
      ((e check_a084b2183d8e_2).primary "的城市、镇以及其他实行城市化管理的区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_a084b2183d8e_2 (e check_a084b2183d8e_2) = .yes) :=
  review_iff check_a084b2183d8e_2 e
example : tests check_a084b2183d8e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二条（节选）　本市行政区域内城市建成区及政府确定的实施城市化管理区域机动车停车设施的规划、建设、使用和机动车停车管理服务及其相关活动适用本条例。
地域与主事项核对
-/
def check_8f469c6285a3_2 : Rule := ⟨"本市行政区域内", "城市建成区及政府确定的实施城市化管理区域机动车停车设施的规划、建设、使用和机动车停车管理服务及其相关活动", none⟩
theorem rule_8f469c6285a3_2 (e : Evidence) :
    matched (review check_8f469c6285a3_2 e) ↔ (e check_8f469c6285a3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8f469c6285a3_2).excluded = .no ∧
      ((e check_8f469c6285a3_2).primary "城市建成区及政府确定的实施城市化管理区域机动车停车设施的规划、建设、使用和机动车停车管理服务及其相关活动" = .yes ∨ extensionFact check_8f469c6285a3_2 (e check_8f469c6285a3_2) = .yes) :=
  review_iff check_8f469c6285a3_2 e
example : tests check_8f469c6285a3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第二条（节选）　本市行政区域内制造、销售、使用祭祀用品等活动适用本条例。
地域与主事项核对
-/
def check_7f0e6b209e7f_2 : Rule := ⟨"本市行政区域内", "制造、销售、使用祭祀用品等活动", none⟩
theorem rule_7f0e6b209e7f_2 (e : Evidence) :
    matched (review check_7f0e6b209e7f_2 e) ↔ (e check_7f0e6b209e7f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7f0e6b209e7f_2).excluded = .no ∧
      ((e check_7f0e6b209e7f_2).primary "制造、销售、使用祭祀用品等活动" = .yes ∨ extensionFact check_7f0e6b209e7f_2 (e check_7f0e6b209e7f_2) = .yes) :=
  review_iff check_7f0e6b209e7f_2 e
example : tests check_7f0e6b209e7f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二条（节选）　本市行政区域内物业管理及相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_1e496df3e292_2 : Rule := ⟨"本市行政区域内", "物业管理", (some "及相关监督管理活动")⟩
theorem rule_1e496df3e292_2 (e : Evidence) :
    matched (review check_1e496df3e292_2 e) ↔ (e check_1e496df3e292_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1e496df3e292_2).excluded = .no ∧
      ((e check_1e496df3e292_2).primary "物业管理" = .yes ∨ extensionFact check_1e496df3e292_2 (e check_1e496df3e292_2) = .yes) :=
  review_iff check_1e496df3e292_2 e
example : tests check_1e496df3e292_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二条（节选）　本市行政区域内红色文化资源的调查认定、保护管理、传承利用等活动，适用本条例。
地域与主事项核对
-/
def check_1215724c5a0a_2 : Rule := ⟨"本市行政区域内", "红色文化资源的调查认定、保护管理、传承利用等活动", none⟩
theorem rule_1215724c5a0a_2 (e : Evidence) :
    matched (review check_1215724c5a0a_2 e) ↔ (e check_1215724c5a0a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1215724c5a0a_2).excluded = .no ∧
      ((e check_1215724c5a0a_2).primary "红色文化资源的调查认定、保护管理、传承利用等活动" = .yes ∨ extensionFact check_1215724c5a0a_2 (e check_1215724c5a0a_2) = .yes) :=
  review_iff check_1215724c5a0a_2 e
example : tests check_1215724c5a0a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
