import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第一条（节选）　为了加强出版物发行管理，发展和繁荣文化事业
立法目的中相邻的多项目标
-/
def check_4a241f85d914_1 : Rule :=
  ⟨["加强出版物发行管理", "发展和繁荣文化事业"], none, none⟩
theorem rule_4a241f85d914_1 (e : Review) :
    linked check_4a241f85d914_1 e = true ↔ e.sameVersion = true ∧ check_4a241f85d914_1.goals ≠ [] ∧
      (∀ g ∈ check_4a241f85d914_1.goals, e.supported g = true) ∧
      (∀ s, check_4a241f85d914_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a241f85d914_1.background = some s → e.identified s = true) :=
  linked_iff check_4a241f85d914_1 e
set_option maxRecDepth 4096 in
example : tests check_4a241f85d914_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业高质量发展
立法目的中相邻的多项目标
-/
def check_00325e101a4f_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业高质量发展"], none, none⟩
theorem rule_00325e101a4f_1 (e : Review) :
    linked check_00325e101a4f_1 e = true ↔ e.sameVersion = true ∧ check_00325e101a4f_1.goals ≠ [] ∧
      (∀ g ∈ check_00325e101a4f_1.goals, e.supported g = true) ∧
      (∀ s, check_00325e101a4f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_00325e101a4f_1.background = some s → e.identified s = true) :=
  linked_iff check_00325e101a4f_1 e
set_option maxRecDepth 4096 in
example : tests check_00325e101a4f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第一条（节选）　为了预防和控制包虫病的发生及传播，保障人体健康和公共卫生安全，推进健康青海建设
立法目的中相邻的多项目标
-/
def check_98067b9f4748_1 : Rule :=
  ⟨["预防和控制包虫病的发生及传播", "保障人体健康和公共卫生安全", "推进健康青海建设"], none, none⟩
theorem rule_98067b9f4748_1 (e : Review) :
    linked check_98067b9f4748_1 e = true ↔ e.sameVersion = true ∧ check_98067b9f4748_1.goals ≠ [] ∧
      (∀ g ∈ check_98067b9f4748_1.goals, e.supported g = true) ∧
      (∀ s, check_98067b9f4748_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_98067b9f4748_1.background = some s → e.identified s = true) :=
  linked_iff check_98067b9f4748_1 e
set_option maxRecDepth 4096 in
example : tests check_98067b9f4748_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_cb302f924219_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_cb302f924219_1 (e : Review) :
    linked check_cb302f924219_1 e = true ↔ e.sameVersion = true ∧ check_cb302f924219_1.goals ≠ [] ∧
      (∀ g ∈ check_cb302f924219_1.goals, e.supported g = true) ∧
      (∀ s, check_cb302f924219_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb302f924219_1.background = some s → e.identified s = true) :=
  linked_iff check_cb302f924219_1 e
set_option maxRecDepth 4096 in
example : tests check_cb302f924219_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障公众身体健康
立法目的中相邻的多项目标
-/
def check_0c10d2f0eeb1_1 : Rule :=
  ⟨["加强畜禽屠宰管理", "保证畜禽产品质量安全", "保障公众身体健康"], none, none⟩
theorem rule_0c10d2f0eeb1_1 (e : Review) :
    linked check_0c10d2f0eeb1_1 e = true ↔ e.sameVersion = true ∧ check_0c10d2f0eeb1_1.goals ≠ [] ∧
      (∀ g ∈ check_0c10d2f0eeb1_1.goals, e.supported g = true) ∧
      (∀ s, check_0c10d2f0eeb1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0c10d2f0eeb1_1.background = some s → e.identified s = true) :=
  linked_iff check_0c10d2f0eeb1_1 e
set_option maxRecDepth 4096 in
example : tests check_0c10d2f0eeb1_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_dc3f6704bba5_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_dc3f6704bba5_1 (e : Review) :
    linked check_dc3f6704bba5_1 e = true ↔ e.sameVersion = true ∧ check_dc3f6704bba5_1.goals ≠ [] ∧
      (∀ g ∈ check_dc3f6704bba5_1.goals, e.supported g = true) ∧
      (∀ s, check_dc3f6704bba5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dc3f6704bba5_1.background = some s → e.identified s = true) :=
  linked_iff check_dc3f6704bba5_1 e
set_option maxRecDepth 4096 in
example : tests check_dc3f6704bba5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第一条（节选）　为了有效预防、控制鼠疫的发生及传播，保障人体健康和生命安全，维护正常社会秩序
立法目的中相邻的多项目标
-/
def check_58cc30052bb3_1 : Rule :=
  ⟨["有效预防、控制鼠疫的发生及传播", "保障人体健康和生命安全", "维护正常社会秩序"], none, none⟩
theorem rule_58cc30052bb3_1 (e : Review) :
    linked check_58cc30052bb3_1 e = true ↔ e.sameVersion = true ∧ check_58cc30052bb3_1.goals ≠ [] ∧
      (∀ g ∈ check_58cc30052bb3_1.goals, e.supported g = true) ∧
      (∀ s, check_58cc30052bb3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_58cc30052bb3_1.background = some s → e.identified s = true) :=
  linked_iff check_58cc30052bb3_1 e
set_option maxRecDepth 4096 in
example : tests check_58cc30052bb3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
