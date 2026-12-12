import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第二条（节选）　在本市行政区域内从事城镇供热规划、设计、建设、经营、使用及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_62d4cfe243e5_2 : Rule := ⟨"本市行政区域内", "从事城镇供热规划、设计、建设、经营、使用", (some "及相关管理活动")⟩
theorem rule_62d4cfe243e5_2 (e : Evidence) :
    matched (review check_62d4cfe243e5_2 e) ↔ (e check_62d4cfe243e5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_62d4cfe243e5_2).excluded = .no ∧
      ((e check_62d4cfe243e5_2).primary "从事城镇供热规划、设计、建设、经营、使用" = .yes ∨ extensionFact check_62d4cfe243e5_2 (e check_62d4cfe243e5_2) = .yes) :=
  review_iff check_62d4cfe243e5_2 e
example : tests check_62d4cfe243e5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第二条（节选）　本市行政区域内的城镇开发边界管理适用本条例。
地域与主事项核对
-/
def check_6b6085fcc2d8_2 : Rule := ⟨"本市行政区域内", "的城镇开发边界管理", none⟩
theorem rule_6b6085fcc2d8_2 (e : Evidence) :
    matched (review check_6b6085fcc2d8_2 e) ↔ (e check_6b6085fcc2d8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6b6085fcc2d8_2).excluded = .no ∧
      ((e check_6b6085fcc2d8_2).primary "的城镇开发边界管理" = .yes ∨ extensionFact check_6b6085fcc2d8_2 (e check_6b6085fcc2d8_2) = .yes) :=
  review_iff check_6b6085fcc2d8_2 e
example : tests check_6b6085fcc2d8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第二条（节选）　本条例适用于本市行政区域内永久基本农田的保护管理活动。
地域与主事项核对
-/
def check_e86f86c458f6_2 : Rule := ⟨"本市行政区域内", "永久基本农田的保护管理活动", none⟩
theorem rule_e86f86c458f6_2 (e : Evidence) :
    matched (review check_e86f86c458f6_2 e) ↔ (e check_e86f86c458f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e86f86c458f6_2).excluded = .no ∧
      ((e check_e86f86c458f6_2).primary "永久基本农田的保护管理活动" = .yes ∨ extensionFact check_e86f86c458f6_2 (e check_e86f86c458f6_2) = .yes) :=
  review_iff check_e86f86c458f6_2 e
example : tests check_e86f86c458f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第二条（节选）　本市行政区域内货物运输超限超载的治理适用本条例。
地域与主事项核对
-/
def check_9192bddd54e8_2 : Rule := ⟨"本市行政区域内", "货物运输超限超载的治理", none⟩
theorem rule_9192bddd54e8_2 (e : Evidence) :
    matched (review check_9192bddd54e8_2 e) ↔ (e check_9192bddd54e8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9192bddd54e8_2).excluded = .no ∧
      ((e check_9192bddd54e8_2).primary "货物运输超限超载的治理" = .yes ∨ extensionFact check_9192bddd54e8_2 (e check_9192bddd54e8_2) = .yes) :=
  review_iff check_9192bddd54e8_2 e
example : tests check_9192bddd54e8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第二条（节选）　本市行政区域内燃气的规划设计、工程建设、经营、使用、设施管护、安全保障以及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7ab5320e6888_2 : Rule := ⟨"本市行政区域内", "燃气的规划设计、工程建设、经营、使用、设施管护、安全保障", (some "以及相关管理活动")⟩
theorem rule_7ab5320e6888_2 (e : Evidence) :
    matched (review check_7ab5320e6888_2 e) ↔ (e check_7ab5320e6888_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7ab5320e6888_2).excluded = .no ∧
      ((e check_7ab5320e6888_2).primary "燃气的规划设计、工程建设、经营、使用、设施管护、安全保障" = .yes ∨ extensionFact check_7ab5320e6888_2 (e check_7ab5320e6888_2) = .yes) :=
  review_iff check_7ab5320e6888_2 e
example : tests check_7ab5320e6888_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第二条（节选）　本市行政区域内物业的使用、维护、服务及其相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_e2279b50fbf3_2 : Rule := ⟨"本市行政区域内", "物业的使用、维护、服务", (some "及其相关监督管理活动")⟩
theorem rule_e2279b50fbf3_2 (e : Evidence) :
    matched (review check_e2279b50fbf3_2 e) ↔ (e check_e2279b50fbf3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e2279b50fbf3_2).excluded = .no ∧
      ((e check_e2279b50fbf3_2).primary "物业的使用、维护、服务" = .yes ∨ extensionFact check_e2279b50fbf3_2 (e check_e2279b50fbf3_2) = .yes) :=
  review_iff check_e2279b50fbf3_2 e
example : tests check_e2279b50fbf3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第二条（节选）　本市行政区域内禁牧、休牧活动适用本条例。
地域与主事项核对
-/
def check_c10702ffd8f8_2 : Rule := ⟨"本市行政区域内", "禁牧、休牧活动", none⟩
theorem rule_c10702ffd8f8_2 (e : Evidence) :
    matched (review check_c10702ffd8f8_2 e) ↔ (e check_c10702ffd8f8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c10702ffd8f8_2).excluded = .no ∧
      ((e check_c10702ffd8f8_2).primary "禁牧、休牧活动" = .yes ∨ extensionFact check_c10702ffd8f8_2 (e check_c10702ffd8f8_2) = .yes) :=
  review_iff check_c10702ffd8f8_2 e
example : tests check_c10702ffd8f8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
