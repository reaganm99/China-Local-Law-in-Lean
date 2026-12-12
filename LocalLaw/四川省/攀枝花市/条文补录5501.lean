import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十五条（节选）　安宁河流域县级以上地方人民政府自然资源主管部门应当依法定期组织开展耕地后备资源调查，掌握耕地后备资源潜力。
依法履行事项核对
-/
def check_bfeb50896226_15 : Rule := ⟨"", "安宁河流域县级以上地方人民政府自然资源主管部门", .duty, "定期组织开展耕地后备资源调查，掌握耕地后备资源潜力"⟩
theorem rule_bfeb50896226_15 (e : Evidence) :
    review check_bfeb50896226_15 e = .confirmed ↔ verified check_bfeb50896226_15 e :=
  verified_iff check_bfeb50896226_15 e
example : tests check_bfeb50896226_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
