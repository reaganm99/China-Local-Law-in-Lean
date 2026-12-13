import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第一条（节选）　做好交办、承办和监督工作，发挥代表作用
立法目的中相邻的多项目标
-/
def check_b3036c6a0651_1 : Rule :=
  ⟨["做好交办、承办和监督工作", "发挥代表作用"], none, none⟩
theorem rule_b3036c6a0651_1 (e : Review) :
    linked check_b3036c6a0651_1 e = true ↔ e.sameVersion = true ∧ check_b3036c6a0651_1.goals ≠ [] ∧
      (∀ g ∈ check_b3036c6a0651_1.goals, e.supported g = true) ∧
      (∀ s, check_b3036c6a0651_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b3036c6a0651_1.background = some s → e.identified s = true) :=
  linked_iff check_b3036c6a0651_1 e
set_option maxRecDepth 4096 in
example : tests check_b3036c6a0651_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_9375f55d4569_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_9375f55d4569_1 (e : Review) :
    linked check_9375f55d4569_1 e = true ↔ e.sameVersion = true ∧ check_9375f55d4569_1.goals ≠ [] ∧
      (∀ g ∈ check_9375f55d4569_1.goals, e.supported g = true) ∧
      (∀ s, check_9375f55d4569_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9375f55d4569_1.background = some s → e.identified s = true) :=
  linked_iff check_9375f55d4569_1 e
set_option maxRecDepth 4096 in
example : tests check_9375f55d4569_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第一条（节选）　维护公共卫生安全，适应科学研究和经济社会发展的需要
立法目的中相邻的多项目标
-/
def check_2128ffcf33db_1 : Rule :=
  ⟨["维护公共卫生安全", "适应科学研究和经济社会发展的需要"], none, none⟩
theorem rule_2128ffcf33db_1 (e : Review) :
    linked check_2128ffcf33db_1 e = true ↔ e.sameVersion = true ∧ check_2128ffcf33db_1.goals ≠ [] ∧
      (∀ g ∈ check_2128ffcf33db_1.goals, e.supported g = true) ∧
      (∀ s, check_2128ffcf33db_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2128ffcf33db_1.background = some s → e.identified s = true) :=
  linked_iff check_2128ffcf33db_1 e
set_option maxRecDepth 4096 in
example : tests check_2128ffcf33db_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第一条（节选）　为了防治林业有害生物，保护森林资源，维护生态安全
立法目的中相邻的多项目标
-/
def check_1b3e925060c1_1 : Rule :=
  ⟨["防治林业有害生物", "保护森林资源", "维护生态安全"], none, none⟩
theorem rule_1b3e925060c1_1 (e : Review) :
    linked check_1b3e925060c1_1 e = true ↔ e.sameVersion = true ∧ check_1b3e925060c1_1.goals ≠ [] ∧
      (∀ g ∈ check_1b3e925060c1_1.goals, e.supported g = true) ∧
      (∀ s, check_1b3e925060c1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b3e925060c1_1.background = some s → e.identified s = true) :=
  linked_iff check_1b3e925060c1_1 e
set_option maxRecDepth 4096 in
example : tests check_1b3e925060c1_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第一条（节选）　保障畜禽产品质量安全，保护和合理利用畜禽遗传资源，维护畜牧业生产经营者的合法权益，促进畜牧业持续健康发展
立法目的中相邻的多项目标
-/
def check_84aaa05e14de_1 : Rule :=
  ⟨["保障畜禽产品质量安全", "保护和合理利用畜禽遗传资源", "维护畜牧业生产经营者的合法权益", "促进畜牧业持续健康发展"], none, none⟩
theorem rule_84aaa05e14de_1 (e : Review) :
    linked check_84aaa05e14de_1 e = true ↔ e.sameVersion = true ∧ check_84aaa05e14de_1.goals ≠ [] ∧
      (∀ g ∈ check_84aaa05e14de_1.goals, e.supported g = true) ∧
      (∀ s, check_84aaa05e14de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84aaa05e14de_1.background = some s → e.identified s = true) :=
  linked_iff check_84aaa05e14de_1 e
set_option maxRecDepth 4096 in
example : tests check_84aaa05e14de_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
