import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二条（节选）　本市行政区域内城区以及建制镇所在地市容和环境卫生管理活动适用本条例。
地域与主事项核对
-/
def check_70b5883bd33c_2 : Rule := ⟨"本市行政区域内", "城区以及建制镇所在地市容和环境卫生管理活动", none⟩
theorem rule_70b5883bd33c_2 (e : Evidence) :
    matched (review check_70b5883bd33c_2 e) ↔ (e check_70b5883bd33c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_70b5883bd33c_2).excluded = .no ∧
      ((e check_70b5883bd33c_2).primary "城区以及建制镇所在地市容和环境卫生管理活动" = .yes ∨ extensionFact check_70b5883bd33c_2 (e check_70b5883bd33c_2) = .yes) :=
  review_iff check_70b5883bd33c_2 e
example : tests check_70b5883bd33c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二条（节选）　本市行政区域内城区以及建制镇所在地生活垃圾分类投放、收集、运输、处理及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_640436e9e365_2 : Rule := ⟨"本市行政区域内", "城区以及建制镇所在地生活垃圾分类投放、收集、运输、处理", (some "及其监督管理活动")⟩
theorem rule_640436e9e365_2 (e : Evidence) :
    matched (review check_640436e9e365_2 e) ↔ (e check_640436e9e365_2).withinArea "本市行政区域内" = .yes ∧
      (e check_640436e9e365_2).excluded = .no ∧
      ((e check_640436e9e365_2).primary "城区以及建制镇所在地生活垃圾分类投放、收集、运输、处理" = .yes ∨ extensionFact check_640436e9e365_2 (e check_640436e9e365_2) = .yes) :=
  review_iff check_640436e9e365_2 e
example : tests check_640436e9e365_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
