import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第九条（节选）　海关、海事、边检等单位应当依法精简进出口环节审批事项和单证，优化口岸业务办理流程，促进跨境贸易便利化。
依法履行事项核对
-/
def check_8fb5e13079f6_9 : Rule := ⟨"", "海关、海事、边检等单位", .duty, "精简进出口环节审批事项和单证，优化口岸业务办理流程，促进跨境贸易便利化"⟩
theorem rule_8fb5e13079f6_9 (e : Evidence) :
    review check_8fb5e13079f6_9 e = .confirmed ↔ verified check_8fb5e13079f6_9 e :=
  verified_iff check_8fb5e13079f6_9 e
example : tests check_8fb5e13079f6_9 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第八条（节选）　对在全民阅读促进工作中做出显著成绩的公民、法人和其他组织，由市、县（市、区）人民政府依法给予表彰和奖励。
依法办理主体核对
-/
def check_0c6c2b6f14c4_8 : Rule := ⟨"对在全民阅读促进工作中做出显著成绩的公民、法人和其他组织，", "市、县（市、区）人民政府", .assigned, "给予表彰和奖励"⟩
theorem rule_0c6c2b6f14c4_8 (e : Evidence) :
    review check_0c6c2b6f14c4_8 e = .confirmed ↔ verified check_0c6c2b6f14c4_8 e :=
  verified_iff check_0c6c2b6f14c4_8 e
example : tests check_0c6c2b6f14c4_8 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
