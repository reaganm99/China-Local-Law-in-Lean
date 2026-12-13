import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二十四条（节选）　违反食品安全的，由市场监督管理部门依法予以查处；
依法办理主体核对
-/
def check_058ec2872ee9_24 : Rule := ⟨"违反食品安全的，", "市场监督管理部门", .assigned, "予以查处"⟩
theorem rule_058ec2872ee9_24 (e : Evidence) :
    review check_058ec2872ee9_24 e = .confirmed ↔ verified check_058ec2872ee9_24 e :=
  verified_iff check_058ec2872ee9_24 e
example : tests check_058ec2872ee9_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
