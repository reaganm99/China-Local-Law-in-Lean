import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第三十五条（节选）　在水库风景区内开展游憩观光、文化体验等活动应当符合有关规定，不得对水库工程设施、水资源水环境、水域岸线、水土保持等造成不利影响。
同句分段核对义务与禁止
-/
def check_92795730f937_35 : Rule :=
  ⟨⟨"在水库风景区内开展游憩观光、文化体验等活动", .duty, "符合有关规定"⟩, ⟨"", .ban, "对水库工程设施、水资源水环境、水域岸线、水土保持等造成不利影响"⟩⟩
theorem rule_92795730f937_35 (a b : Evidence) :
    review check_92795730f937_35 a b =
      (interpret check_92795730f937_35.first.mode .yes, interpret check_92795730f937_35.second.mode .yes) ↔
      (a.applies check_92795730f937_35.first = .yes ∧ a.occurrence check_92795730f937_35.first = .yes) ∧
      (b.applies check_92795730f937_35.second = .yes ∧ b.occurrence check_92795730f937_35.second = .yes) :=
  review_iff check_92795730f937_35 a b
example : tests check_92795730f937_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
