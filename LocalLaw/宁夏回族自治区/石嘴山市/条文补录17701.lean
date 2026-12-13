import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第八条（节选）　市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_0230585ca992_8 : Rule :=
  ⟨⟨"市人民代表大会闭会期间，常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_0230585ca992_8 (a b : Evidence) :
    review check_0230585ca992_8 a b =
      (interpret check_0230585ca992_8.first.mode .yes, interpret check_0230585ca992_8.second.mode .yes) ↔
      (a.applies check_0230585ca992_8.first = .yes ∧ a.occurrence check_0230585ca992_8.first = .yes) ∧
      (b.applies check_0230585ca992_8.second = .yes ∧ b.occurrence check_0230585ca992_8.second = .yes) :=
  review_iff check_0230585ca992_8 a b
example : tests check_0230585ca992_8 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
