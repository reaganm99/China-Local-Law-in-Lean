import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十五条（节选）　传统村落、民族村寨的村（居）民可以对保护范围内传统建筑、特色民居的日照、通风采光、节能保温、给排水、环境卫生等生活设施进行内部改造，完善生活功能，但不得破坏村落整体风貌。
相邻行为分别核对可选行为与禁止
-/
def check_d877b82cdf5d_25 : Rule :=
  ⟨⟨"传统村落、民族村寨的村（居）民", .option, "对保护范围内传统建筑、特色民居的日照、通风采光、节能保温、给排水、环境卫生等生活设施进行内部改造，完善生活功能"⟩, ⟨"但", .ban, "破坏村落整体风貌"⟩⟩
theorem rule_d877b82cdf5d_25 (a b : Evidence) :
    review check_d877b82cdf5d_25 a b =
      (interpret check_d877b82cdf5d_25.first.mode .yes, interpret check_d877b82cdf5d_25.second.mode .yes) ↔
      (a.applies check_d877b82cdf5d_25.first = .yes ∧ a.occurrence check_d877b82cdf5d_25.first = .yes) ∧
      (b.applies check_d877b82cdf5d_25.second = .yes ∧ b.occurrence check_d877b82cdf5d_25.second = .yes) :=
  review_iff check_d877b82cdf5d_25 a b
example : tests check_d877b82cdf5d_25 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
