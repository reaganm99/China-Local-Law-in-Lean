import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第一条（节选）　为预防和控制性病的发生、传播和蔓延，保障人体健康
立法目的中相邻的多项目标
-/
def check_6af593f55ae3_1 : Rule :=
  ⟨["预防和控制性病的发生、传播和蔓延", "保障人体健康"], none, none⟩
theorem rule_6af593f55ae3_1 (e : Review) :
    linked check_6af593f55ae3_1 e = true ↔ e.sameVersion = true ∧ check_6af593f55ae3_1.goals ≠ [] ∧
      (∀ g ∈ check_6af593f55ae3_1.goals, e.supported g = true) ∧
      (∀ s, check_6af593f55ae3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6af593f55ae3_1.background = some s → e.identified s = true) :=
  linked_iff check_6af593f55ae3_1 e
set_option maxRecDepth 4096 in
example : tests check_6af593f55ae3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第一条（节选）　为加强无规定动物疫病区的建设管理，预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_788e56ce49a4_1 : Rule :=
  ⟨["加强无规定动物疫病区的建设管理", "预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_788e56ce49a4_1 (e : Review) :
    linked check_788e56ce49a4_1 e = true ↔ e.sameVersion = true ∧ check_788e56ce49a4_1.goals ≠ [] ∧
      (∀ g ∈ check_788e56ce49a4_1.goals, e.supported g = true) ∧
      (∀ s, check_788e56ce49a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_788e56ce49a4_1.background = some s → e.identified s = true) :=
  linked_iff check_788e56ce49a4_1 e
set_option maxRecDepth 4096 in
example : tests check_788e56ce49a4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第一条（节选）　为了预防和控制林业有害生物灾害，保护森林资源，维护生态安全，促进林业可持续发展
立法目的中相邻的多项目标
-/
def check_49e360636412_1 : Rule :=
  ⟨["预防和控制林业有害生物灾害", "保护森林资源", "维护生态安全", "促进林业可持续发展"], none, none⟩
theorem rule_49e360636412_1 (e : Review) :
    linked check_49e360636412_1 e = true ↔ e.sameVersion = true ∧ check_49e360636412_1.goals ≠ [] ∧
      (∀ g ∈ check_49e360636412_1.goals, e.supported g = true) ∧
      (∀ s, check_49e360636412_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_49e360636412_1.background = some s → e.identified s = true) :=
  linked_iff check_49e360636412_1 e
set_option maxRecDepth 4096 in
example : tests check_49e360636412_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，保障献血者和用血者的身体健康，推动和规范献血工作
立法目的中相邻的多项目标
-/
def check_470db5baf8b0_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者的身体健康", "推动和规范献血工作"], none, none⟩
theorem rule_470db5baf8b0_1 (e : Review) :
    linked check_470db5baf8b0_1 e = true ↔ e.sameVersion = true ∧ check_470db5baf8b0_1.goals ≠ [] ∧
      (∀ g ∈ check_470db5baf8b0_1.goals, e.supported g = true) ∧
      (∀ s, check_470db5baf8b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_470db5baf8b0_1.background = some s → e.identified s = true) :=
  linked_iff check_470db5baf8b0_1 e
set_option maxRecDepth 4096 in
example : tests check_470db5baf8b0_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第一条（节选）　为了保证生活饮用水（以下简称饮用水）卫生安全，保障人体健康
立法目的中相邻的多项目标
-/
def check_b95ea75c776f_1 : Rule :=
  ⟨["保证生活饮用水（以下简称饮用水）卫生安全", "保障人体健康"], none, none⟩
theorem rule_b95ea75c776f_1 (e : Review) :
    linked check_b95ea75c776f_1 e = true ↔ e.sameVersion = true ∧ check_b95ea75c776f_1.goals ≠ [] ∧
      (∀ g ∈ check_b95ea75c776f_1.goals, e.supported g = true) ∧
      (∀ s, check_b95ea75c776f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b95ea75c776f_1.background = some s → e.identified s = true) :=
  linked_iff check_b95ea75c776f_1 e
set_option maxRecDepth 4096 in
example : tests check_b95ea75c776f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第一条（节选）　保护公民身心健康，维护公共安全和社会秩序
立法目的中相邻的多项目标
-/
def check_d544f69c1a05_1 : Rule :=
  ⟨["保护公民身心健康", "维护公共安全和社会秩序"], none, none⟩
theorem rule_d544f69c1a05_1 (e : Review) :
    linked check_d544f69c1a05_1 e = true ↔ e.sameVersion = true ∧ check_d544f69c1a05_1.goals ≠ [] ∧
      (∀ g ∈ check_d544f69c1a05_1.goals, e.supported g = true) ∧
      (∀ s, check_d544f69c1a05_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d544f69c1a05_1.background = some s → e.identified s = true) :=
  linked_iff check_d544f69c1a05_1 e
set_option maxRecDepth 4096 in
example : tests check_d544f69c1a05_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第一条（节选）　为了预防、控制艾滋病的发生与流行，保障人体健康和公共卫生
立法目的中相邻的多项目标
-/
def check_5bf8b144e547_1 : Rule :=
  ⟨["预防、控制艾滋病的发生与流行", "保障人体健康和公共卫生"], none, none⟩
theorem rule_5bf8b144e547_1 (e : Review) :
    linked check_5bf8b144e547_1 e = true ↔ e.sameVersion = true ∧ check_5bf8b144e547_1.goals ≠ [] ∧
      (∀ g ∈ check_5bf8b144e547_1.goals, e.supported g = true) ∧
      (∀ s, check_5bf8b144e547_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5bf8b144e547_1.background = some s → e.identified s = true) :=
  linked_iff check_5bf8b144e547_1 e
set_option maxRecDepth 4096 in
example : tests check_5bf8b144e547_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第一条（节选）　为了防治辐射污染，保障环境安全和公众健康，加强辐射环境监督管理，促进辐射技术的利用和发展
立法目的中相邻的多项目标
-/
def check_480a04fad682_1 : Rule :=
  ⟨["防治辐射污染", "保障环境安全和公众健康", "加强辐射环境监督管理", "促进辐射技术的利用和发展"], none, none⟩
theorem rule_480a04fad682_1 (e : Review) :
    linked check_480a04fad682_1 e = true ↔ e.sameVersion = true ∧ check_480a04fad682_1.goals ≠ [] ∧
      (∀ g ∈ check_480a04fad682_1.goals, e.supported g = true) ∧
      (∀ s, check_480a04fad682_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_480a04fad682_1.background = some s → e.identified s = true) :=
  linked_iff check_480a04fad682_1 e
set_option maxRecDepth 4096 in
example : tests check_480a04fad682_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
