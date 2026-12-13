import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三十六条（节选）　新建、改建、扩建工业企业应当坚持低耗水项目优先，用水定额、用水工艺应当达到国内行业先进水平。
同句分段核对义务与义务
-/
def check_e74a124d20f1_36 : Rule :=
  ⟨⟨"新建、改建、扩建工业企业", .duty, "坚持低耗水项目优先"⟩, ⟨"用水定额、用水工艺", .duty, "达到国内行业先进水平"⟩⟩
theorem rule_e74a124d20f1_36 (a b : Evidence) :
    review check_e74a124d20f1_36 a b =
      (interpret check_e74a124d20f1_36.first.mode .yes, interpret check_e74a124d20f1_36.second.mode .yes) ↔
      (a.applies check_e74a124d20f1_36.first = .yes ∧ a.occurrence check_e74a124d20f1_36.first = .yes) ∧
      (b.applies check_e74a124d20f1_36.second = .yes ∧ b.occurrence check_e74a124d20f1_36.second = .yes) :=
  review_iff check_e74a124d20f1_36 a b
example : tests check_e74a124d20f1_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
