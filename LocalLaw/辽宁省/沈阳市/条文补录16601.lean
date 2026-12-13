import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第一条（节选）　为了推动政务数据资源优化配置和有效利用，规范政务数据资源的归集、共享、开放及其安全管理，提高政府社会治理能力和服务水平，根据《中华人民共和国网络安全法》《中华人民共和国政府信息公开条例》等有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b0fc2a046ba2_1 : Rule :=
  ⟨["推动政务数据资源优化配置和有效利用，规范政务数据资源的归集、共享、开放及其安全管理，提高政府社会治理能力和服务水平"], some "根据《中华人民共和国网络安全法》《中华人民共和国政府信息公开条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_b0fc2a046ba2_1 (e : Review) :
    linked check_b0fc2a046ba2_1 e = true ↔ e.sameVersion = true ∧ check_b0fc2a046ba2_1.goals ≠ [] ∧
      (∀ g ∈ check_b0fc2a046ba2_1.goals, e.supported g = true) ∧
      (∀ s, check_b0fc2a046ba2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b0fc2a046ba2_1.background = some s → e.identified s = true) :=
  linked_iff check_b0fc2a046ba2_1 e
set_option maxRecDepth 4096 in
example : tests check_b0fc2a046ba2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_72b2a6ac4a80_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，推进生态文明建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_72b2a6ac4a80_1 (e : Review) :
    linked check_72b2a6ac4a80_1 e = true ↔ e.sameVersion = true ∧ check_72b2a6ac4a80_1.goals ≠ [] ∧
      (∀ g ∈ check_72b2a6ac4a80_1.goals, e.supported g = true) ∧
      (∀ s, check_72b2a6ac4a80_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_72b2a6ac4a80_1.background = some s → e.identified s = true) :=
  linked_iff check_72b2a6ac4a80_1 e
set_option maxRecDepth 4096 in
example : tests check_72b2a6ac4a80_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
