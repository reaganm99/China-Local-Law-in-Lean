import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第四十条（节选）　市住房公积金管理中心违反财政法规的，由财政部门依法给予行政处罚。
依法办理主体核对
-/
def check_9910a0d76cfa_40 : Rule := ⟨"市住房公积金管理中心违反财政法规的，", "财政部门", .assigned, "给予行政处罚"⟩
theorem rule_9910a0d76cfa_40 (e : Evidence) :
    review check_9910a0d76cfa_40 e = .confirmed ↔ verified check_9910a0d76cfa_40 e :=
  verified_iff check_9910a0d76cfa_40 e
example : tests check_9910a0d76cfa_40 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十七条（节选）　农村自建房验收合格后，建房人可以依法向县级不动产登记机构申请办理不动产登记。
依法许可事项核对
-/
def check_76cfd516c917_37 : Rule := ⟨"农村自建房验收合格后，", "建房人", .permission, "向县级不动产登记机构申请办理不动产登记"⟩
theorem rule_76cfd516c917_37 (e : Evidence) :
    review check_76cfd516c917_37 e = .confirmed ↔ verified check_76cfd516c917_37 e :=
  verified_iff check_76cfd516c917_37 e
example : tests check_76cfd516c917_37 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十七条（节选）　违反本办法规定，在禁止区域内使用高排放非道路移动机械的，由生态环境主管部门依法予以处罚。
依法办理主体核对
-/
def check_6ba9e0822b7a_37 : Rule := ⟨"违反本办法规定，在禁止区域内使用高排放非道路移动机械的，", "生态环境主管部门", .assigned, "予以处罚"⟩
theorem rule_6ba9e0822b7a_37 (e : Evidence) :
    review check_6ba9e0822b7a_37 e = .confirmed ↔ verified check_6ba9e0822b7a_37 e :=
  verified_iff check_6ba9e0822b7a_37 e
example : tests check_6ba9e0822b7a_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十八条（节选）　违反本办法规定，从事非道路移动机械租赁的经营者，租赁或者外借超过大气污染物排放标准的非道路移动机械的，由生态环境主管部门依法予以处罚。
依法办理主体核对
-/
def check_6ba9e0822b7a_38 : Rule := ⟨"违反本办法规定，从事非道路移动机械租赁的经营者，租赁或者外借超过大气污染物排放标准的非道路移动机械的，", "生态环境主管部门", .assigned, "予以处罚"⟩
theorem rule_6ba9e0822b7a_38 (e : Evidence) :
    review check_6ba9e0822b7a_38 e = .confirmed ↔ verified check_6ba9e0822b7a_38 e :=
  verified_iff check_6ba9e0822b7a_38 e
example : tests check_6ba9e0822b7a_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第六十二条（节选）　业主、物业使用人违法搭建建（构）筑物的，由规划和自然资源部门依法予以处罚。
依法办理主体核对
-/
def check_a9475638fdb3_62 : Rule := ⟨"业主、物业使用人违法搭建建（构）筑物的，", "规划和自然资源部门", .assigned, "予以处罚"⟩
theorem rule_a9475638fdb3_62 (e : Evidence) :
    review check_a9475638fdb3_62 e = .confirmed ↔ verified check_a9475638fdb3_62 e :=
  verified_iff check_a9475638fdb3_62 e
example : tests check_a9475638fdb3_62 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
