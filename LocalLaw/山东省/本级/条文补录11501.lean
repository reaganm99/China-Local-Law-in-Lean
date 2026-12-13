import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第二十一条（节选）　省人民代表大会常务委员会讨论、决定重大事项的有关情况，应当向省人民代表大会代表通报，并向社会公布，但是涉及国家秘密、商业秘密和个人隐私的除外。
义务分支的明文例外
-/
def check_015d39ae1895_21 : Rule :=
  ⟨"省人民代表大会常务委员会讨论、决定重大事项的有关情况，应当向省人民代表大会代表通报，并向社会公布，但是涉及国家秘密、商业秘密和个人隐私的除外。", "省人民代表大会常务委员会讨论、决定重大事项的有关情况，应当向省人民代表大会代表通报，并向社会公布", "涉及国家秘密、商业秘密和个人隐私的", .duty⟩
theorem rule_015d39ae1895_21 (e : Evidence) :
    (review check_015d39ae1895_21 e = .setAside ↔ e.generalCase check_015d39ae1895_21.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_015d39ae1895_21.exception = .yes) ∧
    (e.generalCase check_015d39ae1895_21.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_015d39ae1895_21.exception = .no → review check_015d39ae1895_21 e = active check_015d39ae1895_21 e) :=
  ⟨exception_iff check_015d39ae1895_21 e, ordinary check_015d39ae1895_21 e⟩
example : tests check_015d39ae1895_21 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十七条（节选）　除健康检查外，幼儿园不得对儿童进行任何形式的考试或者测查。
禁止分支的明文例外
-/
def check_1aa457435d95_37 : Rule :=
  ⟨"除健康检查外，幼儿园不得对儿童进行任何形式的考试或者测查。", "幼儿园不得对儿童进行任何形式的考试或者测查", "健康检查", .ban⟩
theorem rule_1aa457435d95_37 (e : Evidence) :
    (review check_1aa457435d95_37 e = .setAside ↔ e.generalCase check_1aa457435d95_37.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_1aa457435d95_37.exception = .yes) ∧
    (e.generalCase check_1aa457435d95_37.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_1aa457435d95_37.exception = .no → review check_1aa457435d95_37 e = active check_1aa457435d95_37 e) :=
  ⟨exception_iff check_1aa457435d95_37 e, ordinary check_1aa457435d95_37 e⟩
example : tests check_1aa457435d95_37 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
