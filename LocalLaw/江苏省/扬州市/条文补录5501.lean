import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十九条（节选）　对保护范围和建设控制地带内已有的不符合规划要求、危及大运河物质文化遗产安全或者污染其环境的建（构）筑物和设施，市、县（市、区）人民政府应当依法限期治理。
依法履行事项核对
-/
def check_cf5176a3d232_19 : Rule := ⟨"对保护范围和建设控制地带内已有的不符合规划要求、危及大运河物质文化遗产安全或者污染其环境的建（构）筑物和设施，", "市、县（市、区）人民政府", .duty, "限期治理"⟩
theorem rule_cf5176a3d232_19 (e : Evidence) :
    review check_cf5176a3d232_19 e = .confirmed ↔ verified check_cf5176a3d232_19 e :=
  verified_iff check_cf5176a3d232_19 e
example : tests check_cf5176a3d232_19 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十一条（节选）　对破坏大运河文化遗产、违反国家规定污染大运河生态环境等损害国家利益或者社会公共利益的行为，国家规定的机关和法律规定的组织可以依法提起公益诉讼。
依法许可事项核对
-/
def check_cf5176a3d232_41 : Rule := ⟨"对破坏大运河文化遗产、违反国家规定污染大运河生态环境等损害国家利益或者社会公共利益的行为，", "国家规定的机关和法律规定的组织", .permission, "提起公益诉讼"⟩
theorem rule_cf5176a3d232_41 (e : Evidence) :
    review check_cf5176a3d232_41 e = .confirmed ↔ verified check_cf5176a3d232_41 e :=
  verified_iff check_cf5176a3d232_41 e
example : tests check_cf5176a3d232_41 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
