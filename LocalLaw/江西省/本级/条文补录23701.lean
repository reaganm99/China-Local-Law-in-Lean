import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第一条（节选）　为了规范军人军属权益保障工作，维护军人军属权益
立法目的中相邻的多项目标
-/
def check_e2edd1c806f3_1 : Rule :=
  ⟨["规范军人军属权益保障工作", "维护军人军属权益"], none, none⟩
theorem rule_e2edd1c806f3_1 (e : Review) :
    linked check_e2edd1c806f3_1 e = true ↔ e.sameVersion = true ∧ check_e2edd1c806f3_1.goals ≠ [] ∧
      (∀ g ∈ check_e2edd1c806f3_1.goals, e.supported g = true) ∧
      (∀ s, check_e2edd1c806f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2edd1c806f3_1.background = some s → e.identified s = true) :=
  linked_iff check_e2edd1c806f3_1 e
set_option maxRecDepth 4096 in
example : tests check_e2edd1c806f3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_e318118f0e45_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_e318118f0e45_1 (e : Review) :
    linked check_e318118f0e45_1 e = true ↔ e.sameVersion = true ∧ check_e318118f0e45_1.goals ≠ [] ∧
      (∀ g ∈ check_e318118f0e45_1.goals, e.supported g = true) ∧
      (∀ s, check_e318118f0e45_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e318118f0e45_1.background = some s → e.identified s = true) :=
  linked_iff check_e318118f0e45_1 e
set_option maxRecDepth 4096 in
example : tests check_e318118f0e45_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第一条（节选）　为了加强林业有害生物防治工作，保护森林资源，促进林业发展，维护生态安全
立法目的中相邻的多项目标
-/
def check_bbfd0346473f_1 : Rule :=
  ⟨["加强林业有害生物防治工作", "保护森林资源", "促进林业发展", "维护生态安全"], none, none⟩
theorem rule_bbfd0346473f_1 (e : Review) :
    linked check_bbfd0346473f_1 e = true ↔ e.sameVersion = true ∧ check_bbfd0346473f_1.goals ≠ [] ∧
      (∀ g ∈ check_bbfd0346473f_1.goals, e.supported g = true) ∧
      (∀ s, check_bbfd0346473f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bbfd0346473f_1.background = some s → e.identified s = true) :=
  linked_iff check_bbfd0346473f_1 e
set_option maxRecDepth 4096 in
example : tests check_bbfd0346473f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，保障献血者和用血者的身体健康，推动和规范献血工作，弘扬社会主义核心价值观和人道主义精神
立法目的中相邻的多项目标
-/
def check_4cf6228e3d8f_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者的身体健康", "推动和规范献血工作", "弘扬社会主义核心价值观和人道主义精神"], none, none⟩
theorem rule_4cf6228e3d8f_1 (e : Review) :
    linked check_4cf6228e3d8f_1 e = true ↔ e.sameVersion = true ∧ check_4cf6228e3d8f_1.goals ≠ [] ∧
      (∀ g ∈ check_4cf6228e3d8f_1.goals, e.supported g = true) ∧
      (∀ s, check_4cf6228e3d8f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4cf6228e3d8f_1.background = some s → e.identified s = true) :=
  linked_iff check_4cf6228e3d8f_1 e
set_option maxRecDepth 4096 in
example : tests check_4cf6228e3d8f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_e7b1b9dea823_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_e7b1b9dea823_1 (e : Review) :
    linked check_e7b1b9dea823_1 e = true ↔ e.sameVersion = true ∧ check_e7b1b9dea823_1.goals ≠ [] ∧
      (∀ g ∈ check_e7b1b9dea823_1.goals, e.supported g = true) ∧
      (∀ s, check_e7b1b9dea823_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e7b1b9dea823_1.background = some s → e.identified s = true) :=
  linked_iff check_e7b1b9dea823_1 e
set_option maxRecDepth 4096 in
example : tests check_e7b1b9dea823_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第一条（节选）　为了预防、控制、消灭血吸虫病，保障人体健康、动物健康和公共卫生，促进经济社会发展
立法目的中相邻的多项目标
-/
def check_aa4bd11ffd86_1 : Rule :=
  ⟨["预防、控制、消灭血吸虫病", "保障人体健康、动物健康和公共卫生", "促进经济社会发展"], none, none⟩
theorem rule_aa4bd11ffd86_1 (e : Review) :
    linked check_aa4bd11ffd86_1 e = true ↔ e.sameVersion = true ∧ check_aa4bd11ffd86_1.goals ≠ [] ∧
      (∀ g ∈ check_aa4bd11ffd86_1.goals, e.supported g = true) ∧
      (∀ s, check_aa4bd11ffd86_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa4bd11ffd86_1.background = some s → e.identified s = true) :=
  linked_iff check_aa4bd11ffd86_1 e
set_option maxRecDepth 4096 in
example : tests check_aa4bd11ffd86_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
