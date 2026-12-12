import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第七条（节选）　建筑工程总承包以外的装饰装修企业资质，由市房产行政主管部门依法审批、核发资质证书。
依法办理主体核对
-/
def check_41179af19f2f_7 : Rule := ⟨"建筑工程总承包以外的装饰装修企业资质，", "市房产行政主管部门", .assigned, "审批、核发资质证书"⟩
theorem rule_41179af19f2f_7 (e : Evidence) :
    review check_41179af19f2f_7 e = .confirmed ↔ verified check_41179af19f2f_7 e :=
  verified_iff check_41179af19f2f_7 e
example : tests check_41179af19f2f_7 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
