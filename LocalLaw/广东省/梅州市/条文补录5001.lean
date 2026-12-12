import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区和其他实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_e4f9fb83b21e_2 : Rule := ⟨"本市行政区域内", "城市建成区和其他实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_e4f9fb83b21e_2 (e : Evidence) :
    matched (review check_e4f9fb83b21e_2 e) ↔ (e check_e4f9fb83b21e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e4f9fb83b21e_2).excluded = .no ∧
      ((e check_e4f9fb83b21e_2).primary "城市建成区和其他实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_e4f9fb83b21e_2 (e check_e4f9fb83b21e_2) = .yes) :=
  review_iff check_e4f9fb83b21e_2 e
example : tests check_e4f9fb83b21e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第二条（节选）　在本市行政区域内的河道采砂行为、河道管理范围内的河砂运输及其管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_bb723ed03acb_2 : Rule := ⟨"本市行政区域内", "的河道采砂行为、河道管理范围内的河砂运输", (some "及其管理活动")⟩
theorem rule_bb723ed03acb_2 (e : Evidence) :
    matched (review check_bb723ed03acb_2 e) ↔ (e check_bb723ed03acb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bb723ed03acb_2).excluded = .no ∧
      ((e check_bb723ed03acb_2).primary "的河道采砂行为、河道管理范围内的河砂运输" = .yes ∨ extensionFact check_bb723ed03acb_2 (e check_bb723ed03acb_2) = .yes) :=
  review_iff check_bb723ed03acb_2 e
example : tests check_bb723ed03acb_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
