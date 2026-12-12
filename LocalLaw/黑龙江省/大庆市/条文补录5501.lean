import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十八条（节选）　业主共有的住宅小区停车场的使用、管理等事项，由业主依法共同决定。
依法办理主体核对
-/
def check_ca3aba27e2bb_38 : Rule := ⟨"业主共有的住宅小区停车场的使用、管理等事项，", "业主", .assigned, "共同决定"⟩
theorem rule_ca3aba27e2bb_38 (e : Evidence) :
    review check_ca3aba27e2bb_38 e = .confirmed ↔ verified check_ca3aba27e2bb_38 e :=
  verified_iff check_ca3aba27e2bb_38 e
example : tests check_ca3aba27e2bb_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
