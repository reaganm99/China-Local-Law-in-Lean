import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二条（节选）　本市行政区域内仰韶文化遗址的保护、管理、研究和利用等活动，适用本条例。
地域与主事项核对
-/
def check_249386732b22_2 : Rule := ⟨"本市行政区域内", "仰韶文化遗址的保护、管理、研究和利用等活动", none⟩
theorem rule_249386732b22_2 (e : Evidence) :
    matched (review check_249386732b22_2 e) ↔ (e check_249386732b22_2).withinArea "本市行政区域内" = .yes ∧
      (e check_249386732b22_2).excluded = .no ∧
      ((e check_249386732b22_2).primary "仰韶文化遗址的保护、管理、研究和利用等活动" = .yes ∨ extensionFact check_249386732b22_2 (e check_249386732b22_2) = .yes) :=
  review_iff check_249386732b22_2 e
example : tests check_249386732b22_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二条（节选）　本市行政区域内古树名木的保护、管理、利用，适用本条例。
地域与主事项核对
-/
def check_14725648f1b8_2 : Rule := ⟨"本市行政区域内", "古树名木的保护、管理、利用", none⟩
theorem rule_14725648f1b8_2 (e : Evidence) :
    matched (review check_14725648f1b8_2 e) ↔ (e check_14725648f1b8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_14725648f1b8_2).excluded = .no ∧
      ((e check_14725648f1b8_2).primary "古树名木的保护、管理、利用" = .yes ∨ extensionFact check_14725648f1b8_2 (e check_14725648f1b8_2) = .yes) :=
  review_iff check_14725648f1b8_2 e
example : tests check_14725648f1b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_6706978b09b5_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_6706978b09b5_2 (e : Evidence) :
    matched (review check_6706978b09b5_2 e) ↔ (e check_6706978b09b5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6706978b09b5_2).excluded = .no ∧
      ((e check_6706978b09b5_2).primary "的大气污染防治" = .yes ∨ extensionFact check_6706978b09b5_2 (e check_6706978b09b5_2) = .yes) :=
  review_iff check_6706978b09b5_2 e
example : tests check_6706978b09b5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二条（节选）　本市行政区域内居家社区养老服务及其监督管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_5af196fa6a08_2 : Rule := ⟨"本市行政区域内", "居家社区养老服务", (some "及其监督管理工作")⟩
theorem rule_5af196fa6a08_2 (e : Evidence) :
    matched (review check_5af196fa6a08_2 e) ↔ (e check_5af196fa6a08_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5af196fa6a08_2).excluded = .no ∧
      ((e check_5af196fa6a08_2).primary "居家社区养老服务" = .yes ∨ extensionFact check_5af196fa6a08_2 (e check_5af196fa6a08_2) = .yes) :=
  review_iff check_5af196fa6a08_2 e
example : tests check_5af196fa6a08_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二条（节选）　本市行政区域内的山体规划、保护、管理等活动，适用本条例。
地域与主事项核对
-/
def check_1f33dbecf7bf_2 : Rule := ⟨"本市行政区域内", "的山体规划、保护、管理等活动", none⟩
theorem rule_1f33dbecf7bf_2 (e : Evidence) :
    matched (review check_1f33dbecf7bf_2 e) ↔ (e check_1f33dbecf7bf_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1f33dbecf7bf_2).excluded = .no ∧
      ((e check_1f33dbecf7bf_2).primary "的山体规划、保护、管理等活动" = .yes ∨ extensionFact check_1f33dbecf7bf_2 (e check_1f33dbecf7bf_2) = .yes) :=
  review_iff check_1f33dbecf7bf_2 e
example : tests check_1f33dbecf7bf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二条（节选）　本市行政区域内的文明行为促进及其相关工作适用本条例。
地域与主事项核对
-/
def check_dfe6c882ef56_2 : Rule := ⟨"本市行政区域内", "的文明行为促进及其相关工作", none⟩
theorem rule_dfe6c882ef56_2 (e : Evidence) :
    matched (review check_dfe6c882ef56_2 e) ↔ (e check_dfe6c882ef56_2).withinArea "本市行政区域内" = .yes ∧
      (e check_dfe6c882ef56_2).excluded = .no ∧
      ((e check_dfe6c882ef56_2).primary "的文明行为促进及其相关工作" = .yes ∨ extensionFact check_dfe6c882ef56_2 (e check_dfe6c882ef56_2) = .yes) :=
  review_iff check_dfe6c882ef56_2 e
example : tests check_dfe6c882ef56_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第三条（节选）　本条例适用于本市行政区域内白天鹅保护和白天鹅栖息地的规划、建设、保护、恢复及相关的管理活动。
地域和管理活动扩展核对
-/
def check_2667b19caf67_3 : Rule := ⟨"本市行政区域内", "白天鹅保护和白天鹅栖息地的规划、建设、保护、恢复", (some "及相关的管理活动")⟩
theorem rule_2667b19caf67_3 (e : Evidence) :
    matched (review check_2667b19caf67_3 e) ↔ (e check_2667b19caf67_3).withinArea "本市行政区域内" = .yes ∧
      (e check_2667b19caf67_3).excluded = .no ∧
      ((e check_2667b19caf67_3).primary "白天鹅保护和白天鹅栖息地的规划、建设、保护、恢复" = .yes ∨ extensionFact check_2667b19caf67_3 (e check_2667b19caf67_3) = .yes) :=
  review_iff check_2667b19caf67_3 e
example : tests check_2667b19caf67_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
