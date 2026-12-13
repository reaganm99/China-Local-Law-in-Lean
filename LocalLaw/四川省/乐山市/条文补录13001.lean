import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十四条（节选）　市、县级人民政府自然资源和规划主管部门应当将海绵城市建设主要指标纳入规划条件，未将海绵城市建设主要指标纳入规划条件的地块不得供应。
同句分段核对义务与禁止
-/
def check_0388459e1c40_14 : Rule :=
  ⟨⟨"市、县级人民政府自然资源和规划主管部门", .duty, "将海绵城市建设主要指标纳入规划条件"⟩, ⟨"未将海绵城市建设主要指标纳入规划条件的地块", .ban, "供应"⟩⟩
theorem rule_0388459e1c40_14 (a b : Evidence) :
    review check_0388459e1c40_14 a b =
      (interpret check_0388459e1c40_14.first.mode .yes, interpret check_0388459e1c40_14.second.mode .yes) ↔
      (a.applies check_0388459e1c40_14.first = .yes ∧ a.occurrence check_0388459e1c40_14.first = .yes) ∧
      (b.applies check_0388459e1c40_14.second = .yes ∧ b.occurrence check_0388459e1c40_14.second = .yes) :=
  review_iff check_0388459e1c40_14 a b
example : tests check_0388459e1c40_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
