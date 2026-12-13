import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十四条（节选）　老旧城区和已建成居住区按照每百户不少于二十平方米的标准，通过新建、改建、购置、置换、租赁等方式配置。
明列依据与办理记录核对
-/
def check_045075261cb0_14 : Rule :=
  ⟨"老旧城区和已建成居住区", .record, .standard, "按照每百户不少于二十平方米的标准", "通过新建、改建、购置、置换、租赁等方式配置"⟩
theorem rule_045075261cb0_14 (e : Evidence) :
    review check_045075261cb0_14 e = .matched ↔ confirmed check_045075261cb0_14 e :=
  matched_iff check_045075261cb0_14 e
example : tests check_045075261cb0_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
