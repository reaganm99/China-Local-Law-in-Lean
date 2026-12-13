import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第一条（节选）　为了实施人才强市战略，推进建设“名士之乡”人才高地，为中国式现代化市域实践提供人才支持，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cfb2d66d102a_1 : Rule :=
  ⟨["实施人才强市战略", "推进建设“名士之乡”人才高地", "为中国式现代化市域实践提供人才支持"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_cfb2d66d102a_1 (e : Review) :
    linked check_cfb2d66d102a_1 e = true ↔ e.sameVersion = true ∧ check_cfb2d66d102a_1.goals ≠ [] ∧
      (∀ g ∈ check_cfb2d66d102a_1.goals, e.supported g = true) ∧
      (∀ s, check_cfb2d66d102a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfb2d66d102a_1.background = some s → e.identified s = true) :=
  linked_iff check_cfb2d66d102a_1 e
set_option maxRecDepth 4096 in
example : tests check_cfb2d66d102a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第一条（节选）　为了加强名人文化资源的保护利用，促进产城人文融合发展，彰显绍兴“鉴湖越台名士乡”的历史文化地位，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2a953d9968cd_1 : Rule :=
  ⟨["加强名人文化资源的保护利用", "促进产城人文融合发展", "彰显绍兴“鉴湖越台名士乡”的历史文化地位", "培育和践行社会主义核心价值观"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_2a953d9968cd_1 (e : Review) :
    linked check_2a953d9968cd_1 e = true ↔ e.sameVersion = true ∧ check_2a953d9968cd_1.goals ≠ [] ∧
      (∀ g ∈ check_2a953d9968cd_1.goals, e.supported g = true) ∧
      (∀ s, check_2a953d9968cd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a953d9968cd_1.background = some s → e.identified s = true) :=
  linked_iff check_2a953d9968cd_1 e
set_option maxRecDepth 4096 in
example : tests check_2a953d9968cd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
