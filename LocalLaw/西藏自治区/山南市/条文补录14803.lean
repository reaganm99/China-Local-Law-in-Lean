import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十一条（节选）　在雅鲁藏布江流域从事水产养殖应当保护水域生态环境，不得在干流和支流围栏围网网箱养殖、投肥投饵养殖。
同句分段核对义务与禁止
-/
def check_c45053ce1cc2_31 : Rule :=
  ⟨⟨"在雅鲁藏布江流域从事水产养殖", .duty, "保护水域生态环境"⟩, ⟨"", .ban, "在干流和支流围栏围网网箱养殖、投肥投饵养殖"⟩⟩
theorem rule_c45053ce1cc2_31 (a b : Evidence) :
    review check_c45053ce1cc2_31 a b =
      (interpret check_c45053ce1cc2_31.first.mode .yes, interpret check_c45053ce1cc2_31.second.mode .yes) ↔
      (a.applies check_c45053ce1cc2_31.first = .yes ∧ a.occurrence check_c45053ce1cc2_31.first = .yes) ∧
      (b.applies check_c45053ce1cc2_31.second = .yes ∧ b.occurrence check_c45053ce1cc2_31.second = .yes) :=
  review_iff check_c45053ce1cc2_31 a b
example : tests check_c45053ce1cc2_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
