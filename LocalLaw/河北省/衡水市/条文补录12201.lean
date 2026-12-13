import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创建整洁、优美、文明、宜居的城市环境，提高居民生活质量，根据国务院《城市市容和环境卫生管理条例》和《河北省城市市容和环境卫生条例》及有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9967c2792ecc_1 : Rule :=
  ⟨["加强城市市容和环境卫生管理", "创建整洁、优美、文明、宜居的城市环境", "提高居民生活质量"], some "根据国务院《城市市容和环境卫生管理条例》和《河北省城市市容和环境卫生条例》及有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_9967c2792ecc_1 (e : Review) :
    linked check_9967c2792ecc_1 e = true ↔ e.sameVersion = true ∧ check_9967c2792ecc_1.goals ≠ [] ∧
      (∀ g ∈ check_9967c2792ecc_1.goals, e.supported g = true) ∧
      (∀ s, check_9967c2792ecc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9967c2792ecc_1.background = some s → e.identified s = true) :=
  linked_iff check_9967c2792ecc_1 e
set_option maxRecDepth 4096 in
example : tests check_9967c2792ecc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体合法权益，改善人民生活和工作环境，满足人民日益增长的美好生活需要，打造共建共治共享的社会治理格局，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_56d1cfab6dd6_1 : Rule :=
  ⟨["规范物业管理活动", "维护物业管理相关主体合法权益", "改善人民生活和工作环境", "满足人民日益增长的美好生活需要", "打造共建共治共享的社会治理格局"], some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_56d1cfab6dd6_1 (e : Review) :
    linked check_56d1cfab6dd6_1 e = true ↔ e.sameVersion = true ∧ check_56d1cfab6dd6_1.goals ≠ [] ∧
      (∀ g ∈ check_56d1cfab6dd6_1.goals, e.supported g = true) ∧
      (∀ s, check_56d1cfab6dd6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56d1cfab6dd6_1.background = some s → e.identified s = true) :=
  linked_iff check_56d1cfab6dd6_1 e
set_option maxRecDepth 4096 in
example : tests check_56d1cfab6dd6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
