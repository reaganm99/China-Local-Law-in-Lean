import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第一条（节选）　为规范区（市）人民代表大会常务委员会街道工作委员会的工作，进一步推进基层社会主义民主和法制建设，特制定本条例。
制定目的中多项目标核对
-/
def check_88cca4dc22a5_1 : Rule :=
  ⟨["规范区（市）人民代表大会常务委员会街道工作委员会的工作", "进一步推进基层社会主义民主和法制建设"], none, none⟩
theorem rule_88cca4dc22a5_1 (e : Review) :
    linked check_88cca4dc22a5_1 e = true ↔ e.sameVersion = true ∧ check_88cca4dc22a5_1.goals ≠ [] ∧
      (∀ g ∈ check_88cca4dc22a5_1.goals, e.supported g = true) ∧
      (∀ s, check_88cca4dc22a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_88cca4dc22a5_1.background = some s → e.identified s = true) :=
  linked_iff check_88cca4dc22a5_1 e
set_option maxRecDepth 4096 in
example : tests check_88cca4dc22a5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第一条（节选）　为弘扬和鼓励见义勇为行为,扶持社会正义,促进社会主义精神文明建设,根据有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_86a89776543f_1 : Rule :=
  ⟨["弘扬和鼓励见义勇为行为", "扶持社会正义", "促进社会主义精神文明建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_86a89776543f_1 (e : Review) :
    linked check_86a89776543f_1 e = true ↔ e.sameVersion = true ∧ check_86a89776543f_1.goals ≠ [] ∧
      (∀ g ∈ check_86a89776543f_1.goals, e.supported g = true) ∧
      (∀ s, check_86a89776543f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_86a89776543f_1.background = some s → e.identified s = true) :=
  linked_iff check_86a89776543f_1 e
set_option maxRecDepth 4096 in
example : tests check_86a89776543f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第一条（节选）　为了加强对晋祠的保护和管理，根据《中华人民共和国文物保护法》以及其他有关法律、法规的规定，制定本条例。
制定目的与明列依据核对
-/
def check_b1be7eda5f05_1 : Rule :=
  ⟨["加强对晋祠的保护和管理"], some "根据《中华人民共和国文物保护法》以及其他有关法律、法规的规定", none⟩
theorem rule_b1be7eda5f05_1 (e : Review) :
    linked check_b1be7eda5f05_1 e = true ↔ e.sameVersion = true ∧ check_b1be7eda5f05_1.goals ≠ [] ∧
      (∀ g ∈ check_b1be7eda5f05_1.goals, e.supported g = true) ∧
      (∀ s, check_b1be7eda5f05_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b1be7eda5f05_1.background = some s → e.identified s = true) :=
  linked_iff check_b1be7eda5f05_1 e
set_option maxRecDepth 4096 in
example : tests check_b1be7eda5f05_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第一条（节选）　为了加强晋阳古城遗址的保护管理，继承优秀历史文化遗产，发挥文物在经济社会发展中的作用,惠及城市建设和人民生活，根据有关法律、法规的规定，结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_ce1786100d58_1 : Rule :=
  ⟨["加强晋阳古城遗址的保护管理", "继承优秀历史文化遗产", "发挥文物在经济社会发展中的作用", "惠及城市建设和人民生活"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_ce1786100d58_1 (e : Review) :
    linked check_ce1786100d58_1 e = true ↔ e.sameVersion = true ∧ check_ce1786100d58_1.goals ≠ [] ∧
      (∀ g ∈ check_ce1786100d58_1.goals, e.supported g = true) ∧
      (∀ s, check_ce1786100d58_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce1786100d58_1.background = some s → e.identified s = true) :=
  linked_iff check_ce1786100d58_1 e
set_option maxRecDepth 4096 in
example : tests check_ce1786100d58_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
