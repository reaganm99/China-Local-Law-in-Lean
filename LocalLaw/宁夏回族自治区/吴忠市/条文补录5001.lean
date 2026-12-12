import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第二条（节选）　本条例适用于本市行政区域内清水河流域协同保护及其监督管理活动。
地域和管理活动扩展核对
-/
def check_53c37b4b4f46_2 : Rule := ⟨"本市行政区域内", "清水河流域协同保护", (some "及其监督管理活动")⟩
theorem rule_53c37b4b4f46_2 (e : Evidence) :
    matched (review check_53c37b4b4f46_2 e) ↔ (e check_53c37b4b4f46_2).withinArea "本市行政区域内" = .yes ∧
      (e check_53c37b4b4f46_2).excluded = .no ∧
      ((e check_53c37b4b4f46_2).primary "清水河流域协同保护" = .yes ∨ extensionFact check_53c37b4b4f46_2 (e check_53c37b4b4f46_2) = .yes) :=
  review_iff check_53c37b4b4f46_2 e
example : tests check_53c37b4b4f46_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二条（节选）　本市行政区域内红色文化遗址的保护、利用及其管理，适用本条例。
地域和管理活动扩展核对
-/
def check_7dbe70dc532a_2 : Rule := ⟨"本市行政区域内", "红色文化遗址的保护、利用", (some "及其管理")⟩
theorem rule_7dbe70dc532a_2 (e : Evidence) :
    matched (review check_7dbe70dc532a_2 e) ↔ (e check_7dbe70dc532a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7dbe70dc532a_2).excluded = .no ∧
      ((e check_7dbe70dc532a_2).primary "红色文化遗址的保护、利用" = .yes ∨ extensionFact check_7dbe70dc532a_2 (e check_7dbe70dc532a_2) = .yes) :=
  review_iff check_7dbe70dc532a_2 e
example : tests check_7dbe70dc532a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
