import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第一条（节选）　为了促进怀化国际陆港建设，更好对接东盟，深度融入“一带一路”和西部陆海新通道等国家战略，主动融入和服务构建新发展格局，全力推动高水平开放高质量发展，制定本条例。
制定目的中多项目标核对
-/
def check_c32f4876f2f3_1 : Rule :=
  ⟨["促进怀化国际陆港建设", "更好对接东盟", "深度融入“一带一路”和西部陆海新通道等国家战略", "主动融入和服务构建新发展格局", "全力推动高水平开放高质量发展"], none, none⟩
theorem rule_c32f4876f2f3_1 (e : Review) :
    linked check_c32f4876f2f3_1 e = true ↔ e.sameVersion = true ∧ check_c32f4876f2f3_1.goals ≠ [] ∧
      (∀ g ∈ check_c32f4876f2f3_1.goals, e.supported g = true) ∧
      (∀ s, check_c32f4876f2f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c32f4876f2f3_1.background = some s → e.identified s = true) :=
  linked_iff check_c32f4876f2f3_1 e
set_option maxRecDepth 4096 in
example : tests check_c32f4876f2f3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
