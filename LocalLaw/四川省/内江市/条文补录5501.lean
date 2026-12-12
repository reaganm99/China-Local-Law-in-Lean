import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第二十一条（节选）　城市园林绿化相关职能部门公职人员和有关人员玩忽职守、滥用职权、徇私舞弊的，由有关部门对责任人依法给予处理。
依法办理主体核对
-/
def check_01d02694f337_21 : Rule := ⟨"城市园林绿化相关职能部门公职人员和有关人员玩忽职守、滥用职权、徇私舞弊的，", "有关部门对责任人", .assigned, "给予处理"⟩
theorem rule_01d02694f337_21 (e : Evidence) :
    review check_01d02694f337_21 e = .confirmed ↔ verified check_01d02694f337_21 e :=
  verified_iff check_01d02694f337_21 e
example : tests check_01d02694f337_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
