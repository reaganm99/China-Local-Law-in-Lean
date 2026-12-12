import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十条（节选）　市、有关旗区人民政府自然资源部门应当依法保障阿尔巴斯绒山羊保种场、养殖场、饲料间、兽医室以及相关场所用地合理需求。
依法履行事项核对
-/
def check_64b1d751ff19_20 : Rule := ⟨"", "市、有关旗区人民政府自然资源部门", .duty, "保障阿尔巴斯绒山羊保种场、养殖场、饲料间、兽医室以及相关场所用地合理需求"⟩
theorem rule_64b1d751ff19_20 (e : Evidence) :
    review check_64b1d751ff19_20 e = .confirmed ↔ verified check_64b1d751ff19_20 e :=
  verified_iff check_64b1d751ff19_20 e
example : tests check_64b1d751ff19_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
