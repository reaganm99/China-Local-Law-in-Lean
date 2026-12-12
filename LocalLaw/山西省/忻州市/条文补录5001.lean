import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二条（节选）　本市行政区域内城镇的机动车停车场规划、建设、管理、使用、监督等活动适用本条例。
地域与主事项核对
-/
def check_e15bc0ea569d_2 : Rule := ⟨"本市行政区域内", "城镇的机动车停车场规划、建设、管理、使用、监督等活动", none⟩
theorem rule_e15bc0ea569d_2 (e : Evidence) :
    matched (review check_e15bc0ea569d_2 e) ↔ (e check_e15bc0ea569d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e15bc0ea569d_2).excluded = .no ∧
      ((e check_e15bc0ea569d_2).primary "城镇的机动车停车场规划、建设、管理、使用、监督等活动" = .yes ∨ extensionFact check_e15bc0ea569d_2 (e check_e15bc0ea569d_2) = .yes) :=
  review_iff check_e15bc0ea569d_2 e
example : tests check_e15bc0ea569d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二条（节选）　本市行政区域内节约用水及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_7661bf7ace8c_2 : Rule := ⟨"本市行政区域内", "节约用水", (some "及其监督管理")⟩
theorem rule_7661bf7ace8c_2 (e : Evidence) :
    matched (review check_7661bf7ace8c_2 e) ↔ (e check_7661bf7ace8c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7661bf7ace8c_2).excluded = .no ∧
      ((e check_7661bf7ace8c_2).primary "节约用水" = .yes ∨ extensionFact check_7661bf7ace8c_2 (e check_7661bf7ace8c_2) = .yes) :=
  review_iff check_7661bf7ace8c_2 e
example : tests check_7661bf7ace8c_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第二条（节选）　本市行政区域内黄酒的保护、发展及相关监督管理等活动适用本条例。
地域与主事项核对
-/
def check_c7661b942355_2 : Rule := ⟨"本市行政区域内", "黄酒的保护、发展及相关监督管理等活动", none⟩
theorem rule_c7661b942355_2 (e : Evidence) :
    matched (review check_c7661b942355_2 e) ↔ (e check_c7661b942355_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c7661b942355_2).excluded = .no ∧
      ((e check_c7661b942355_2).primary "黄酒的保护、发展及相关监督管理等活动" = .yes ∨ extensionFact check_c7661b942355_2 (e check_c7661b942355_2) = .yes) :=
  review_iff check_c7661b942355_2 e
example : tests check_c7661b942355_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
