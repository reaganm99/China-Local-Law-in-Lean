import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二条（节选）　本条例适用于本市行政区域内城市及实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_08bf0beaa2b4_2 : Rule := ⟨"本市行政区域内", "城市及实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_08bf0beaa2b4_2 (e : Evidence) :
    matched (review check_08bf0beaa2b4_2 e) ↔ (e check_08bf0beaa2b4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_08bf0beaa2b4_2).excluded = .no ∧
      ((e check_08bf0beaa2b4_2).primary "城市及实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_08bf0beaa2b4_2 (e check_08bf0beaa2b4_2) = .yes) :=
  review_iff check_08bf0beaa2b4_2 e
example : tests check_08bf0beaa2b4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二条（节选）　本市行政区域内的城镇住宅物业的管理活动及其物业监督管理,适用本条例。
地域与主事项核对
-/
def check_cde8c0d8a177_2 : Rule := ⟨"本市行政区域内", "的城镇住宅物业的管理活动及其物业监督管理,", none⟩
theorem rule_cde8c0d8a177_2 (e : Evidence) :
    matched (review check_cde8c0d8a177_2 e) ↔ (e check_cde8c0d8a177_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cde8c0d8a177_2).excluded = .no ∧
      ((e check_cde8c0d8a177_2).primary "的城镇住宅物业的管理活动及其物业监督管理," = .yes ∨ extensionFact check_cde8c0d8a177_2 (e check_cde8c0d8a177_2) = .yes) :=
  review_iff check_cde8c0d8a177_2 e
example : tests check_cde8c0d8a177_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第二条（节选）　本条例适用于本市行政区域内的农村村容村貌建设与管理活动。
地域与主事项核对
-/
def check_463ffca66613_2 : Rule := ⟨"本市行政区域内", "的农村村容村貌建设与管理活动", none⟩
theorem rule_463ffca66613_2 (e : Evidence) :
    matched (review check_463ffca66613_2 e) ↔ (e check_463ffca66613_2).withinArea "本市行政区域内" = .yes ∧
      (e check_463ffca66613_2).excluded = .no ∧
      ((e check_463ffca66613_2).primary "的农村村容村貌建设与管理活动" = .yes ∨ extensionFact check_463ffca66613_2 (e check_463ffca66613_2) = .yes) :=
  review_iff check_463ffca66613_2 e
example : tests check_463ffca66613_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
