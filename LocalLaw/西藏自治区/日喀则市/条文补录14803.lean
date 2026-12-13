import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十五条（节选）　在雅鲁藏布江流域从事水产养殖应当保护水域生态环境，不得在干流和支流围栏围网网箱养殖、投肥投饵养殖。
同句分段核对义务与禁止
-/
def check_9b3688ca4533_35 : Rule :=
  ⟨⟨"在雅鲁藏布江流域从事水产养殖", .duty, "保护水域生态环境"⟩, ⟨"", .ban, "在干流和支流围栏围网网箱养殖、投肥投饵养殖"⟩⟩
theorem rule_9b3688ca4533_35 (a b : Evidence) :
    review check_9b3688ca4533_35 a b =
      (interpret check_9b3688ca4533_35.first.mode .yes, interpret check_9b3688ca4533_35.second.mode .yes) ↔
      (a.applies check_9b3688ca4533_35.first = .yes ∧ a.occurrence check_9b3688ca4533_35.first = .yes) ∧
      (b.applies check_9b3688ca4533_35.second = .yes ∧ b.occurrence check_9b3688ca4533_35.second = .yes) :=
  review_iff check_9b3688ca4533_35 a b
example : tests check_9b3688ca4533_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
