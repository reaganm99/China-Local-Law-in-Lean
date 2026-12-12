import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十六条（节选）　有关行政管理部门或者监察机关应当依法查处。
依法履行事项核对
-/
def check_f29c50d73e8b_36 : Rule := ⟨"", "有关行政管理部门或者监察机关", .duty, "查处"⟩
theorem rule_f29c50d73e8b_36 (e : Evidence) :
    review check_f29c50d73e8b_36 e = .confirmed ↔ verified check_f29c50d73e8b_36 e :=
  verified_iff check_f29c50d73e8b_36 e
example : tests check_f29c50d73e8b_36 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十九条（节选）　地热水资源开发利用中，涉及矿产资源、水资源、生态环境保护等方面违法行为的，由各相关部门依法予以处罚。
依法办理主体核对
-/
def check_0b88e91d8f22_19 : Rule := ⟨"地热水资源开发利用中，涉及矿产资源、水资源、生态环境保护等方面违法行为的，", "各相关部门", .assigned, "予以处罚"⟩
theorem rule_0b88e91d8f22_19 (e : Evidence) :
    review check_0b88e91d8f22_19 e = .confirmed ↔ verified check_0b88e91d8f22_19 e :=
  verified_iff check_0b88e91d8f22_19 e
example : tests check_0b88e91d8f22_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
