import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第二十二条（节选）　规划许可机关作出规划许可前，可以委托具有相应资质的机构对建设单位或者个人提交的材料进行技术审查，但是不得向建设单位或者个人收取费用。
相邻行为分别核对可选行为与禁止
-/
def check_a828623c4362_22 : Rule :=
  ⟨⟨"规划许可机关作出规划许可前，", .option, "委托具有相应资质的机构对建设单位或者个人提交的材料进行技术审查"⟩, ⟨"但是", .ban, "向建设单位或者个人收取费用"⟩⟩
theorem rule_a828623c4362_22 (a b : Evidence) :
    review check_a828623c4362_22 a b =
      (interpret check_a828623c4362_22.first.mode .yes, interpret check_a828623c4362_22.second.mode .yes) ↔
      (a.applies check_a828623c4362_22.first = .yes ∧ a.occurrence check_a828623c4362_22.first = .yes) ∧
      (b.applies check_a828623c4362_22.second = .yes ∧ b.occurrence check_a828623c4362_22.second = .yes) :=
  review_iff check_a828623c4362_22 a b
example : tests check_a828623c4362_22 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
