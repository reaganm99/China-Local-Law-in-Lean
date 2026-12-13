import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第一条（节选）　为了保障社会稳定和改革开放、社会主义现代化建设的顺利进行，保护公民的合法权益，预防和惩治犯罪，依据《全国人大常委会关于加强社会治安综合治理的决定》和《安徽省社会治安综合治理条例》及有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4938627d94e0_1 : Rule :=
  ⟨["保障社会稳定和改革开放、社会主义现代化建设的顺利进行，保护公民的合法权益，预防和惩治犯罪"], some "依据《全国人大常委会关于加强社会治安综合治理的决定》和《安徽省社会治安综合治理条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_4938627d94e0_1 (e : Review) :
    linked check_4938627d94e0_1 e = true ↔ e.sameVersion = true ∧ check_4938627d94e0_1.goals ≠ [] ∧
      (∀ g ∈ check_4938627d94e0_1.goals, e.supported g = true) ∧
      (∀ s, check_4938627d94e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4938627d94e0_1.background = some s → e.identified s = true) :=
  linked_iff check_4938627d94e0_1 e
set_option maxRecDepth 4096 in
example : tests check_4938627d94e0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
