import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十九条（节选）　对于人民法院裁定批准重整计划或者裁定认可和解协议的破产企业，有关部门应当依法调整信用限制和惩戒措施。
依法履行事项核对
-/
def check_a219ed69cdee_29 : Rule := ⟨"对于人民法院裁定批准重整计划或者裁定认可和解协议的破产企业，", "有关部门", .duty, "调整信用限制和惩戒措施"⟩
theorem rule_a219ed69cdee_29 (e : Evidence) :
    review check_a219ed69cdee_29 e = .confirmed ↔ verified check_a219ed69cdee_29 e :=
  verified_iff check_a219ed69cdee_29 e
example : tests check_a219ed69cdee_29 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第四十条（节选）　供热企业的价格违法行为由市场监管部门依法查处。
依法办理主体核对
-/
def check_b895a1a5951d_40 : Rule := ⟨"供热企业的价格违法行为", "市场监管部门", .assigned, "查处"⟩
theorem rule_b895a1a5951d_40 (e : Evidence) :
    review check_b895a1a5951d_40 e = .confirmed ↔ verified check_b895a1a5951d_40 e :=
  verified_iff check_b895a1a5951d_40 e
example : tests check_b895a1a5951d_40 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第三十九条（节选）　业主大会、业主委员会应当依法履行职责。
依法履行事项核对
-/
def check_979647aa11db_39 : Rule := ⟨"", "业主大会、业主委员会", .duty, "履行职责"⟩
theorem rule_979647aa11db_39 (e : Evidence) :
    review check_979647aa11db_39 e = .confirmed ↔ verified check_979647aa11db_39 e :=
  verified_iff check_979647aa11db_39 e
example : tests check_979647aa11db_39 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十六条（节选）　城市快速路禁止通行的车辆由市、县（市）人民政府依法确定并公告。
依法办理主体核对
-/
def check_3b38080ff161_46 : Rule := ⟨"城市快速路禁止通行的车辆", "市、县（市）人民政府", .assigned, "确定并公告"⟩
theorem rule_3b38080ff161_46 (e : Evidence) :
    review check_3b38080ff161_46 e = .confirmed ↔ verified check_3b38080ff161_46 e :=
  verified_iff check_3b38080ff161_46 e
example : tests check_3b38080ff161_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
