import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第十八条（节选）　业主决定对物业实施自行管理的，就保洁、安保、绿化等事项，可以由业主直接执行管理事务，也可以聘请人员进行管理，并公示物业服务事项、收费标准等内容。
相邻行为分别核对可选行为与可选行为
-/
def check_adebd5adb14a_18 : Rule :=
  ⟨⟨"业主决定对物业实施自行管理的，就保洁、安保、绿化等事项，", .option, "由业主直接执行管理事务"⟩, ⟨"也", .option, "聘请人员进行管理，并公示物业服务事项、收费标准等内容"⟩⟩
theorem rule_adebd5adb14a_18 (a b : Evidence) :
    review check_adebd5adb14a_18 a b =
      (interpret check_adebd5adb14a_18.first.mode .yes, interpret check_adebd5adb14a_18.second.mode .yes) ↔
      (a.applies check_adebd5adb14a_18.first = .yes ∧ a.occurrence check_adebd5adb14a_18.first = .yes) ∧
      (b.applies check_adebd5adb14a_18.second = .yes ∧ b.occurrence check_adebd5adb14a_18.second = .yes) :=
  review_iff check_adebd5adb14a_18 a b
example : tests check_adebd5adb14a_18 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第三十四条（节选）　业主、物业使用人改变住宅用途从事经营活动的，除遵守法律、法规以及管理规约规定外，应当经有利害关系的业主一致同意，但不得影响建筑安全、污染环境及损害利害关系人合法权益。
相邻行为分别核对义务与禁止
-/
def check_adebd5adb14a_34 : Rule :=
  ⟨⟨"业主、物业使用人改变住宅用途从事经营活动的，除遵守法律、法规以及管理规约规定外，", .duty, "经有利害关系的业主一致同意"⟩, ⟨"但", .ban, "影响建筑安全、污染环境及损害利害关系人合法权益"⟩⟩
theorem rule_adebd5adb14a_34 (a b : Evidence) :
    review check_adebd5adb14a_34 a b =
      (interpret check_adebd5adb14a_34.first.mode .yes, interpret check_adebd5adb14a_34.second.mode .yes) ↔
      (a.applies check_adebd5adb14a_34.first = .yes ∧ a.occurrence check_adebd5adb14a_34.first = .yes) ∧
      (b.applies check_adebd5adb14a_34.second = .yes ∧ b.occurrence check_adebd5adb14a_34.second = .yes) :=
  review_iff check_adebd5adb14a_34 a b
example : tests check_adebd5adb14a_34 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
