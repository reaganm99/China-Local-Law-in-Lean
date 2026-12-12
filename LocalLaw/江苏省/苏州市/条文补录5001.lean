import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第二条（节选）　本市行政区域内住宅区物业管理及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_fe2ad679a073_2 : Rule := ⟨"本市行政区域内", "住宅区物业管理", (some "及其监督管理活动")⟩
theorem rule_fe2ad679a073_2 (e : Evidence) :
    matched (review check_fe2ad679a073_2 e) ↔ (e check_fe2ad679a073_2).withinArea "本市行政区域内" = .yes ∧
      (e check_fe2ad679a073_2).excluded = .no ∧
      ((e check_fe2ad679a073_2).primary "住宅区物业管理" = .yes ∨ extensionFact check_fe2ad679a073_2 (e check_fe2ad679a073_2) = .yes) :=
  review_iff check_fe2ad679a073_2 e
example : tests check_fe2ad679a073_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二条（节选）　本市行政区域内古村落的认定、规划、保护和利用适用本条例。
地域与主事项核对
-/
def check_4b4dd3722bfd_2 : Rule := ⟨"本市行政区域内", "古村落的认定、规划、保护和利用", none⟩
theorem rule_4b4dd3722bfd_2 (e : Evidence) :
    matched (review check_4b4dd3722bfd_2 e) ↔ (e check_4b4dd3722bfd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4b4dd3722bfd_2).excluded = .no ∧
      ((e check_4b4dd3722bfd_2).primary "古村落的认定、规划、保护和利用" = .yes ∨ extensionFact check_4b4dd3722bfd_2 (e check_4b4dd3722bfd_2) = .yes) :=
  review_iff check_4b4dd3722bfd_2 e
example : tests check_4b4dd3722bfd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二条（节选）　本市行政区域内的大运河文化保护传承利用及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_f080900bd144_2 : Rule := ⟨"本市行政区域内", "的大运河文化保护传承利用", (some "及其监督管理")⟩
theorem rule_f080900bd144_2 (e : Evidence) :
    matched (review check_f080900bd144_2 e) ↔ (e check_f080900bd144_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f080900bd144_2).excluded = .no ∧
      ((e check_f080900bd144_2).primary "的大运河文化保护传承利用" = .yes ∨ extensionFact check_f080900bd144_2 (e check_f080900bd144_2) = .yes) :=
  review_iff check_f080900bd144_2 e
example : tests check_f080900bd144_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二条（节选）　本市行政区域内智能车联网产业的发展、基础设施建设、推广应用、安全保障等相关活动适用本条例。
地域与主事项核对
-/
def check_e722230d3549_2 : Rule := ⟨"本市行政区域内", "智能车联网产业的发展、基础设施建设、推广应用、安全保障等相关活动", none⟩
theorem rule_e722230d3549_2 (e : Evidence) :
    matched (review check_e722230d3549_2 e) ↔ (e check_e722230d3549_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e722230d3549_2).excluded = .no ∧
      ((e check_e722230d3549_2).primary "智能车联网产业的发展、基础设施建设、推广应用、安全保障等相关活动" = .yes ∨ extensionFact check_e722230d3549_2 (e check_e722230d3549_2) = .yes) :=
  review_iff check_e722230d3549_2 e
example : tests check_e722230d3549_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二条（节选）　本市行政区域内生活垃圾的分类投放、收集、运输、处置及其相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_bf401be61809_2 : Rule := ⟨"本市行政区域内", "生活垃圾的分类投放、收集、运输、处置", (some "及其相关监督管理活动")⟩
theorem rule_bf401be61809_2 (e : Evidence) :
    matched (review check_bf401be61809_2 e) ↔ (e check_bf401be61809_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bf401be61809_2).excluded = .no ∧
      ((e check_bf401be61809_2).primary "生活垃圾的分类投放、收集、运输、处置" = .yes ∨ extensionFact check_bf401be61809_2 (e check_bf401be61809_2) = .yes) :=
  review_iff check_bf401be61809_2 e
example : tests check_bf401be61809_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二条（节选）　本市行政区域内知识产权保护、促进、服务以及相关活动，适用本条例。
地域与主事项核对
-/
def check_8b84fdd07b63_2 : Rule := ⟨"本市行政区域内", "知识产权保护、促进、服务以及相关活动", none⟩
theorem rule_8b84fdd07b63_2 (e : Evidence) :
    matched (review check_8b84fdd07b63_2 e) ↔ (e check_8b84fdd07b63_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8b84fdd07b63_2).excluded = .no ∧
      ((e check_8b84fdd07b63_2).primary "知识产权保护、促进、服务以及相关活动" = .yes ∨ extensionFact check_8b84fdd07b63_2 (e check_8b84fdd07b63_2) = .yes) :=
  review_iff check_8b84fdd07b63_2 e
example : tests check_8b84fdd07b63_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护适用本条例。
地域与主事项核对
-/
def check_188240b1d970_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护", none⟩
theorem rule_188240b1d970_2 (e : Evidence) :
    matched (review check_188240b1d970_2 e) ↔ (e check_188240b1d970_2).withinArea "本市行政区域内" = .yes ∧
      (e check_188240b1d970_2).excluded = .no ∧
      ((e check_188240b1d970_2).primary "非物质文化遗产的保护" = .yes ∨ extensionFact check_188240b1d970_2 (e check_188240b1d970_2) = .yes) :=
  review_iff check_188240b1d970_2 e
example : tests check_188240b1d970_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
