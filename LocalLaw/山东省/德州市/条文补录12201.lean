import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第一条（节选）　为了加强粮食生产能力建设，巩固和推广“吨半粮”创建成效，促进粮食生产高质量发展，增加粮食供给，保障粮食安全，根据《中华人民共和国粮食安全保障法》、《中华人民共和国农业法》、国务院《基本农田保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_26e356267ebd_1 : Rule :=
  ⟨["加强粮食生产能力建设", "巩固和推广“吨半粮”创建成效", "促进粮食生产高质量发展", "增加粮食供给", "保障粮食安全"], some "根据《中华人民共和国粮食安全保障法》、《中华人民共和国农业法》、国务院《基本农田保护条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_26e356267ebd_1 (e : Review) :
    linked check_26e356267ebd_1 e = true ↔ e.sameVersion = true ∧ check_26e356267ebd_1.goals ≠ [] ∧
      (∀ g ∈ check_26e356267ebd_1.goals, e.supported g = true) ∧
      (∀ s, check_26e356267ebd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26e356267ebd_1.background = some s → e.identified s = true) :=
  linked_iff check_26e356267ebd_1 e
set_option maxRecDepth 4096 in
example : tests check_26e356267ebd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
