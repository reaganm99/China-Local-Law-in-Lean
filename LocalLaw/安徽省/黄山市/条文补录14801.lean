import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第二十六条（节选）　任何单位和个人有权对不文明行为进行劝阻、制止，并可以向政务服务热线或者有关行政执法部门投诉、举报。
同句分段核对权利与可选行为
-/
def check_96bf4bd3dc1d_26 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对不文明行为进行劝阻、制止"⟩, ⟨"并", .option, "向政务服务热线或者有关行政执法部门投诉、举报"⟩⟩
theorem rule_96bf4bd3dc1d_26 (a b : Evidence) :
    review check_96bf4bd3dc1d_26 a b =
      (interpret check_96bf4bd3dc1d_26.first.mode .yes, interpret check_96bf4bd3dc1d_26.second.mode .yes) ↔
      (a.applies check_96bf4bd3dc1d_26.first = .yes ∧ a.occurrence check_96bf4bd3dc1d_26.first = .yes) ∧
      (b.applies check_96bf4bd3dc1d_26.second = .yes ∧ b.occurrence check_96bf4bd3dc1d_26.second = .yes) :=
  review_iff check_96bf4bd3dc1d_26 a b
example : tests check_96bf4bd3dc1d_26 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
