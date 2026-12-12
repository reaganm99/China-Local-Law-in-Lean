import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二条（节选）　本市行政区域内的城市管理行政综合执法适用本条例。
地域与主事项核对
-/
def check_bc659efdb77f_2 : Rule := ⟨"本市行政区域内", "的城市管理行政综合执法", none⟩
theorem rule_bc659efdb77f_2 (e : Evidence) :
    matched (review check_bc659efdb77f_2 e) ↔ (e check_bc659efdb77f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bc659efdb77f_2).excluded = .no ∧
      ((e check_bc659efdb77f_2).primary "的城市管理行政综合执法" = .yes ∨ extensionFact check_bc659efdb77f_2 (e check_bc659efdb77f_2) = .yes) :=
  review_iff check_bc659efdb77f_2 e
example : tests check_bc659efdb77f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第二条（节选）　本市行政区域内使用的机动车和非道路移动机械排气污染防治适用本条例。
地域与主事项核对
-/
def check_bb0aee8de5a2_2 : Rule := ⟨"本市行政区域内", "使用的机动车和非道路移动机械排气污染防治", none⟩
theorem rule_bb0aee8de5a2_2 (e : Evidence) :
    matched (review check_bb0aee8de5a2_2 e) ↔ (e check_bb0aee8de5a2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bb0aee8de5a2_2).excluded = .no ∧
      ((e check_bb0aee8de5a2_2).primary "使用的机动车和非道路移动机械排气污染防治" = .yes ∨ extensionFact check_bb0aee8de5a2_2 (e check_bb0aee8de5a2_2) = .yes) :=
  review_iff check_bb0aee8de5a2_2 e
example : tests check_bb0aee8de5a2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第二条（节选）　本市行政区域内突发公共卫生事件应急工作适用本条例。
地域与主事项核对
-/
def check_69ddfbab9c65_2 : Rule := ⟨"本市行政区域内", "突发公共卫生事件应急工作", none⟩
theorem rule_69ddfbab9c65_2 (e : Evidence) :
    matched (review check_69ddfbab9c65_2 e) ↔ (e check_69ddfbab9c65_2).withinArea "本市行政区域内" = .yes ∧
      (e check_69ddfbab9c65_2).excluded = .no ∧
      ((e check_69ddfbab9c65_2).primary "突发公共卫生事件应急工作" = .yes ∨ extensionFact check_69ddfbab9c65_2 (e check_69ddfbab9c65_2) = .yes) :=
  review_iff check_69ddfbab9c65_2 e
example : tests check_69ddfbab9c65_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
