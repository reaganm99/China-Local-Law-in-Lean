import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第一条（节选）　为了规范不动产登记行为，方便群众申请登记，保护权利人合法权益，根据《中华人民共和国物权法》和国务院《不动产登记暂行条例》等相关法律、法规，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_33d26e8efb13_1 : Rule :=
  ⟨["规范不动产登记行为", "方便群众申请登记", "保护权利人合法权益"], some "根据《中华人民共和国物权法》和国务院《不动产登记暂行条例》等相关法律、法规", some "结合本市实际情况"⟩
theorem rule_33d26e8efb13_1 (e : Review) :
    linked check_33d26e8efb13_1 e = true ↔ e.sameVersion = true ∧ check_33d26e8efb13_1.goals ≠ [] ∧
      (∀ g ∈ check_33d26e8efb13_1.goals, e.supported g = true) ∧
      (∀ s, check_33d26e8efb13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_33d26e8efb13_1.background = some s → e.identified s = true) :=
  linked_iff check_33d26e8efb13_1 e
set_option maxRecDepth 4096 in
example : tests check_33d26e8efb13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第一条（节选）　为了加快实施创新驱动发展战略，促进和规范科技成果转化，加速科学技术进步和创新，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6fa23c517bf7_1 : Rule :=
  ⟨["加快实施创新驱动发展战略", "促进和规范科技成果转化", "加速科学技术进步和创新", "推动经济建设和社会发展"], some "根据《中华人民共和国促进科技成果转化法》和其他有关法律、行政法规", some "结合本市实际情况"⟩
theorem rule_6fa23c517bf7_1 (e : Review) :
    linked check_6fa23c517bf7_1 e = true ↔ e.sameVersion = true ∧ check_6fa23c517bf7_1.goals ≠ [] ∧
      (∀ g ∈ check_6fa23c517bf7_1.goals, e.supported g = true) ∧
      (∀ s, check_6fa23c517bf7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6fa23c517bf7_1.background = some s → e.identified s = true) :=
  linked_iff check_6fa23c517bf7_1 e
set_option maxRecDepth 4096 in
example : tests check_6fa23c517bf7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
