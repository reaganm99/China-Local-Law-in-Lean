import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作，适用本条例。
地域与主事项核对
-/
def check_e609d94b809c_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_e609d94b809c_2 (e : Evidence) :
    matched (review check_e609d94b809c_2 e) ↔ (e check_e609d94b809c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e609d94b809c_2).excluded = .no ∧
      ((e check_e609d94b809c_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_e609d94b809c_2 (e check_e609d94b809c_2) = .yes) :=
  review_iff check_e609d94b809c_2 e
example : tests check_e609d94b809c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第三条（节选）　本市行政区域内畜禽养殖专业户、养殖散户的养殖污染防治适用本条例。
地域与主事项核对
-/
def check_94e0c61a0ba0_3 : Rule := ⟨"本市行政区域内", "畜禽养殖专业户、养殖散户的养殖污染防治", none⟩
theorem rule_94e0c61a0ba0_3 (e : Evidence) :
    matched (review check_94e0c61a0ba0_3 e) ↔ (e check_94e0c61a0ba0_3).withinArea "本市行政区域内" = .yes ∧
      (e check_94e0c61a0ba0_3).excluded = .no ∧
      ((e check_94e0c61a0ba0_3).primary "畜禽养殖专业户、养殖散户的养殖污染防治" = .yes ∨ extensionFact check_94e0c61a0ba0_3 (e check_94e0c61a0ba0_3) = .yes) :=
  review_iff check_94e0c61a0ba0_3 e
example : tests check_94e0c61a0ba0_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
