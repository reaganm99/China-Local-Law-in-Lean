import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第一条（节选）　为了加强社会治安综合治理，维护社会稳定，保障改革开放和经济建设的顺利进行，根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》和有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bafad276c53f_1 : Rule :=
  ⟨["加强社会治安综合治理，维护社会稳定，保障改革开放和经济建设的顺利进行"], some "根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_bafad276c53f_1 (e : Review) :
    linked check_bafad276c53f_1 e = true ↔ e.sameVersion = true ∧ check_bafad276c53f_1.goals ≠ [] ∧
      (∀ g ∈ check_bafad276c53f_1.goals, e.supported g = true) ∧
      (∀ s, check_bafad276c53f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bafad276c53f_1.background = some s → e.identified s = true) :=
  linked_iff check_bafad276c53f_1 e
set_option maxRecDepth 4096 in
example : tests check_bafad276c53f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第一条（节选）　为了防御和减轻雷电灾害（以下简称防雷减灾），维护社会公共安全和保护人民生命财产，根据《中华人民共和国气象法》等有关法律法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c9ecac3a64b9_1 : Rule :=
  ⟨["防御和减轻雷电灾害（以下简称防雷减灾），维护社会公共安全和保护人民生命财产"], some "根据《中华人民共和国气象法》等有关法律法规的规定", some "结合本市实际"⟩
theorem rule_c9ecac3a64b9_1 (e : Review) :
    linked check_c9ecac3a64b9_1 e = true ↔ e.sameVersion = true ∧ check_c9ecac3a64b9_1.goals ≠ [] ∧
      (∀ g ∈ check_c9ecac3a64b9_1.goals, e.supported g = true) ∧
      (∀ s, check_c9ecac3a64b9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c9ecac3a64b9_1.background = some s → e.identified s = true) :=
  linked_iff check_c9ecac3a64b9_1 e
set_option maxRecDepth 4096 in
example : tests check_c9ecac3a64b9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
