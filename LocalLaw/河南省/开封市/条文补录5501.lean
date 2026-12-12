import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十八条（节选）　政府投资建设或者利用公共设施、政府未出让土地等设置的公共停车场和道路停车收费泊位，由市、区人民政府依法确定经营管理者，并遵守国有资产经营管理相关规定。
依法办理主体核对
-/
def check_222aa06450e5_28 : Rule := ⟨"政府投资建设或者利用公共设施、政府未出让土地等设置的公共停车场和道路停车收费泊位，", "市、区人民政府", .assigned, "确定经营管理者，并遵守国有资产经营管理相关规定"⟩
theorem rule_222aa06450e5_28 (e : Evidence) :
    review check_222aa06450e5_28 e = .confirmed ↔ verified check_222aa06450e5_28 e :=
  verified_iff check_222aa06450e5_28 e
example : tests check_222aa06450e5_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
