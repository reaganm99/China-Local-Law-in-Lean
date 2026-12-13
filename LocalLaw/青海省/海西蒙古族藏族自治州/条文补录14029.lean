import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十七条（节选）　建筑物、构筑物风格、造型、色彩必须符合城镇控制性详细规划及城镇设计，应当保持与周边环境的协调统一。
同句分段核对义务与义务
-/
def check_0a398d4df8c8_17 : Rule :=
  ⟨⟨"建筑物、构筑物风格、造型、色彩", .duty, "符合城镇控制性详细规划及城镇设计"⟩, ⟨"", .duty, "保持与周边环境的协调统一"⟩⟩
theorem rule_0a398d4df8c8_17 (a b : Evidence) :
    review check_0a398d4df8c8_17 a b =
      (interpret check_0a398d4df8c8_17.first.mode .yes, interpret check_0a398d4df8c8_17.second.mode .yes) ↔
      (a.applies check_0a398d4df8c8_17.first = .yes ∧ a.occurrence check_0a398d4df8c8_17.first = .yes) ∧
      (b.applies check_0a398d4df8c8_17.second = .yes ∧ b.occurrence check_0a398d4df8c8_17.second = .yes) :=
  review_iff check_0a398d4df8c8_17 a b
example : tests check_0a398d4df8c8_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三十三条（节选）　城镇内从事餐饮服务的单位和个人应当使用清洁能源；有固定经营场所的应当安装油烟净化装置，并保证油烟达标排放。
同句分段核对义务与义务
-/
def check_0a398d4df8c8_33 : Rule :=
  ⟨⟨"城镇内从事餐饮服务的单位和个人", .duty, "使用清洁能源"⟩, ⟨"有固定经营场所的", .duty, "安装油烟净化装置，并保证油烟达标排放"⟩⟩
theorem rule_0a398d4df8c8_33 (a b : Evidence) :
    review check_0a398d4df8c8_33 a b =
      (interpret check_0a398d4df8c8_33.first.mode .yes, interpret check_0a398d4df8c8_33.second.mode .yes) ↔
      (a.applies check_0a398d4df8c8_33.first = .yes ∧ a.occurrence check_0a398d4df8c8_33.first = .yes) ∧
      (b.applies check_0a398d4df8c8_33.second = .yes ∧ b.occurrence check_0a398d4df8c8_33.second = .yes) :=
  review_iff check_0a398d4df8c8_33 a b
example : tests check_0a398d4df8c8_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十七条（节选）　有关单位和个人应当支持配合监督检查，不得妨碍与阻挠监督检查人员依法执行公务。
同句分段核对义务与禁止
-/
def check_bbb4d94bbf9f_17 : Rule :=
  ⟨⟨"有关单位和个人", .duty, "支持配合监督检查"⟩, ⟨"", .ban, "妨碍与阻挠监督检查人员依法执行公务"⟩⟩
theorem rule_bbb4d94bbf9f_17 (a b : Evidence) :
    review check_bbb4d94bbf9f_17 a b =
      (interpret check_bbb4d94bbf9f_17.first.mode .yes, interpret check_bbb4d94bbf9f_17.second.mode .yes) ↔
      (a.applies check_bbb4d94bbf9f_17.first = .yes ∧ a.occurrence check_bbb4d94bbf9f_17.first = .yes) ∧
      (b.applies check_bbb4d94bbf9f_17.second = .yes ∧ b.occurrence check_bbb4d94bbf9f_17.second = .yes) :=
  review_iff check_bbb4d94bbf9f_17 a b
example : tests check_bbb4d94bbf9f_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
