import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第一条（节选）　为了促进和保障新疆塔城重点开发开放试验区建设和发展，推进丝绸之路经济带核心区建设，推动经济高质量发展
立法目的中相邻的多项目标
-/
def check_8f1bbb8eef54_1 : Rule :=
  ⟨["促进和保障新疆塔城重点开发开放试验区建设和发展", "推进丝绸之路经济带核心区建设", "推动经济高质量发展"], none, none⟩
theorem rule_8f1bbb8eef54_1 (e : Review) :
    linked check_8f1bbb8eef54_1 e = true ↔ e.sameVersion = true ∧ check_8f1bbb8eef54_1.goals ≠ [] ∧
      (∀ g ∈ check_8f1bbb8eef54_1.goals, e.supported g = true) ∧
      (∀ s, check_8f1bbb8eef54_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8f1bbb8eef54_1.background = some s → e.identified s = true) :=
  linked_iff check_8f1bbb8eef54_1 e
set_option maxRecDepth 4096 in
example : tests check_8f1bbb8eef54_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第一条（节选）　为了遏制和消除极端化，防范极端化侵害，实现社会稳定和长治久安
立法目的中相邻的多项目标
-/
def check_5d58f533b518_1 : Rule :=
  ⟨["遏制和消除极端化", "防范极端化侵害", "实现社会稳定和长治久安"], none, none⟩
theorem rule_5d58f533b518_1 (e : Review) :
    linked check_5d58f533b518_1 e = true ↔ e.sameVersion = true ∧ check_5d58f533b518_1.goals ≠ [] ∧
      (∀ g ∈ check_5d58f533b518_1.goals, e.supported g = true) ∧
      (∀ s, check_5d58f533b518_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5d58f533b518_1.background = some s → e.identified s = true) :=
  linked_iff check_5d58f533b518_1 e
set_option maxRecDepth 4096 in
example : tests check_5d58f533b518_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第一条（节选）　维护人民生命和财产安全，促进生态文明建设，保障经济和社会可持续发展
立法目的中相邻的多项目标
-/
def check_0f91cdb3f4e2_1 : Rule :=
  ⟨["维护人民生命和财产安全", "促进生态文明建设", "保障经济和社会可持续发展"], none, none⟩
theorem rule_0f91cdb3f4e2_1 (e : Review) :
    linked check_0f91cdb3f4e2_1 e = true ↔ e.sameVersion = true ∧ check_0f91cdb3f4e2_1.goals ≠ [] ∧
      (∀ g ∈ check_0f91cdb3f4e2_1.goals, e.supported g = true) ∧
      (∀ s, check_0f91cdb3f4e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0f91cdb3f4e2_1.background = some s → e.identified s = true) :=
  linked_iff check_0f91cdb3f4e2_1 e
set_option maxRecDepth 4096 in
example : tests check_0f91cdb3f4e2_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第一条（节选）　保护公民身心健康，维护社会和谐稳定
立法目的中相邻的多项目标
-/
def check_2931ddd6b3a4_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会和谐稳定"], none, none⟩
theorem rule_2931ddd6b3a4_1 (e : Review) :
    linked check_2931ddd6b3a4_1 e = true ↔ e.sameVersion = true ∧ check_2931ddd6b3a4_1.goals ≠ [] ∧
      (∀ g ∈ check_2931ddd6b3a4_1.goals, e.supported g = true) ∧
      (∀ s, check_2931ddd6b3a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2931ddd6b3a4_1.background = some s → e.identified s = true) :=
  linked_iff check_2931ddd6b3a4_1 e
set_option maxRecDepth 4096 in
example : tests check_2931ddd6b3a4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第一条（节选）　为了预防、控制艾滋病的发生、传播和蔓延，保障人体健康和公共卫生
立法目的中相邻的多项目标
-/
def check_ff72401dd178_1 : Rule :=
  ⟨["预防、控制艾滋病的发生、传播和蔓延", "保障人体健康和公共卫生"], none, none⟩
theorem rule_ff72401dd178_1 (e : Review) :
    linked check_ff72401dd178_1 e = true ↔ e.sameVersion = true ∧ check_ff72401dd178_1.goals ≠ [] ∧
      (∀ g ∈ check_ff72401dd178_1.goals, e.supported g = true) ∧
      (∀ s, check_ff72401dd178_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ff72401dd178_1.background = some s → e.identified s = true) :=
  linked_iff check_ff72401dd178_1 e
set_option maxRecDepth 4096 in
example : tests check_ff72401dd178_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护用户和邮政企业、快递企业的合法权益，促进邮政业健康发展
立法目的中相邻的多项目标
-/
def check_2a37d639f7de_1 : Rule :=
  ⟨["保障邮政普遍服务", "加强对邮政市场的监督管理", "维护邮政通信与信息安全", "保护用户和邮政企业、快递企业的合法权益", "促进邮政业健康发展"], none, none⟩
theorem rule_2a37d639f7de_1 (e : Review) :
    linked check_2a37d639f7de_1 e = true ↔ e.sameVersion = true ∧ check_2a37d639f7de_1.goals ≠ [] ∧
      (∀ g ∈ check_2a37d639f7de_1.goals, e.supported g = true) ∧
      (∀ s, check_2a37d639f7de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a37d639f7de_1.background = some s → e.identified s = true) :=
  linked_iff check_2a37d639f7de_1 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
