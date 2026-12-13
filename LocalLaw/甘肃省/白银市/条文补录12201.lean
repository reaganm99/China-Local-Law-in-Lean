import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第一条（节选）　为了推进城市地下综合管廊（以下简称管廊）建设，统筹各类市政管线规划、建设和管理，集约利用与优化城市空间、完善城市功能、保障城市安全、美化城市景观，提高城市综合承载能力和发展质量，促进城市经济和社会转型升级发展，根据《中华人民共和国城乡规划法》、《城市道路管理条例》和有关规定，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_f63c41f8068a_1 : Rule :=
  ⟨["推进城市地下综合管廊（以下简称管廊）建设", "统筹各类市政管线规划、建设和管理", "集约利用与优化城市空间、完善城市功能、保障城市安全、美化城市景观", "提高城市综合承载能力和发展质量", "促进城市经济和社会转型升级发展"], some "根据《中华人民共和国城乡规划法》、《城市道路管理条例》和有关规定", some "结合本市实际"⟩
theorem rule_f63c41f8068a_1 (e : Review) :
    linked check_f63c41f8068a_1 e = true ↔ e.sameVersion = true ∧ check_f63c41f8068a_1.goals ≠ [] ∧
      (∀ g ∈ check_f63c41f8068a_1.goals, e.supported g = true) ∧
      (∀ s, check_f63c41f8068a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f63c41f8068a_1.background = some s → e.identified s = true) :=
  linked_iff check_f63c41f8068a_1 e
set_option maxRecDepth 4096 in
example : tests check_f63c41f8068a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
