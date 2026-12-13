import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第一条（节选）　为了推动本市特色菜产业高质量发展，推进“粤菜师傅”工程，擦亮中山市“中国粤菜名城”招牌，培育中山特色菜品牌，传承弘扬中山特色菜文化，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_684f81028ada_1 : Rule :=
  ⟨["推动本市特色菜产业高质量发展", "推进“粤菜师傅”工程", "擦亮中山市“中国粤菜名城”招牌", "培育中山特色菜品牌", "传承弘扬中山特色菜文化"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_684f81028ada_1 (e : Review) :
    linked check_684f81028ada_1 e = true ↔ e.sameVersion = true ∧ check_684f81028ada_1.goals ≠ [] ∧
      (∀ g ∈ check_684f81028ada_1.goals, e.supported g = true) ∧
      (∀ s, check_684f81028ada_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_684f81028ada_1.background = some s → e.identified s = true) :=
  linked_iff check_684f81028ada_1 e
set_option maxRecDepth 4096 in
example : tests check_684f81028ada_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
