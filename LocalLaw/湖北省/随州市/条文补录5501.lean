import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第九条（节选）　业主可以依法委托物业使用人行使业主权利，履行业主义务。
依法许可事项核对
-/
def check_9f9e3262f5df_9 : Rule := ⟨"", "业主", .permission, "委托物业使用人行使业主权利，履行业主义务"⟩
theorem rule_9f9e3262f5df_9 (e : Evidence) :
    review check_9f9e3262f5df_9 e = .confirmed ↔ verified check_9f9e3262f5df_9 e :=
  verified_iff check_9f9e3262f5df_9 e
example : tests check_9f9e3262f5df_9 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
