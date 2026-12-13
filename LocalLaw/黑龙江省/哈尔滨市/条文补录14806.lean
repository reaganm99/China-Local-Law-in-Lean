import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第二十一条（节选）　占用道路停车泊位从事经营活动的，由城市管理行政执法部门依法予以处罚。
依法办理主体核对
-/
def check_cad4bcf4d01a_21 : Rule := ⟨"占用道路停车泊位从事经营活动的，", "城市管理行政执法部门", .assigned, "予以处罚"⟩
theorem rule_cad4bcf4d01a_21 (e : Evidence) :
    review check_cad4bcf4d01a_21 e = .confirmed ↔ verified check_cad4bcf4d01a_21 e :=
  verified_iff check_cad4bcf4d01a_21 e
example : tests check_cad4bcf4d01a_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
