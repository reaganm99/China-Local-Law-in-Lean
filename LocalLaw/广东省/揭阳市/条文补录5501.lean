import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第二十三条（节选）　业主委员会委员、候补委员由业主大会会议依法选举产生。
依法办理主体核对
-/
def check_a0526a89e243_23 : Rule := ⟨"业主委员会委员、候补委员", "业主大会会议", .assigned, "选举产生"⟩
theorem rule_a0526a89e243_23 (e : Evidence) :
    review check_a0526a89e243_23 e = .confirmed ↔ verified check_a0526a89e243_23 e :=
  verified_iff check_a0526a89e243_23 e
example : tests check_a0526a89e243_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
