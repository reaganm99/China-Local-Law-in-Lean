import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第一条（节选）　为了加强新时代爱国卫生运动，改善卫生环境,预防控制疾病,倡导文明健康绿色环保生活方式，提升社会健康治理水平，保障公民生命安全和身体健康，根据有关法律法规,结合本市实际,制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c2289e226f3f_1 : Rule :=
  ⟨["加强新时代爱国卫生运动，改善卫生环境,预防控制疾病,倡导文明健康绿色环保生活方式，提升社会健康治理水平，保障公民生命安全和身体健康"], some "根据有关法律法规", some "结合本市实际"⟩
theorem rule_c2289e226f3f_1 (e : Review) :
    linked check_c2289e226f3f_1 e = true ↔ e.sameVersion = true ∧ check_c2289e226f3f_1.goals ≠ [] ∧
      (∀ g ∈ check_c2289e226f3f_1.goals, e.supported g = true) ∧
      (∀ s, check_c2289e226f3f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2289e226f3f_1.background = some s → e.identified s = true) :=
  linked_iff check_c2289e226f3f_1 e
set_option maxRecDepth 4096 in
example : tests check_c2289e226f3f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第一条（节选）　为了加强网络信息发布管理，规范网络传播秩序，营造良好网络环境，促进网络文明建设，根据《中华人民共和国网络安全法》《互联网信息服务管理办法》等有关法律法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_2241d44201ff_1 : Rule :=
  ⟨["加强网络信息发布管理，规范网络传播秩序，营造良好网络环境，促进网络文明建设"], some "根据《中华人民共和国网络安全法》《互联网信息服务管理办法》等有关法律法规", some "结合本市实际"⟩
theorem rule_2241d44201ff_1 (e : Review) :
    linked check_2241d44201ff_1 e = true ↔ e.sameVersion = true ∧ check_2241d44201ff_1.goals ≠ [] ∧
      (∀ g ∈ check_2241d44201ff_1.goals, e.supported g = true) ∧
      (∀ s, check_2241d44201ff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2241d44201ff_1.background = some s → e.identified s = true) :=
  linked_iff check_2241d44201ff_1 e
set_option maxRecDepth 4096 in
example : tests check_2241d44201ff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
