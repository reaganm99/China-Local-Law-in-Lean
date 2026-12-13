import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十条（节选）　公民有权对不文明行为进行劝阻，并向有关执法部门报告，行为人应当听从劝阻。
同句分段核对权利与义务
-/
def check_e38a1a1b5c30_10 : Rule :=
  ⟨⟨"公民", .right, "对不文明行为进行劝阻，并向有关执法部门报告"⟩, ⟨"行为人", .duty, "听从劝阻"⟩⟩
theorem rule_e38a1a1b5c30_10 (a b : Evidence) :
    review check_e38a1a1b5c30_10 a b =
      (interpret check_e38a1a1b5c30_10.first.mode .yes, interpret check_e38a1a1b5c30_10.second.mode .yes) ↔
      (a.applies check_e38a1a1b5c30_10.first = .yes ∧ a.occurrence check_e38a1a1b5c30_10.first = .yes) ∧
      (b.applies check_e38a1a1b5c30_10.second = .yes ∧ b.occurrence check_e38a1a1b5c30_10.second = .yes) :=
  review_iff check_e38a1a1b5c30_10 a b
example : tests check_e38a1a1b5c30_10 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
