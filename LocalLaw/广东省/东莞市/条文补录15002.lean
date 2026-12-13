import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十一条（节选）　因开展临街树木、绿篱、花坛（池）、草坪的栽培、整修或者其他绿化作业产生的渣土、枝叶等绿化废弃物，作业单位应当及时清理，不得擅自堆放、随意倾倒或者露天焚烧。
同句分段核对义务与禁止
-/
def check_fa0e74f8f417_31 : Rule :=
  ⟨⟨"因开展临街树木、绿篱、花坛（池）、草坪的栽培、整修或者其他绿化作业产生的渣土、枝叶等绿化废弃物，作业单位", .duty, "及时清理"⟩, ⟨"", .ban, "擅自堆放、随意倾倒或者露天焚烧"⟩⟩
theorem rule_fa0e74f8f417_31 (a b : Evidence) :
    review check_fa0e74f8f417_31 a b =
      (interpret check_fa0e74f8f417_31.first.mode .yes, interpret check_fa0e74f8f417_31.second.mode .yes) ↔
      (a.applies check_fa0e74f8f417_31.first = .yes ∧ a.occurrence check_fa0e74f8f417_31.first = .yes) ∧
      (b.applies check_fa0e74f8f417_31.second = .yes ∧ b.occurrence check_fa0e74f8f417_31.second = .yes) :=
  review_iff check_fa0e74f8f417_31 a b
example : tests check_fa0e74f8f417_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
