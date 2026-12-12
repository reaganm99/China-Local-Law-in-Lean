import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十七条（节选）　经核查符合批准条件的，由乡（镇）人民政府依法办理规划许可、用地审批手续；
依法办理主体核对
-/
def check_200235256754_17 : Rule := ⟨"经核查符合批准条件的，", "乡（镇）人民政府", .assigned, "办理规划许可、用地审批手续"⟩
theorem rule_200235256754_17 (e : Evidence) :
    review check_200235256754_17 e = .confirmed ↔ verified check_200235256754_17 e :=
  verified_iff check_200235256754_17 e
example : tests check_200235256754_17 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
