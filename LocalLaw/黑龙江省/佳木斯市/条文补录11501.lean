import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，应当在常务委员会议第一次审议后，将法规草案修改文稿向市人民代表大会代表以及有关部门和专家、基层立法联系点等征求意见，并向社会公布，但是经主任会议决定不公布的除外。
义务分支的明文例外
-/
def check_90be3d8a3bbb_47 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，应当在常务委员会议第一次审议后，将法规草案修改文稿向市人民代表大会代表以及有关部门和专家、基层立法联系点等征求意见，并向社会公布，但是经主任会议决定不公布的除外。", "列入常务委员会会议议程的法规案，应当在常务委员会议第一次审议后，将法规草案修改文稿向市人民代表大会代表以及有关部门和专家、基层立法联系点等征求意见，并向社会公布", "经主任会议决定不公布的", .duty⟩
theorem rule_90be3d8a3bbb_47 (e : Evidence) :
    (review check_90be3d8a3bbb_47 e = .setAside ↔ e.generalCase check_90be3d8a3bbb_47.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_90be3d8a3bbb_47.exception = .yes) ∧
    (e.generalCase check_90be3d8a3bbb_47.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_90be3d8a3bbb_47.exception = .no → review check_90be3d8a3bbb_47 e = active check_90be3d8a3bbb_47 e) :=
  ⟨exception_iff check_90be3d8a3bbb_47 e, ordinary check_90be3d8a3bbb_47 e⟩
example : tests check_90be3d8a3bbb_47 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十三条（节选）　在城市市区内不得饲养鸡、鸭、鹅、兔、猪、羊、牛等家禽家畜，因教学、科研及其他特殊需要饲养的除外。
禁止分支的明文例外
-/
def check_a084b2183d8e_23 : Rule :=
  ⟨"在城市市区内不得饲养鸡、鸭、鹅、兔、猪、羊、牛等家禽家畜，因教学、科研及其他特殊需要饲养的除外。", "在城市市区内不得饲养鸡、鸭、鹅、兔、猪、羊、牛等家禽家畜", "因教学、科研及其他特殊需要饲养的", .ban⟩
theorem rule_a084b2183d8e_23 (e : Evidence) :
    (review check_a084b2183d8e_23 e = .setAside ↔ e.generalCase check_a084b2183d8e_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a084b2183d8e_23.exception = .yes) ∧
    (e.generalCase check_a084b2183d8e_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a084b2183d8e_23.exception = .no → review check_a084b2183d8e_23 e = active check_a084b2183d8e_23 e) :=
  ⟨exception_iff check_a084b2183d8e_23 e, ordinary check_a084b2183d8e_23 e⟩
example : tests check_a084b2183d8e_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
