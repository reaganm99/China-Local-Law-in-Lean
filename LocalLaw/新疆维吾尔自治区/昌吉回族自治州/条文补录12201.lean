import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第一条（节选）　为了加强对北庭故城遗址的保护、管理和利用，挖掘和利用北庭故城遗址历史事实、文化遗存，传承中华民族优秀历史文化遗产，推进中华民族共同体建设，根据《中华人民共和国文物保护法》等法律法规，制定本条例。
制定目的与明列依据核对
-/
def check_557ac8777303_1 : Rule :=
  ⟨["加强对北庭故城遗址的保护、管理和利用", "挖掘和利用北庭故城遗址历史事实、文化遗存", "传承中华民族优秀历史文化遗产", "推进中华民族共同体建设"], some "根据《中华人民共和国文物保护法》等法律法规", none⟩
theorem rule_557ac8777303_1 (e : Review) :
    linked check_557ac8777303_1 e = true ↔ e.sameVersion = true ∧ check_557ac8777303_1.goals ≠ [] ∧
      (∀ g ∈ check_557ac8777303_1.goals, e.supported g = true) ∧
      (∀ s, check_557ac8777303_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_557ac8777303_1.background = some s → e.identified s = true) :=
  linked_iff check_557ac8777303_1 e
set_option maxRecDepth 4096 in
example : tests check_557ac8777303_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
