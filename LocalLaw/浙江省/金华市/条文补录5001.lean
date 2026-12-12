import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第二条（节选）　本市行政区域内农村生活垃圾的分类投放、收集、运输、处理及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_d597e9f794cd_2 : Rule := ⟨"本市行政区域内", "农村生活垃圾的分类投放、收集、运输、处理", (some "及其监督管理活动")⟩
theorem rule_d597e9f794cd_2 (e : Evidence) :
    matched (review check_d597e9f794cd_2 e) ↔ (e check_d597e9f794cd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d597e9f794cd_2).excluded = .no ∧
      ((e check_d597e9f794cd_2).primary "农村生活垃圾的分类投放、收集、运输、处理" = .yes ∨ extensionFact check_d597e9f794cd_2 (e check_d597e9f794cd_2) = .yes) :=
  review_iff check_d597e9f794cd_2 e
example : tests check_d597e9f794cd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第二条（节选）　本规定适用于本市行政区域内城市建成区的市容和环境卫生的管理。
地域与主事项核对
-/
def check_51bfe6fd98bd_2 : Rule := ⟨"本市行政区域内", "城市建成区的市容和环境卫生的管理", none⟩
theorem rule_51bfe6fd98bd_2 (e : Evidence) :
    matched (review check_51bfe6fd98bd_2 e) ↔ (e check_51bfe6fd98bd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_51bfe6fd98bd_2).excluded = .no ∧
      ((e check_51bfe6fd98bd_2).primary "城市建成区的市容和环境卫生的管理" = .yes ∨ extensionFact check_51bfe6fd98bd_2 (e check_51bfe6fd98bd_2) = .yes) :=
  review_iff check_51bfe6fd98bd_2 e
example : tests check_51bfe6fd98bd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第二条（节选）　本市行政区域内红色资源的认定、保护、传承、利用等活动，适用本条例。
地域与主事项核对
-/
def check_c75a32c3a4b7_2 : Rule := ⟨"本市行政区域内", "红色资源的认定、保护、传承、利用等活动", none⟩
theorem rule_c75a32c3a4b7_2 (e : Evidence) :
    matched (review check_c75a32c3a4b7_2 e) ↔ (e check_c75a32c3a4b7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c75a32c3a4b7_2).excluded = .no ∧
      ((e check_c75a32c3a4b7_2).primary "红色资源的认定、保护、传承、利用等活动" = .yes ∨ extensionFact check_c75a32c3a4b7_2 (e check_c75a32c3a4b7_2) = .yes) :=
  review_iff check_c75a32c3a4b7_2 e
example : tests check_c75a32c3a4b7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
