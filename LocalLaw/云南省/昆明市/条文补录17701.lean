import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二十条（节选）　相关行政管理部门收容、没收的犬只应当统一送犬只留检所，不得自行处置。
相邻行为分别核对义务与禁止
-/
def check_989a2c6474d8_20 : Rule :=
  ⟨⟨"相关行政管理部门收容、没收的犬只", .duty, "统一送犬只留检所"⟩, ⟨"", .ban, "自行处置"⟩⟩
theorem rule_989a2c6474d8_20 (a b : Evidence) :
    review check_989a2c6474d8_20 a b =
      (interpret check_989a2c6474d8_20.first.mode .yes, interpret check_989a2c6474d8_20.second.mode .yes) ↔
      (a.applies check_989a2c6474d8_20.first = .yes ∧ a.occurrence check_989a2c6474d8_20.first = .yes) ∧
      (b.applies check_989a2c6474d8_20.second = .yes ∧ b.occurrence check_989a2c6474d8_20.second = .yes) :=
  review_iff check_989a2c6474d8_20 a b
example : tests check_989a2c6474d8_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第二十八条（节选）　储存、装卸和运输生猪产品的容器、工具和设备应当安全、无害，保持清洁，防止生猪产品污染，并符合保证生猪产品安全所需的温度等要求，不得将生猪产品与有毒、有害物品一同储存、运输。
相邻行为分别核对义务与禁止
-/
def check_a2b58e7ec9d4_28 : Rule :=
  ⟨⟨"储存、装卸和运输生猪产品的容器、工具和设备", .duty, "安全、无害，保持清洁，防止生猪产品污染，并符合保证生猪产品安全所需的温度等要求"⟩, ⟨"", .ban, "将生猪产品与有毒、有害物品一同储存、运输"⟩⟩
theorem rule_a2b58e7ec9d4_28 (a b : Evidence) :
    review check_a2b58e7ec9d4_28 a b =
      (interpret check_a2b58e7ec9d4_28.first.mode .yes, interpret check_a2b58e7ec9d4_28.second.mode .yes) ↔
      (a.applies check_a2b58e7ec9d4_28.first = .yes ∧ a.occurrence check_a2b58e7ec9d4_28.first = .yes) ∧
      (b.applies check_a2b58e7ec9d4_28.second = .yes ∧ b.occurrence check_a2b58e7ec9d4_28.second = .yes) :=
  review_iff check_a2b58e7ec9d4_28 a b
example : tests check_a2b58e7ec9d4_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十二条（节选）　城市道路临时停车泊位，应当由公安机关交通管理部门设置，其他单位和个人不得擅自设置、占用、撤销道路临时停车泊位，或者在临时停车泊位内设置停车障碍。
相邻行为分别核对义务与禁止
-/
def check_fbea430a187b_22 : Rule :=
  ⟨⟨"城市道路临时停车泊位，", .duty, "由公安机关交通管理部门设置"⟩, ⟨"其他单位和个人", .ban, "擅自设置、占用、撤销道路临时停车泊位，或者在临时停车泊位内设置停车障碍"⟩⟩
theorem rule_fbea430a187b_22 (a b : Evidence) :
    review check_fbea430a187b_22 a b =
      (interpret check_fbea430a187b_22.first.mode .yes, interpret check_fbea430a187b_22.second.mode .yes) ↔
      (a.applies check_fbea430a187b_22.first = .yes ∧ a.occurrence check_fbea430a187b_22.first = .yes) ∧
      (b.applies check_fbea430a187b_22.second = .yes ∧ b.occurrence check_fbea430a187b_22.second = .yes) :=
  review_iff check_fbea430a187b_22 a b
example : tests check_fbea430a187b_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
