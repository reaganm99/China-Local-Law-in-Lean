import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十六条（节选）　本人因身体等特殊原因不能自主完成登记的，可以委托其亲属代为登记，户籍所在地乡镇人民政府、街道办事处应当核实相关情况，并协助完成登记。
同句分段核对可选行为与义务
-/
def check_968c326561c4_16 : Rule :=
  ⟨⟨"本人因身体等特殊原因不能自主完成登记的，", .option, "委托其亲属代为登记"⟩, ⟨"户籍所在地乡镇人民政府、街道办事处", .duty, "核实相关情况，并协助完成登记"⟩⟩
theorem rule_968c326561c4_16 (a b : Evidence) :
    review check_968c326561c4_16 a b =
      (interpret check_968c326561c4_16.first.mode .yes, interpret check_968c326561c4_16.second.mode .yes) ↔
      (a.applies check_968c326561c4_16.first = .yes ∧ a.occurrence check_968c326561c4_16.first = .yes) ∧
      (b.applies check_968c326561c4_16.second = .yes ∧ b.occurrence check_968c326561c4_16.second = .yes) :=
  review_iff check_968c326561c4_16 a b
example : tests check_968c326561c4_16 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
