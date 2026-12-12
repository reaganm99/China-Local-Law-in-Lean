import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十一条（节选）　品清湖沿岸已建成的不符合详细规划的建筑物、构筑物和设施，严重影响品清湖生态环境保护，无法采取有效措施消除影响的，由市人民政府依法予以征收并给予补偿；
依法办理主体核对
-/
def check_413127287423_11 : Rule := ⟨"品清湖沿岸已建成的不符合详细规划的建筑物、构筑物和设施，严重影响品清湖生态环境保护，无法采取有效措施消除影响的，", "市人民政府", .assigned, "予以征收并给予补偿"⟩
theorem rule_413127287423_11 (e : Evidence) :
    review check_413127287423_11 e = .confirmed ↔ verified check_413127287423_11 e :=
  verified_iff check_413127287423_11 e
example : tests check_413127287423_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
