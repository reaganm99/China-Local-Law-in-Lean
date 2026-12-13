import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第四十条（节选）　对于违反本条例规定的行为，任何单位和个人均有权劝阻、制止，并可以向爱国卫生工作机构或者有关行政管理部门举报。
相邻行为分别核对权利与可选行为
-/
def check_0efe65f382f1_40 : Rule :=
  ⟨⟨"对于违反本条例规定的行为，任何单位和个人均", .right, "劝阻、制止"⟩, ⟨"并", .option, "向爱国卫生工作机构或者有关行政管理部门举报"⟩⟩
theorem rule_0efe65f382f1_40 (a b : Evidence) :
    review check_0efe65f382f1_40 a b =
      (interpret check_0efe65f382f1_40.first.mode .yes, interpret check_0efe65f382f1_40.second.mode .yes) ↔
      (a.applies check_0efe65f382f1_40.first = .yes ∧ a.occurrence check_0efe65f382f1_40.first = .yes) ∧
      (b.applies check_0efe65f382f1_40.second = .yes ∧ b.occurrence check_0efe65f382f1_40.second = .yes) :=
  review_iff check_0efe65f382f1_40 a b
example : tests check_0efe65f382f1_40 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
