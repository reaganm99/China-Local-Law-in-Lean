import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十条（节选）　市人民代表大会常务委员会可以授权主任会议在地方性法规报请批准过程中，对个别文字进行修改，但是不得改变立法原意。
相邻行为分别核对可选行为与禁止
-/
def check_463c8cd5aa99_70 : Rule :=
  ⟨⟨"市人民代表大会常务委员会", .option, "授权主任会议在地方性法规报请批准过程中，对个别文字进行修改"⟩, ⟨"但是", .ban, "改变立法原意"⟩⟩
theorem rule_463c8cd5aa99_70 (a b : Evidence) :
    review check_463c8cd5aa99_70 a b =
      (interpret check_463c8cd5aa99_70.first.mode .yes, interpret check_463c8cd5aa99_70.second.mode .yes) ↔
      (a.applies check_463c8cd5aa99_70.first = .yes ∧ a.occurrence check_463c8cd5aa99_70.first = .yes) ∧
      (b.applies check_463c8cd5aa99_70.second = .yes ∧ b.occurrence check_463c8cd5aa99_70.second = .yes) :=
  review_iff check_463c8cd5aa99_70 a b
example : tests check_463c8cd5aa99_70 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
