import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第一条（节选）　为了健全北京市人民代表大会常务委员会议事程序，保障和规范其依法行使职权，提高议事质量和效率
立法目的中相邻的多项目标
-/
def check_69b9fa6a7fff_1 : Rule :=
  ⟨["健全北京市人民代表大会常务委员会议事程序", "保障和规范其依法行使职权", "提高议事质量和效率"], none, none⟩
theorem rule_69b9fa6a7fff_1 (e : Review) :
    linked check_69b9fa6a7fff_1 e = true ↔ e.sameVersion = true ∧ check_69b9fa6a7fff_1.goals ≠ [] ∧
      (∀ g ∈ check_69b9fa6a7fff_1.goals, e.supported g = true) ∧
      (∀ s, check_69b9fa6a7fff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_69b9fa6a7fff_1.background = some s → e.identified s = true) :=
  linked_iff check_69b9fa6a7fff_1 e
set_option maxRecDepth 4096 in
example : tests check_69b9fa6a7fff_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第一条（节选）　为了保障北京市人民代表大会依法行使职权，提高议事质量和效率
立法目的中相邻的多项目标
-/
def check_0c0e9e376f6f_1 : Rule :=
  ⟨["保障北京市人民代表大会依法行使职权", "提高议事质量和效率"], none, none⟩
theorem rule_0c0e9e376f6f_1 (e : Review) :
    linked check_0c0e9e376f6f_1 e = true ↔ e.sameVersion = true ∧ check_0c0e9e376f6f_1.goals ≠ [] ∧
      (∀ g ∈ check_0c0e9e376f6f_1.goals, e.supported g = true) ∧
      (∀ s, check_0c0e9e376f6f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0c0e9e376f6f_1.background = some s → e.identified s = true) :=
  linked_iff check_0c0e9e376f6f_1 e
set_option maxRecDepth 4096 in
example : tests check_0c0e9e376f6f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第一条（节选）　保障公民依法行使集会、游行、示威的权利，维护首都的社会安定和公共秩序
立法目的中相邻的多项目标
-/
def check_9b2965b41970_1 : Rule :=
  ⟨["保障公民依法行使集会、游行、示威的权利", "维护首都的社会安定和公共秩序"], none, none⟩
theorem rule_9b2965b41970_1 (e : Review) :
    linked check_9b2965b41970_1 e = true ↔ e.sameVersion = true ∧ check_9b2965b41970_1.goals ≠ [] ∧
      (∀ g ∈ check_9b2965b41970_1.goals, e.supported g = true) ∧
      (∀ s, check_9b2965b41970_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9b2965b41970_1.background = some s → e.identified s = true) :=
  linked_iff check_9b2965b41970_1 e
set_option maxRecDepth 4096 in
example : tests check_9b2965b41970_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第一条（节选）　为了加强本市无人驾驶航空器的管理，维护首都安全
立法目的中相邻的多项目标
-/
def check_af87a787019d_1 : Rule :=
  ⟨["加强本市无人驾驶航空器的管理", "维护首都安全"], none, none⟩
theorem rule_af87a787019d_1 (e : Review) :
    linked check_af87a787019d_1 e = true ↔ e.sameVersion = true ∧ check_af87a787019d_1.goals ≠ [] ∧
      (∀ g ∈ check_af87a787019d_1.goals, e.supported g = true) ∧
      (∀ s, check_af87a787019d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_af87a787019d_1.background = some s → e.identified s = true) :=
  linked_iff check_af87a787019d_1 e
set_option maxRecDepth 4096 in
example : tests check_af87a787019d_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第一条（节选）　保护公民身心健康，维护首都社会秩序
立法目的中相邻的多项目标
-/
def check_ea0d759128f0_1 : Rule :=
  ⟨["保护公民身心健康", "维护首都社会秩序"], none, none⟩
theorem rule_ea0d759128f0_1 (e : Review) :
    linked check_ea0d759128f0_1 e = true ↔ e.sameVersion = true ∧ check_ea0d759128f0_1.goals ≠ [] ∧
      (∀ g ∈ check_ea0d759128f0_1.goals, e.supported g = true) ∧
      (∀ s, check_ea0d759128f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea0d759128f0_1.background = some s → e.identified s = true) :=
  linked_iff check_ea0d759128f0_1 e
set_option maxRecDepth 4096 in
example : tests check_ea0d759128f0_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
