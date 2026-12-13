import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第二十二条（节选）　市和区人民政府在紧急情况下征用的抗灾物资应当及时返还，造成物资消耗或者损坏的应当依法给予补偿。
同句分段核对义务与义务
-/
def check_ecb1b01eda90_22 : Rule :=
  ⟨⟨"市和区人民政府在紧急情况下征用的抗灾物资", .duty, "及时返还"⟩, ⟨"造成物资消耗或者损坏的", .duty, "依法给予补偿"⟩⟩
theorem rule_ecb1b01eda90_22 (a b : Evidence) :
    review check_ecb1b01eda90_22 a b =
      (interpret check_ecb1b01eda90_22.first.mode .yes, interpret check_ecb1b01eda90_22.second.mode .yes) ↔
      (a.applies check_ecb1b01eda90_22.first = .yes ∧ a.occurrence check_ecb1b01eda90_22.first = .yes) ∧
      (b.applies check_ecb1b01eda90_22.second = .yes ∧ b.occurrence check_ecb1b01eda90_22.second = .yes) :=
  review_iff check_ecb1b01eda90_22 a b
example : tests check_ecb1b01eda90_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
