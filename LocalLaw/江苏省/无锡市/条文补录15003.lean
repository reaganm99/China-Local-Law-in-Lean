import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十三条（节选）　献血者及其亲属需要优先用血的，血站应当通过用血费用核销等信息系统查明献血者献血量、用血者和献血者之间亲属关系；通过用血费用核销等信息系统无法查明的，血站应当核验。
同句分段核对义务与义务
-/
def check_9dd445fd9ce9_33 : Rule :=
  ⟨⟨"献血者及其亲属需要优先用血的，血站", .duty, "通过用血费用核销等信息系统查明献血者献血量、用血者和献血者之间亲属关系"⟩, ⟨"通过用血费用核销等信息系统无法查明的，血站", .duty, "核验"⟩⟩
theorem rule_9dd445fd9ce9_33 (a b : Evidence) :
    review check_9dd445fd9ce9_33 a b =
      (interpret check_9dd445fd9ce9_33.first.mode .yes, interpret check_9dd445fd9ce9_33.second.mode .yes) ↔
      (a.applies check_9dd445fd9ce9_33.first = .yes ∧ a.occurrence check_9dd445fd9ce9_33.first = .yes) ∧
      (b.applies check_9dd445fd9ce9_33.second = .yes ∧ b.occurrence check_9dd445fd9ce9_33.second = .yes) :=
  review_iff check_9dd445fd9ce9_33 a b
example : tests check_9dd445fd9ce9_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
