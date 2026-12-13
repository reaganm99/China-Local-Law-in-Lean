import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第八条（节选）　州、县人民政府应当将藏医医疗机构建设纳入医疗机构设置规划，按照国家和省有关规定举办藏医医疗机构，可以根据具体情况和发展改革需要，建立藏医医疗联合体。
相邻行为分别核对义务与可选行为
-/
def check_ce04c12af57f_8 : Rule :=
  ⟨⟨"州、县人民政府", .duty, "将藏医医疗机构建设纳入医疗机构设置规划，按照国家和省有关规定举办藏医医疗机构"⟩, ⟨"", .option, "根据具体情况和发展改革需要，建立藏医医疗联合体"⟩⟩
theorem rule_ce04c12af57f_8 (a b : Evidence) :
    review check_ce04c12af57f_8 a b =
      (interpret check_ce04c12af57f_8.first.mode .yes, interpret check_ce04c12af57f_8.second.mode .yes) ↔
      (a.applies check_ce04c12af57f_8.first = .yes ∧ a.occurrence check_ce04c12af57f_8.first = .yes) ∧
      (b.applies check_ce04c12af57f_8.second = .yes ∧ b.occurrence check_ce04c12af57f_8.second = .yes) :=
  review_iff check_ce04c12af57f_8 a b
example : tests check_ce04c12af57f_8 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
