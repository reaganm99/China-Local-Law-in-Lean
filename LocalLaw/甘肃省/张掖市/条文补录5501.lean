import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十四条（节选）　林地上农田防护林的权属，由不动产登记机构依法办理首次登记、变更登记或者注销登记。
依法办理主体核对
-/
def check_2f7c55b5111f_14 : Rule := ⟨"林地上农田防护林的权属，", "不动产登记机构", .assigned, "办理首次登记、变更登记或者注销登记"⟩
theorem rule_2f7c55b5111f_14 (e : Evidence) :
    review check_2f7c55b5111f_14 e = .confirmed ↔ verified check_2f7c55b5111f_14 e :=
  verified_iff check_2f7c55b5111f_14 e
example : tests check_2f7c55b5111f_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十九条（节选）　本市行政区域内严禁生产、改装、拼装或销售不符合国家强制性标准的电动车，违反规定的，由市场监督管理部门依法处理。
依法办理主体核对
-/
def check_36941edfa4e5_39 : Rule := ⟨"本市行政区域内严禁生产、改装、拼装或销售不符合国家强制性标准的电动车，违反规定的，", "市场监督管理部门", .assigned, "处理"⟩
theorem rule_36941edfa4e5_39 (e : Evidence) :
    review check_36941edfa4e5_39 e = .confirmed ↔ verified check_36941edfa4e5_39 e :=
  verified_iff check_36941edfa4e5_39 e
example : tests check_36941edfa4e5_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
