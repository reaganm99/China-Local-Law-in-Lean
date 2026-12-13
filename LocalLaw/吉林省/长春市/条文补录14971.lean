import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第一条（节选）　为了保护老年人的合法权益，做到老有所养、老有所为、老有所学、老有所医、老有所乐，根据《中华人民共和国宪法》和有关法律，以及《吉林省保护老年人合法权益若干规定（试行）》，结合我市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_80470668d3a0_1 : Rule :=
  ⟨["保护老年人的合法权益，做到老有所养、老有所为、老有所学、老有所医、老有所乐"], some "根据《中华人民共和国宪法》和有关法律，以及《吉林省保护老年人合法权益若干规定（试行）》", some "结合我市实际情况"⟩
theorem rule_80470668d3a0_1 (e : Review) :
    linked check_80470668d3a0_1 e = true ↔ e.sameVersion = true ∧ check_80470668d3a0_1.goals ≠ [] ∧
      (∀ g ∈ check_80470668d3a0_1.goals, e.supported g = true) ∧
      (∀ s, check_80470668d3a0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_80470668d3a0_1.background = some s → e.identified s = true) :=
  linked_iff check_80470668d3a0_1 e
set_option maxRecDepth 4096 in
example : tests check_80470668d3a0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_496f77c7568f_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_496f77c7568f_1 (e : Review) :
    linked check_496f77c7568f_1 e = true ↔ e.sameVersion = true ∧ check_496f77c7568f_1.goals ≠ [] ∧
      (∀ g ∈ check_496f77c7568f_1.goals, e.supported g = true) ∧
      (∀ s, check_496f77c7568f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_496f77c7568f_1.background = some s → e.identified s = true) :=
  linked_iff check_496f77c7568f_1 e
set_option maxRecDepth 4096 in
example : tests check_496f77c7568f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第一条（节选）　为了维护社会急救医疗秩序，提高社会急救医疗服务水平，促进社会急救医疗事业高质量发展，保障人民群众生命安全和身体健康，根据有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ce4d30c74586_1 : Rule :=
  ⟨["维护社会急救医疗秩序，提高社会急救医疗服务水平，促进社会急救医疗事业高质量发展，保障人民群众生命安全和身体健康"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_ce4d30c74586_1 (e : Review) :
    linked check_ce4d30c74586_1 e = true ↔ e.sameVersion = true ∧ check_ce4d30c74586_1.goals ≠ [] ∧
      (∀ g ∈ check_ce4d30c74586_1.goals, e.supported g = true) ∧
      (∀ s, check_ce4d30c74586_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce4d30c74586_1.background = some s → e.identified s = true) :=
  linked_iff check_ce4d30c74586_1 e
set_option maxRecDepth 4096 in
example : tests check_ce4d30c74586_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第一条（节选）　为了奖励在社会科学研究领域中做出突出贡献的集体和个人，调动社会科学工作者的积极性和创造性，促进社会科学事业的繁荣和发展，更好地为我市经济和社会发展服务，根据本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bc76fff56a18_1 : Rule :=
  ⟨["奖励在社会科学研究领域中做出突出贡献的集体和个人，调动社会科学工作者的积极性和创造性，促进社会科学事业的繁荣和发展，更好地为我市经济和社会发展服务"], none, some "根据本市实际"⟩
theorem rule_bc76fff56a18_1 (e : Review) :
    linked check_bc76fff56a18_1 e = true ↔ e.sameVersion = true ∧ check_bc76fff56a18_1.goals ≠ [] ∧
      (∀ g ∈ check_bc76fff56a18_1.goals, e.supported g = true) ∧
      (∀ s, check_bc76fff56a18_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc76fff56a18_1.background = some s → e.identified s = true) :=
  linked_iff check_bc76fff56a18_1 e
set_option maxRecDepth 4096 in
example : tests check_bc76fff56a18_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
