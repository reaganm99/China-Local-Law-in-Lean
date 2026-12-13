import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十四条（节选）　鼓励举报违反《中华人民共和国预防未成年人犯罪法》《中华人民共和国未成年人保护法》和本条例规定的行为，有关部门接到举报，应当依法及时受理、处置、反馈。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_81ba530044de_14 : Rule :=
  ⟨"鼓励举报违反《中华人民共和国预防未成年人犯罪法》《中华人民共和国未成年人保护法》和本条例规定的行为，有关部门接到举报，", "本分句依上下文确定的适用主体", "依法及时", "受理、处置、反馈", .duty⟩
theorem rule_81ba530044de_14 (e : Evidence) :
    review check_81ba530044de_14 e = outcome check_81ba530044de_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_81ba530044de_14.context = .yes ∧ e.party check_81ba530044de_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81ba530044de_14.action = .yes ∧ qualification check_81ba530044de_14 e = .yes :=
  review_iff check_81ba530044de_14 e
example : tests check_81ba530044de_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十五条（节选）　构成清东陵环境要素的宝山、砂山、案山、朝山、靠山不分权属，不得破坏其地形地貌。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b15441ca0f6_15 : Rule :=
  ⟨"构成清东陵环境要素的宝山、砂山、案山、朝山、靠山不分权属，", "本分句依上下文确定的适用主体", "", "破坏其地形地貌", .ban⟩
theorem rule_6b15441ca0f6_15 (e : Evidence) :
    review check_6b15441ca0f6_15 e = outcome check_6b15441ca0f6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b15441ca0f6_15.context = .yes ∧ e.party check_6b15441ca0f6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b15441ca0f6_15.action = .yes ∧ qualification check_6b15441ca0f6_15 e = .yes :=
  review_iff check_6b15441ca0f6_15 e
example : tests check_6b15441ca0f6_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
