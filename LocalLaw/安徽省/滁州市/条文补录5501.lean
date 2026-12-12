import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十六条（节选）　乡村旅游经营者应当依法完善安全保护设施设备、生产经营条件和安全指示标识等；
依法履行事项核对
-/
def check_6aea984817b4_26 : Rule := ⟨"", "乡村旅游经营者", .duty, "完善安全保护设施设备、生产经营条件和安全指示标识等"⟩
theorem rule_6aea984817b4_26 (e : Evidence) :
    review check_6aea984817b4_26 e = .confirmed ↔ verified check_6aea984817b4_26 e :=
  verified_iff check_6aea984817b4_26 e
example : tests check_6aea984817b4_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十一条（节选）　养老服务用房由所在地民政行政主管部门依法办理不动产权属转移登记并履行监管职责，确保养老服务用途。
依法办理主体核对
-/
def check_0b0baaf00115_11 : Rule := ⟨"养老服务用房", "所在地民政行政主管部门", .assigned, "办理不动产权属转移登记并履行监管职责，确保养老服务用途"⟩
theorem rule_0b0baaf00115_11 (e : Evidence) :
    review check_0b0baaf00115_11 e = .confirmed ↔ verified check_0b0baaf00115_11 e :=
  verified_iff check_0b0baaf00115_11 e
example : tests check_0b0baaf00115_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
