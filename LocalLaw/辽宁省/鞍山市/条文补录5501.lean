import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十八条（节选）　已享受优惠政策的，由有关部门依法予以处理。
依法办理主体核对
-/
def check_2b88db53c693_28 : Rule := ⟨"已享受优惠政策的，", "有关部门", .assigned, "予以处理"⟩
theorem rule_2b88db53c693_28 (e : Evidence) :
    review check_2b88db53c693_28 e = .confirmed ↔ verified check_2b88db53c693_28 e :=
  verified_iff check_2b88db53c693_28 e
example : tests check_2b88db53c693_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第十条（节选）　生态环境主管部门及其委托的生态环境执法机构和其他负有矿山扬尘污染防治监督管理职责的部门应当依法对矿山企业进行现场检查。
依法履行事项核对
-/
def check_4ef32c379922_10 : Rule := ⟨"", "生态环境主管部门及其委托的生态环境执法机构和其他负有矿山扬尘污染防治监督管理职责的部门", .duty, "对矿山企业进行现场检查"⟩
theorem rule_4ef32c379922_10 (e : Evidence) :
    review check_4ef32c379922_10 e = .confirmed ↔ verified check_4ef32c379922_10 e :=
  verified_iff check_4ef32c379922_10 e
example : tests check_4ef32c379922_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
