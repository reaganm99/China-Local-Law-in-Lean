import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第二条（节选）　本条例适用于本市行政区域内不可降解一次性塑料制品的污染防治和监督管理等。
地域与主事项核对
-/
def check_d798d109d404_2 : Rule := ⟨"本市行政区域内", "不可降解一次性塑料制品的污染防治和监督管理等", none⟩
theorem rule_d798d109d404_2 (e : Evidence) :
    matched (review check_d798d109d404_2 e) ↔ (e check_d798d109d404_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d798d109d404_2).excluded = .no ∧
      ((e check_d798d109d404_2).primary "不可降解一次性塑料制品的污染防治和监督管理等" = .yes ∨ extensionFact check_d798d109d404_2 (e check_d798d109d404_2) = .yes) :=
  review_iff check_d798d109d404_2 e
example : tests check_d798d109d404_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二条（节选）　本市行政区域内卫河流域的水生态保护、水资源利用、水灾害防治、水文化传承及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_ade3587b5d82_2 : Rule := ⟨"本市行政区域内", "卫河流域的水生态保护、水资源利用、水灾害防治、水文化传承及其监督管理等活动", none⟩
theorem rule_ade3587b5d82_2 (e : Evidence) :
    matched (review check_ade3587b5d82_2 e) ↔ (e check_ade3587b5d82_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ade3587b5d82_2).excluded = .no ∧
      ((e check_ade3587b5d82_2).primary "卫河流域的水生态保护、水资源利用、水灾害防治、水文化传承及其监督管理等活动" = .yes ∨ extensionFact check_ade3587b5d82_2 (e check_ade3587b5d82_2) = .yes) :=
  review_iff check_ade3587b5d82_2 e
example : tests check_ade3587b5d82_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第二条（节选）　本市行政区域内城乡供水及其相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_076c07539ec0_2 : Rule := ⟨"本市行政区域内", "城乡供水", (some "及其相关监督管理活动")⟩
theorem rule_076c07539ec0_2 (e : Evidence) :
    matched (review check_076c07539ec0_2 e) ↔ (e check_076c07539ec0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_076c07539ec0_2).excluded = .no ∧
      ((e check_076c07539ec0_2).primary "城乡供水" = .yes ∨ extensionFact check_076c07539ec0_2 (e check_076c07539ec0_2) = .yes) :=
  review_iff check_076c07539ec0_2 e
example : tests check_076c07539ec0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_2a5cc839d0b2_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_2a5cc839d0b2_2 (e : Evidence) :
    matched (review check_2a5cc839d0b2_2 e) ↔ (e check_2a5cc839d0b2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2a5cc839d0b2_2).excluded = .no ∧
      ((e check_2a5cc839d0b2_2).primary "的大气污染防治" = .yes ∨ extensionFact check_2a5cc839d0b2_2 (e check_2a5cc839d0b2_2) = .yes) :=
  review_iff check_2a5cc839d0b2_2 e
example : tests check_2a5cc839d0b2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二条（节选）　本市行政区域内文明行为促进及其相关工作，适用本条例。
地域与主事项核对
-/
def check_1c24497c05ff_2 : Rule := ⟨"本市行政区域内", "文明行为促进及其相关工作", none⟩
theorem rule_1c24497c05ff_2 (e : Evidence) :
    matched (review check_1c24497c05ff_2 e) ↔ (e check_1c24497c05ff_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1c24497c05ff_2).excluded = .no ∧
      ((e check_1c24497c05ff_2).primary "文明行为促进及其相关工作" = .yes ∨ extensionFact check_1c24497c05ff_2 (e check_1c24497c05ff_2) = .yes) :=
  review_iff check_1c24497c05ff_2 e
example : tests check_1c24497c05ff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
