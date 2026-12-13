import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，维护河道功能，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》《内蒙古自治区河湖保护和管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_882f73f9d970_1 : Rule :=
  ⟨["加强河道管理，保障防洪安全，维护河道功能"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》《内蒙古自治区河湖保护和管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_882f73f9d970_1 (e : Review) :
    linked check_882f73f9d970_1 e = true ↔ e.sameVersion = true ∧ check_882f73f9d970_1.goals ≠ [] ∧
      (∀ g ∈ check_882f73f9d970_1.goals, e.supported g = true) ∧
      (∀ s, check_882f73f9d970_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_882f73f9d970_1.background = some s → e.identified s = true) :=
  linked_iff check_882f73f9d970_1 e
set_option maxRecDepth 4096 in
example : tests check_882f73f9d970_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源的可持续利用，改善人居环境，根据有关法律和《内蒙古自治区湿地保护条例》等法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3a11f916d54c_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源的可持续利用，改善人居环境"], some "根据有关法律和《内蒙古自治区湿地保护条例》等法规", some "结合本市实际"⟩
theorem rule_3a11f916d54c_1 (e : Review) :
    linked check_3a11f916d54c_1 e = true ↔ e.sameVersion = true ∧ check_3a11f916d54c_1.goals ≠ [] ∧
      (∀ g ∈ check_3a11f916d54c_1.goals, e.supported g = true) ∧
      (∀ s, check_3a11f916d54c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a11f916d54c_1.background = some s → e.identified s = true) :=
  linked_iff check_3a11f916d54c_1 e
set_option maxRecDepth 4096 in
example : tests check_3a11f916d54c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
