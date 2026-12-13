import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第一条（节选）　为了加强乡镇人民代表大会的工作和建设，保障乡镇人民代表大会依法行使职权
立法目的中相邻的多项目标
-/
def check_f76d631a3164_1 : Rule :=
  ⟨["加强乡镇人民代表大会的工作和建设", "保障乡镇人民代表大会依法行使职权"], none, none⟩
theorem rule_f76d631a3164_1 (e : Review) :
    linked check_f76d631a3164_1 e = true ↔ e.sameVersion = true ∧ check_f76d631a3164_1.goals ≠ [] ∧
      (∀ g ∈ check_f76d631a3164_1.goals, e.supported g = true) ∧
      (∀ s, check_f76d631a3164_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f76d631a3164_1.background = some s → e.identified s = true) :=
  linked_iff check_f76d631a3164_1 e
set_option maxRecDepth 4096 in
example : tests check_f76d631a3164_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第一条（节选）　为了预防、控制、净化、消灭动物疫病，促进养殖业发展，保护人体健康，维护公共卫生安全
立法目的中相邻的多项目标
-/
def check_25adf47f94ad_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展", "保护人体健康", "维护公共卫生安全"], none, none⟩
theorem rule_25adf47f94ad_1 (e : Review) :
    linked check_25adf47f94ad_1 e = true ↔ e.sameVersion = true ∧ check_25adf47f94ad_1.goals ≠ [] ∧
      (∀ g ∈ check_25adf47f94ad_1.goals, e.supported g = true) ∧
      (∀ s, check_25adf47f94ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25adf47f94ad_1.background = some s → e.identified s = true) :=
  linked_iff check_25adf47f94ad_1 e
set_option maxRecDepth 4096 in
example : tests check_25adf47f94ad_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第一条（节选）　为保证医疗临床用血需要和安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_0a7041358959_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_0a7041358959_1 (e : Review) :
    linked check_0a7041358959_1 e = true ↔ e.sameVersion = true ∧ check_0a7041358959_1.goals ≠ [] ∧
      (∀ g ∈ check_0a7041358959_1.goals, e.supported g = true) ∧
      (∀ s, check_0a7041358959_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a7041358959_1.background = some s → e.identified s = true) :=
  linked_iff check_0a7041358959_1 e
set_option maxRecDepth 4096 in
example : tests check_0a7041358959_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_6858842852fa_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_6858842852fa_1 (e : Review) :
    linked check_6858842852fa_1 e = true ↔ e.sameVersion = true ∧ check_6858842852fa_1.goals ≠ [] ∧
      (∀ g ∈ check_6858842852fa_1.goals, e.supported g = true) ∧
      (∀ s, check_6858842852fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6858842852fa_1.background = some s → e.identified s = true) :=
  linked_iff check_6858842852fa_1 e
set_option maxRecDepth 4096 in
example : tests check_6858842852fa_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第一条（节选）　保障人体用药安全、有效、合理，维护受药人的生命权、健康权和其他合法权益
立法目的中相邻的多项目标
-/
def check_e5fa8420741b_1 : Rule :=
  ⟨["保障人体用药安全、有效、合理", "维护受药人的生命权、健康权和其他合法权益"], none, none⟩
theorem rule_e5fa8420741b_1 (e : Review) :
    linked check_e5fa8420741b_1 e = true ↔ e.sameVersion = true ∧ check_e5fa8420741b_1.goals ≠ [] ∧
      (∀ g ∈ check_e5fa8420741b_1.goals, e.supported g = true) ∧
      (∀ s, check_e5fa8420741b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e5fa8420741b_1.background = some s → e.identified s = true) :=
  linked_iff check_e5fa8420741b_1 e
set_option maxRecDepth 4096 in
example : tests check_e5fa8420741b_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
