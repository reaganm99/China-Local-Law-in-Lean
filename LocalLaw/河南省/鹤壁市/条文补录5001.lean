import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第二条（节选）　本条例适用于本市行政区域内实行城市化管理区域公园的规划、建设、管理和服务。
地域与主事项核对
-/
def check_5c0c15245c16_2 : Rule := ⟨"本市行政区域内", "实行城市化管理区域公园的规划、建设、管理和服务", none⟩
theorem rule_5c0c15245c16_2 (e : Evidence) :
    matched (review check_5c0c15245c16_2 e) ↔ (e check_5c0c15245c16_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5c0c15245c16_2).excluded = .no ∧
      ((e check_5c0c15245c16_2).primary "实行城市化管理区域公园的规划、建设、管理和服务" = .yes ∨ extensionFact check_5c0c15245c16_2 (e check_5c0c15245c16_2) = .yes) :=
  review_iff check_5c0c15245c16_2 e
example : tests check_5c0c15245c16_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二条（节选）　本市行政区域内农村人居环境治理及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7695cffe7983_2 : Rule := ⟨"本市行政区域内", "农村人居环境治理", (some "及其监督管理活动")⟩
theorem rule_7695cffe7983_2 (e : Evidence) :
    matched (review check_7695cffe7983_2 e) ↔ (e check_7695cffe7983_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7695cffe7983_2).excluded = .no ∧
      ((e check_7695cffe7983_2).primary "农村人居环境治理" = .yes ∨ extensionFact check_7695cffe7983_2 (e check_7695cffe7983_2) = .yes) :=
  review_iff check_7695cffe7983_2 e
example : tests check_7695cffe7983_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二条（节选）　本条例适用于本市行政区域内地下水保护、利用和监督管理等活动。
地域与主事项核对
-/
def check_dbaa281283b3_2 : Rule := ⟨"本市行政区域内", "地下水保护、利用和监督管理等活动", none⟩
theorem rule_dbaa281283b3_2 (e : Evidence) :
    matched (review check_dbaa281283b3_2 e) ↔ (e check_dbaa281283b3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_dbaa281283b3_2).excluded = .no ∧
      ((e check_dbaa281283b3_2).primary "地下水保护、利用和监督管理等活动" = .yes ∨ extensionFact check_dbaa281283b3_2 (e check_dbaa281283b3_2) = .yes) :=
  review_iff check_dbaa281283b3_2 e
example : tests check_dbaa281283b3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二条（节选）　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_1b642e31db52_2 : Rule := ⟨"本市行政区域内", "大气污染防治", (some "及其监督管理活动")⟩
theorem rule_1b642e31db52_2 (e : Evidence) :
    matched (review check_1b642e31db52_2 e) ↔ (e check_1b642e31db52_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1b642e31db52_2).excluded = .no ∧
      ((e check_1b642e31db52_2).primary "大气污染防治" = .yes ∨ extensionFact check_1b642e31db52_2 (e check_1b642e31db52_2) = .yes) :=
  review_iff check_1b642e31db52_2 e
example : tests check_1b642e31db52_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作，适用本条例。
地域与主事项核对
-/
def check_7ba15b4c85b7_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_7ba15b4c85b7_2 (e : Evidence) :
    matched (review check_7ba15b4c85b7_2 e) ↔ (e check_7ba15b4c85b7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7ba15b4c85b7_2).excluded = .no ∧
      ((e check_7ba15b4c85b7_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_7ba15b4c85b7_2 (e check_7ba15b4c85b7_2) = .yes) :=
  review_iff check_7ba15b4c85b7_2 e
example : tests check_7ba15b4c85b7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第二条（节选）　本市行政区域内民营企业合法权益的保护，适用本条例。
地域与主事项核对
-/
def check_ca5b4197d59e_2 : Rule := ⟨"本市行政区域内", "民营企业合法权益的保护", none⟩
theorem rule_ca5b4197d59e_2 (e : Evidence) :
    matched (review check_ca5b4197d59e_2 e) ↔ (e check_ca5b4197d59e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ca5b4197d59e_2).excluded = .no ∧
      ((e check_ca5b4197d59e_2).primary "民营企业合法权益的保护" = .yes ∨ extensionFact check_ca5b4197d59e_2 (e check_ca5b4197d59e_2) = .yes) :=
  review_iff check_ca5b4197d59e_2 e
example : tests check_ca5b4197d59e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第二条（节选）　本市行政区域内电动自行车销售、登记、通行、停放、充电等相关管理活动，适用本条例。
地域与主事项核对
-/
def check_9360361b7127_2 : Rule := ⟨"本市行政区域内", "电动自行车销售、登记、通行、停放、充电等相关管理活动", none⟩
theorem rule_9360361b7127_2 (e : Evidence) :
    matched (review check_9360361b7127_2 e) ↔ (e check_9360361b7127_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9360361b7127_2).excluded = .no ∧
      ((e check_9360361b7127_2).primary "电动自行车销售、登记、通行、停放、充电等相关管理活动" = .yes ∨ extensionFact check_9360361b7127_2 (e check_9360361b7127_2) = .yes) :=
  review_iff check_9360361b7127_2 e
example : tests check_9360361b7127_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
