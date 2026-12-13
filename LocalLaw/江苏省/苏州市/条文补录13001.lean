import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第二十六条（节选）　旅游者有权自主选择旅游产品和服务，有权拒绝旅游经营者的强制交易行为。
同句分段核对权利与权利
-/
def check_9154d71e5356_26 : Rule :=
  ⟨⟨"旅游者", .right, "自主选择旅游产品和服务"⟩, ⟨"", .right, "拒绝旅游经营者的强制交易行为"⟩⟩
theorem rule_9154d71e5356_26 (a b : Evidence) :
    review check_9154d71e5356_26 a b =
      (interpret check_9154d71e5356_26.first.mode .yes, interpret check_9154d71e5356_26.second.mode .yes) ↔
      (a.applies check_9154d71e5356_26.first = .yes ∧ a.occurrence check_9154d71e5356_26.first = .yes) ∧
      (b.applies check_9154d71e5356_26.second = .yes ∧ b.occurrence check_9154d71e5356_26.second = .yes) :=
  review_iff check_9154d71e5356_26 a b
example : tests check_9154d71e5356_26 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第二十九条（节选）　再生水管道、水箱、出水口等外部设施表面应当有明显标识，管道不得与公共供水管道交叉连接。
同句分段核对义务与禁止
-/
def check_768ada05973f_29 : Rule :=
  ⟨⟨"再生水管道、水箱、出水口等外部设施表面", .duty, "有明显标识"⟩, ⟨"管道", .ban, "与公共供水管道交叉连接"⟩⟩
theorem rule_768ada05973f_29 (a b : Evidence) :
    review check_768ada05973f_29 a b =
      (interpret check_768ada05973f_29.first.mode .yes, interpret check_768ada05973f_29.second.mode .yes) ↔
      (a.applies check_768ada05973f_29.first = .yes ∧ a.occurrence check_768ada05973f_29.first = .yes) ∧
      (b.applies check_768ada05973f_29.second = .yes ∧ b.occurrence check_768ada05973f_29.second = .yes) :=
  review_iff check_768ada05973f_29 a b
example : tests check_768ada05973f_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
