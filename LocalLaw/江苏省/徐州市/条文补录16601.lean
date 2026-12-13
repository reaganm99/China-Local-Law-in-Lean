import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第一条（节选）　为了加强堤坝管理，充分发挥堤坝的工程效益，保障人民生命和财产安全，根据《中华人民共和国防洪法》《江苏省河道管理条例》《江苏省水库管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_84b1cc281337_1 : Rule :=
  ⟨["加强堤坝管理，充分发挥堤坝的工程效益，保障人民生命和财产安全"], some "根据《中华人民共和国防洪法》《江苏省河道管理条例》《江苏省水库管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_84b1cc281337_1 (e : Review) :
    linked check_84b1cc281337_1 e = true ↔ e.sameVersion = true ∧ check_84b1cc281337_1.goals ≠ [] ∧
      (∀ g ∈ check_84b1cc281337_1.goals, e.supported g = true) ∧
      (∀ s, check_84b1cc281337_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84b1cc281337_1.background = some s → e.identified s = true) :=
  linked_iff check_84b1cc281337_1 e
set_option maxRecDepth 4096 in
example : tests check_84b1cc281337_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第一条（节选）　为加强河道采砂管理，规范采砂行为，保障河道安全，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国矿产资源法》、《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0080b88d8c11_1 : Rule :=
  ⟨["加强河道采砂管理，规范采砂行为，保障河道安全"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国矿产资源法》、《中华人民共和国河道管理条例》等法律法规", some "结合本市实际"⟩
theorem rule_0080b88d8c11_1 (e : Review) :
    linked check_0080b88d8c11_1 e = true ↔ e.sameVersion = true ∧ check_0080b88d8c11_1.goals ≠ [] ∧
      (∀ g ∈ check_0080b88d8c11_1.goals, e.supported g = true) ∧
      (∀ s, check_0080b88d8c11_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0080b88d8c11_1.background = some s → e.identified s = true) :=
  linked_iff check_0080b88d8c11_1 e
set_option maxRecDepth 4096 in
example : tests check_0080b88d8c11_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
