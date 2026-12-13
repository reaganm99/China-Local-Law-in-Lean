import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第一条（节选）　为了加强雅鲁藏布江生态保护和修复，促进资源合理高效利用，推进国家生态文明高地建设，促进人与自然和谐共生,根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bca12989c8dc_1 : Rule :=
  ⟨["加强雅鲁藏布江生态保护和修复", "促进资源合理高效利用", "推进国家生态文明高地建设", "促进人与自然和谐共生"], some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规", some "结合本市实际"⟩
theorem rule_bca12989c8dc_1 (e : Review) :
    linked check_bca12989c8dc_1 e = true ↔ e.sameVersion = true ∧ check_bca12989c8dc_1.goals ≠ [] ∧
      (∀ g ∈ check_bca12989c8dc_1.goals, e.supported g = true) ∧
      (∀ s, check_bca12989c8dc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bca12989c8dc_1.background = some s → e.identified s = true) :=
  linked_iff check_bca12989c8dc_1 e
set_option maxRecDepth 4096 in
example : tests check_bca12989c8dc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
