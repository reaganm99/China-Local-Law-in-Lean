import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第一条（节选）　为了规范校外托管机构管理，促进校外托管机构健康发展，保障中小学生（以下简称学生）安全健康成长，根据《中华人民共和国未成年人保护法》、《中华人民共和国消防法》、《中华人民共和国食品安全法》等有关法律、法规，结合自治州实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_058ec2872ee9_1 : Rule :=
  ⟨["规范校外托管机构管理，促进校外托管机构健康发展，保障中小学生（以下简称学生）安全健康成长"], some "根据《中华人民共和国未成年人保护法》、《中华人民共和国消防法》、《中华人民共和国食品安全法》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_058ec2872ee9_1 (e : Review) :
    linked check_058ec2872ee9_1 e = true ↔ e.sameVersion = true ∧ check_058ec2872ee9_1.goals ≠ [] ∧
      (∀ g ∈ check_058ec2872ee9_1.goals, e.supported g = true) ∧
      (∀ s, check_058ec2872ee9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_058ec2872ee9_1.background = some s → e.identified s = true) :=
  linked_iff check_058ec2872ee9_1 e
set_option maxRecDepth 4096 in
example : tests check_058ec2872ee9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
