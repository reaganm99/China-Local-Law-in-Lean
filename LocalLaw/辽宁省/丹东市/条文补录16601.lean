import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第一条（节选）　为了加强河道管理，保障防洪和供水安全，保护河道生态环境，发挥河道综合功能和效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《辽宁省河道管理条例》《辽宁省河长湖长制条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_094012389146_1 : Rule :=
  ⟨["加强河道管理，保障防洪和供水安全，保护河道生态环境，发挥河道综合功能和效益"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《辽宁省河道管理条例》《辽宁省河长湖长制条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_094012389146_1 (e : Review) :
    linked check_094012389146_1 e = true ↔ e.sameVersion = true ∧ check_094012389146_1.goals ≠ [] ∧
      (∀ g ∈ check_094012389146_1.goals, e.supported g = true) ∧
      (∀ s, check_094012389146_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_094012389146_1.background = some s → e.identified s = true) :=
  linked_iff check_094012389146_1 e
set_option maxRecDepth 4096 in
example : tests check_094012389146_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
