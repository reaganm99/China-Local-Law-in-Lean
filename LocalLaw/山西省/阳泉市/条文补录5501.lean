import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第三十二条（节选）　违反本办法规定，道路测试、示范应用、示范运营和商业化运营主体收集、采集、处理、利用相关信息的，由市人民政府数据主管部门依法予以处罚。
依法办理主体核对
-/
def check_682d85304e29_32 : Rule := ⟨"违反本办法规定，道路测试、示范应用、示范运营和商业化运营主体收集、采集、处理、利用相关信息的，", "市人民政府数据主管部门", .assigned, "予以处罚"⟩
theorem rule_682d85304e29_32 (e : Evidence) :
    review check_682d85304e29_32 e = .confirmed ↔ verified check_682d85304e29_32 e :=
  verified_iff check_682d85304e29_32 e
example : tests check_682d85304e29_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第三十三条（节选）　违反本办法规定，道路测试、示范应用、示范运营和商业化运营主体未取得道路运输经营资质，擅自从事道路运输经营活动的，由市人民政府交通运输主管部门依法予以处罚。
依法办理主体核对
-/
def check_682d85304e29_33 : Rule := ⟨"违反本办法规定，道路测试、示范应用、示范运营和商业化运营主体未取得道路运输经营资质，擅自从事道路运输经营活动的，", "市人民政府交通运输主管部门", .assigned, "予以处罚"⟩
theorem rule_682d85304e29_33 (e : Evidence) :
    review check_682d85304e29_33 e = .confirmed ↔ verified check_682d85304e29_33 e :=
  verified_iff check_682d85304e29_33 e
example : tests check_682d85304e29_33 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第四十六条（节选）　市区建成区之外的县（区）建成区范围，由县（区）人民政府依法划定并公布实施。
依法办理主体核对
-/
def check_aaa2613985c0_46 : Rule := ⟨"市区建成区之外的县（区）建成区范围，", "县（区）人民政府", .assigned, "划定并公布实施"⟩
theorem rule_aaa2613985c0_46 (e : Evidence) :
    review check_aaa2613985c0_46 e = .confirmed ↔ verified check_aaa2613985c0_46 e :=
  verified_iff check_aaa2613985c0_46 e
example : tests check_aaa2613985c0_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
