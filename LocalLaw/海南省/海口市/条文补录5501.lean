import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十二条（节选）　市、区人民政府或者有关部门应当依法对在志愿服务事业发展中作出突出贡献的志愿者、志愿服务组织予以表彰、奖励。
依法履行事项核对
-/
def check_fd2b0c6a2d57_32 : Rule := ⟨"", "市、区人民政府或者有关部门", .duty, "对在志愿服务事业发展中作出突出贡献的志愿者、志愿服务组织予以表彰、奖励"⟩
theorem rule_fd2b0c6a2d57_32 (e : Evidence) :
    review check_fd2b0c6a2d57_32 e = .confirmed ↔ verified check_fd2b0c6a2d57_32 e :=
  verified_iff check_fd2b0c6a2d57_32 e
example : tests check_fd2b0c6a2d57_32 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第十条（节选）　市、区司法行政部门所属法律援助机构应当依法在同级人民法院、人民检察院、看守所等场所设立法律援助工作站并派驻值班律师，保障及时提供法律援助。
依法履行事项核对
-/
def check_bae2b395882f_10 : Rule := ⟨"", "市、区司法行政部门所属法律援助机构", .duty, "在同级人民法院、人民检察院、看守所等场所设立法律援助工作站并派驻值班律师，保障及时提供法律援助"⟩
theorem rule_bae2b395882f_10 (e : Evidence) :
    review check_bae2b395882f_10 e = .confirmed ↔ verified check_bae2b395882f_10 e :=
  verified_iff check_bae2b395882f_10 e
example : tests check_bae2b395882f_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
