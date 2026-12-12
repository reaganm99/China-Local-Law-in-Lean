import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二条（节选）　本市行政区域内居民住宅区的消防安全管理适用本条例。
地域与主事项核对
-/
def check_15495d608bd7_2 : Rule := ⟨"本市行政区域内", "居民住宅区的消防安全管理", none⟩
theorem rule_15495d608bd7_2 (e : Evidence) :
    matched (review check_15495d608bd7_2 e) ↔ (e check_15495d608bd7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_15495d608bd7_2).excluded = .no ∧
      ((e check_15495d608bd7_2).primary "居民住宅区的消防安全管理" = .yes ∨ extensionFact check_15495d608bd7_2 (e check_15495d608bd7_2) = .yes) :=
  review_iff check_15495d608bd7_2 e
example : tests check_15495d608bd7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二条（节选）　本市行政区域内政务服务适用本条例。
地域与主事项核对
-/
def check_6e673c210492_2 : Rule := ⟨"本市行政区域内", "政务服务", none⟩
theorem rule_6e673c210492_2 (e : Evidence) :
    matched (review check_6e673c210492_2 e) ↔ (e check_6e673c210492_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6e673c210492_2).excluded = .no ∧
      ((e check_6e673c210492_2).primary "政务服务" = .yes ∨ extensionFact check_6e673c210492_2 (e check_6e673c210492_2) = .yes) :=
  review_iff check_6e673c210492_2 e
example : tests check_6e673c210492_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二条（节选）　本条例适用于本市行政区域内新建、改扩建和已建生产矿山的绿色矿山建设和管理。
地域和管理活动扩展核对
-/
def check_4a2dd4f781f3_2 : Rule := ⟨"本市行政区域内", "新建、改扩建和已建生产矿山的绿色矿山建设", (some "和管理")⟩
theorem rule_4a2dd4f781f3_2 (e : Evidence) :
    matched (review check_4a2dd4f781f3_2 e) ↔ (e check_4a2dd4f781f3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4a2dd4f781f3_2).excluded = .no ∧
      ((e check_4a2dd4f781f3_2).primary "新建、改扩建和已建生产矿山的绿色矿山建设" = .yes ∨ extensionFact check_4a2dd4f781f3_2 (e check_4a2dd4f781f3_2) = .yes) :=
  review_iff check_4a2dd4f781f3_2 e
example : tests check_4a2dd4f781f3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二条（节选）　本市行政区域内黄河河道的保护、治理、利用及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_149fc2916d13_2 : Rule := ⟨"本市行政区域内", "黄河河道的保护、治理、利用", (some "及其监督管理活动")⟩
theorem rule_149fc2916d13_2 (e : Evidence) :
    matched (review check_149fc2916d13_2 e) ↔ (e check_149fc2916d13_2).withinArea "本市行政区域内" = .yes ∧
      (e check_149fc2916d13_2).excluded = .no ∧
      ((e check_149fc2916d13_2).primary "黄河河道的保护、治理、利用" = .yes ∨ extensionFact check_149fc2916d13_2 (e check_149fc2916d13_2) = .yes) :=
  review_iff check_149fc2916d13_2 e
example : tests check_149fc2916d13_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
