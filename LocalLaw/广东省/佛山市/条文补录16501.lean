import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十七条（节选）　任何单位和个人对获悉的非本市户籍人口居住信息应当予以保密，不得出售或者非法提供给他人。
并列分句核对义务与禁止
-/
def check_3f45855cd70b_17 : Rule :=
  ⟨⟨"任何单位和个人对获悉的非本市户籍人口居住信息", .duty, "予以保密"⟩, ⟨"", .ban, "出售或者非法提供给他人"⟩⟩
theorem rule_3f45855cd70b_17 (a b : Evidence) :
    review check_3f45855cd70b_17 a b =
      (interpret check_3f45855cd70b_17.first.mode .yes, interpret check_3f45855cd70b_17.second.mode .yes) ↔
      (a.applies check_3f45855cd70b_17.first = .yes ∧ a.occurrence check_3f45855cd70b_17.first = .yes) ∧
      (b.applies check_3f45855cd70b_17.second = .yes ∧ b.occurrence check_3f45855cd70b_17.second = .yes) :=
  review_iff check_3f45855cd70b_17 a b
example : tests check_3f45855cd70b_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
