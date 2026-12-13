import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。
同句分段核对可选行为与可选行为
-/
def check_d7c735d0cee7_41 : Rule :=
  ⟨⟨"列入常务委员会会议审议的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由法制委员会向主任会议提出，主任会议", .option, "决定终止审议，并向常务委员会报告"⟩, ⟨"必要时，主任会议也", .option, "决定延期审议"⟩⟩
theorem rule_d7c735d0cee7_41 (a b : Evidence) :
    review check_d7c735d0cee7_41 a b =
      (interpret check_d7c735d0cee7_41.first.mode .yes, interpret check_d7c735d0cee7_41.second.mode .yes) ↔
      (a.applies check_d7c735d0cee7_41.first = .yes ∧ a.occurrence check_d7c735d0cee7_41.first = .yes) ∧
      (b.applies check_d7c735d0cee7_41.second = .yes ∧ b.occurrence check_d7c735d0cee7_41.second = .yes) :=
  review_iff check_d7c735d0cee7_41 a b
example : tests check_d7c735d0cee7_41 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
