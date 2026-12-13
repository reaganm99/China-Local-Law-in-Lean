import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第一条（节选）　为保护伊犁马种质特性和品牌优势，推动伊犁马开发与利用，规范伊犁马生产经营活动，提升伊犁马品质、效益和品牌影响力，促进现代马产业高质量发展，根据《中华人民共和国畜牧法》等法律法规，结合自治州实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9a4910c22a0c_1 : Rule :=
  ⟨["保护伊犁马种质特性和品牌优势，推动伊犁马开发与利用，规范伊犁马生产经营活动，提升伊犁马品质、效益和品牌影响力，促进现代马产业高质量发展"], some "根据《中华人民共和国畜牧法》等法律法规", some "结合自治州实际"⟩
theorem rule_9a4910c22a0c_1 (e : Review) :
    linked check_9a4910c22a0c_1 e = true ↔ e.sameVersion = true ∧ check_9a4910c22a0c_1.goals ≠ [] ∧
      (∀ g ∈ check_9a4910c22a0c_1.goals, e.supported g = true) ∧
      (∀ s, check_9a4910c22a0c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a4910c22a0c_1.background = some s → e.identified s = true) :=
  linked_iff check_9a4910c22a0c_1 e
set_option maxRecDepth 4096 in
example : tests check_9a4910c22a0c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
