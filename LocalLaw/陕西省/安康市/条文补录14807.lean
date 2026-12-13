import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第八条（节选）　任何单位和个人有权对生态文明违法行为进行劝阻，并可以向生态环境行政主管部门或者其他负有环境保护监督管理职责的部门投诉举报。
同句分段核对权利与可选行为
-/
def check_5d7e0c0b3893_8 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对生态文明违法行为进行劝阻"⟩, ⟨"并", .option, "向生态环境行政主管部门或者其他负有环境保护监督管理职责的部门投诉举报"⟩⟩
theorem rule_5d7e0c0b3893_8 (a b : Evidence) :
    review check_5d7e0c0b3893_8 a b =
      (interpret check_5d7e0c0b3893_8.first.mode .yes, interpret check_5d7e0c0b3893_8.second.mode .yes) ↔
      (a.applies check_5d7e0c0b3893_8.first = .yes ∧ a.occurrence check_5d7e0c0b3893_8.first = .yes) ∧
      (b.applies check_5d7e0c0b3893_8.second = .yes ∧ b.occurrence check_5d7e0c0b3893_8.second = .yes) :=
  review_iff check_5d7e0c0b3893_8 a b
example : tests check_5d7e0c0b3893_8 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
