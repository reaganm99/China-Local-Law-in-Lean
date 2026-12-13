import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十七条（节选）　犬只尸体应当进行无害化处理，任何单位和个人不得擅自处理。
同句分段核对义务与禁止
-/
def check_bac08cd5f46c_27 : Rule :=
  ⟨⟨"犬只尸体", .duty, "进行无害化处理"⟩, ⟨"任何单位和个人", .ban, "擅自处理"⟩⟩
theorem rule_bac08cd5f46c_27 (a b : Evidence) :
    review check_bac08cd5f46c_27 a b =
      (interpret check_bac08cd5f46c_27.first.mode .yes, interpret check_bac08cd5f46c_27.second.mode .yes) ↔
      (a.applies check_bac08cd5f46c_27.first = .yes ∧ a.occurrence check_bac08cd5f46c_27.first = .yes) ∧
      (b.applies check_bac08cd5f46c_27.second = .yes ∧ b.occurrence check_bac08cd5f46c_27.second = .yes) :=
  review_iff check_bac08cd5f46c_27 a b
example : tests check_bac08cd5f46c_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十二条（节选）　配建、增建的停车位（库）应当与主体工程同步投入使用，不得擅自停止使用或者改作他用。
同句分段核对义务与禁止
-/
def check_ee8032f9c823_22 : Rule :=
  ⟨⟨"配建、增建的停车位（库）", .duty, "与主体工程同步投入使用"⟩, ⟨"", .ban, "擅自停止使用或者改作他用"⟩⟩
theorem rule_ee8032f9c823_22 (a b : Evidence) :
    review check_ee8032f9c823_22 a b =
      (interpret check_ee8032f9c823_22.first.mode .yes, interpret check_ee8032f9c823_22.second.mode .yes) ↔
      (a.applies check_ee8032f9c823_22.first = .yes ∧ a.occurrence check_ee8032f9c823_22.first = .yes) ∧
      (b.applies check_ee8032f9c823_22.second = .yes ∧ b.occurrence check_ee8032f9c823_22.second = .yes) :=
  review_iff check_ee8032f9c823_22 a b
example : tests check_ee8032f9c823_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十一条（节选）　城市管理部门发现应当由其他部门查处的违法行为，应当及时告知或者移送有关部门。
同句分段核对义务与义务
-/
def check_ee8032f9c823_31 : Rule :=
  ⟨⟨"城市管理部门发现", .duty, "由其他部门查处的违法行为"⟩, ⟨"", .duty, "及时告知或者移送有关部门"⟩⟩
theorem rule_ee8032f9c823_31 (a b : Evidence) :
    review check_ee8032f9c823_31 a b =
      (interpret check_ee8032f9c823_31.first.mode .yes, interpret check_ee8032f9c823_31.second.mode .yes) ↔
      (a.applies check_ee8032f9c823_31.first = .yes ∧ a.occurrence check_ee8032f9c823_31.first = .yes) ∧
      (b.applies check_ee8032f9c823_31.second = .yes ∧ b.occurrence check_ee8032f9c823_31.second = .yes) :=
  review_iff check_ee8032f9c823_31 a b
example : tests check_ee8032f9c823_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
