import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第七条（节选）　发现违法停车、擅自从事停车经营服务活动、擅自设置障碍物占用公共停车位等行为，单位或者个人可以依法向有关部门举报。
依法许可事项核对
-/
def check_ccd3b0747a7a_7 : Rule := ⟨"发现违法停车、擅自从事停车经营服务活动、擅自设置障碍物占用公共停车位等行为，", "单位或者个人", .permission, "向有关部门举报"⟩
theorem rule_ccd3b0747a7a_7 (e : Evidence) :
    review check_ccd3b0747a7a_7 e = .confirmed ↔ verified check_ccd3b0747a7a_7 e :=
  verified_iff check_ccd3b0747a7a_7 e
example : tests check_ccd3b0747a7a_7 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
