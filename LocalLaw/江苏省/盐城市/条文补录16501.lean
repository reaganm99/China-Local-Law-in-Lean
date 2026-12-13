import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十八条（节选）　城市道路停车泊位内的机动车受损或者车内财物丢失的，机动车所有人可以向机动车投保的保险公司要求赔偿或者报警处理，负责城市道路停车泊位日常管理的单位应当提供必要的协助。
并列分句核对可选行为与义务
-/
def check_03b784ddc9c4_38 : Rule :=
  ⟨⟨"城市道路停车泊位内的机动车受损或者车内财物丢失的，机动车所有人", .option, "向机动车投保的保险公司要求赔偿或者报警处理"⟩, ⟨"负责城市道路停车泊位日常管理的单位", .duty, "提供必要的协助"⟩⟩
theorem rule_03b784ddc9c4_38 (a b : Evidence) :
    review check_03b784ddc9c4_38 a b =
      (interpret check_03b784ddc9c4_38.first.mode .yes, interpret check_03b784ddc9c4_38.second.mode .yes) ↔
      (a.applies check_03b784ddc9c4_38.first = .yes ∧ a.occurrence check_03b784ddc9c4_38.first = .yes) ∧
      (b.applies check_03b784ddc9c4_38.second = .yes ∧ b.occurrence check_03b784ddc9c4_38.second = .yes) :=
  review_iff check_03b784ddc9c4_38 a b
example : tests check_03b784ddc9c4_38 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十五条（节选）　楼层内清扫出的建筑垃圾，应当密封清运，不得高空抛撒。
并列分句核对义务与禁止
-/
def check_7cea6337b33b_15 : Rule :=
  ⟨⟨"楼层内清扫出的建筑垃圾，", .duty, "密封清运"⟩, ⟨"", .ban, "高空抛撒"⟩⟩
theorem rule_7cea6337b33b_15 (a b : Evidence) :
    review check_7cea6337b33b_15 a b =
      (interpret check_7cea6337b33b_15.first.mode .yes, interpret check_7cea6337b33b_15.second.mode .yes) ↔
      (a.applies check_7cea6337b33b_15.first = .yes ∧ a.occurrence check_7cea6337b33b_15.first = .yes) ∧
      (b.applies check_7cea6337b33b_15.second = .yes ∧ b.occurrence check_7cea6337b33b_15.second = .yes) :=
  review_iff check_7cea6337b33b_15 a b
example : tests check_7cea6337b33b_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
