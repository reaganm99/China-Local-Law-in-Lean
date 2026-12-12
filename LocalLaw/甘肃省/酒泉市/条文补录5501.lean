import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十六条（节选）　林地上农田防护林的权属，由不动产登记机构依法办理首次登记、变更登记或者注销登记。
依法办理主体核对
-/
def check_e13c6e9a5fe4_16 : Rule := ⟨"林地上农田防护林的权属，", "不动产登记机构", .assigned, "办理首次登记、变更登记或者注销登记"⟩
theorem rule_e13c6e9a5fe4_16 (e : Evidence) :
    review check_e13c6e9a5fe4_16 e = .confirmed ↔ verified check_e13c6e9a5fe4_16 e :=
  verified_iff check_e13c6e9a5fe4_16 e
example : tests check_e13c6e9a5fe4_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
