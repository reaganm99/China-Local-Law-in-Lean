import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第八条（节选）　公安机关交通管理部门应当在城市道路内施划城市道路停车泊位，其他单位或者个人不得擅自施划或者阻挠、妨碍公安机关交通管理部门施划。
并列分句核对义务与禁止
-/
def check_c5f4d9d4e108_8 : Rule :=
  ⟨⟨"公安机关交通管理部门", .duty, "在城市道路内施划城市道路停车泊位"⟩, ⟨"其他单位或者个人", .ban, "擅自施划或者阻挠、妨碍公安机关交通管理部门施划"⟩⟩
theorem rule_c5f4d9d4e108_8 (a b : Evidence) :
    review check_c5f4d9d4e108_8 a b =
      (interpret check_c5f4d9d4e108_8.first.mode .yes, interpret check_c5f4d9d4e108_8.second.mode .yes) ↔
      (a.applies check_c5f4d9d4e108_8.first = .yes ∧ a.occurrence check_c5f4d9d4e108_8.first = .yes) ∧
      (b.applies check_c5f4d9d4e108_8.second = .yes ∧ b.occurrence check_c5f4d9d4e108_8.second = .yes) :=
  review_iff check_c5f4d9d4e108_8 a b
example : tests check_c5f4d9d4e108_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
