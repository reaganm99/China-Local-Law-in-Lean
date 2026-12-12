import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十五条（节选）　大会全体会议表决议案采用投票方式、举手方式或者其他方式，由主席团依法决定。
依法办理主体核对
-/
def check_f5f90def05f0_55 : Rule := ⟨"大会全体会议表决议案采用投票方式、举手方式或者其他方式，", "主席团", .assigned, "决定"⟩
theorem rule_f5f90def05f0_55 (e : Evidence) :
    review check_f5f90def05f0_55 e = .confirmed ↔ verified check_f5f90def05f0_55 e :=
  verified_iff check_f5f90def05f0_55 e
example : tests check_f5f90def05f0_55 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十条（节选）　举办者投入民办学校的资产、受赠的财产、办学增值收益以及国家投入的资产，由民办学校依法管理和使用。
依法办理主体核对
-/
def check_a3f4c0a03ef0_10 : Rule := ⟨"举办者投入民办学校的资产、受赠的财产、办学增值收益以及国家投入的资产，", "民办学校", .assigned, "管理和使用"⟩
theorem rule_a3f4c0a03ef0_10 (e : Evidence) :
    review check_a3f4c0a03ef0_10 e = .confirmed ↔ verified check_a3f4c0a03ef0_10 e :=
  verified_iff check_a3f4c0a03ef0_10 e
example : tests check_a3f4c0a03ef0_10 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
