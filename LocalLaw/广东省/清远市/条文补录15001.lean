import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第十条（节选）　责任人可以自行履行市容和环境卫生责任区责任，也可以委托他人履行。
同句分段核对可选行为与可选行为
-/
def check_e48ce5b602c7_10 : Rule :=
  ⟨⟨"责任人", .option, "自行履行市容和环境卫生责任区责任"⟩, ⟨"也", .option, "委托他人履行"⟩⟩
theorem rule_e48ce5b602c7_10 (a b : Evidence) :
    review check_e48ce5b602c7_10 a b =
      (interpret check_e48ce5b602c7_10.first.mode .yes, interpret check_e48ce5b602c7_10.second.mode .yes) ↔
      (a.applies check_e48ce5b602c7_10.first = .yes ∧ a.occurrence check_e48ce5b602c7_10.first = .yes) ∧
      (b.applies check_e48ce5b602c7_10.second = .yes ∧ b.occurrence check_e48ce5b602c7_10.second = .yes) :=
  review_iff check_e48ce5b602c7_10 a b
example : tests check_e48ce5b602c7_10 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
