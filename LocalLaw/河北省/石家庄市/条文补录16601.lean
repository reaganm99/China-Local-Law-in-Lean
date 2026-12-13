import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第一条（节选）　为了加强滹沱河保护，保障滹沱河防洪安全，发挥滹沱河综合效益，促进现代化、国际化美丽省会城市建设，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水污染防治法》《河北省河湖保护和治理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_63307f983d56_1 : Rule :=
  ⟨["加强滹沱河保护，保障滹沱河防洪安全，发挥滹沱河综合效益，促进现代化、国际化美丽省会城市建设"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水污染防治法》《河北省河湖保护和治理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_63307f983d56_1 (e : Review) :
    linked check_63307f983d56_1 e = true ↔ e.sameVersion = true ∧ check_63307f983d56_1.goals ≠ [] ∧
      (∀ g ∈ check_63307f983d56_1.goals, e.supported g = true) ∧
      (∀ s, check_63307f983d56_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_63307f983d56_1.background = some s → e.identified s = true) :=
  linked_iff check_63307f983d56_1 e
set_option maxRecDepth 4096 in
example : tests check_63307f983d56_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
