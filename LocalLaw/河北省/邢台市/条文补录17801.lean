import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第十一条（节选）　鼓励相关行业协会、依法成立的动物保护组织等社会团体，参与养犬管理及监督活动，但不得利用管理或监督之便从事犬只经营活动。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b4d157941a6c_11 : Rule :=
  ⟨"鼓励相关行业协会、依法成立的动物保护组织等社会团体，参与养犬管理及监督活动，但", "本分句依上下文确定的适用主体", "", "利用管理或监督之便从事犬只经营活动", .ban⟩
theorem rule_b4d157941a6c_11 (e : Evidence) :
    review check_b4d157941a6c_11 e = outcome check_b4d157941a6c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d157941a6c_11.context = .yes ∧ e.party check_b4d157941a6c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d157941a6c_11.action = .yes ∧ qualification check_b4d157941a6c_11 e = .yes :=
  review_iff check_b4d157941a6c_11 e
example : tests check_b4d157941a6c_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十条（节选）　未成年人的父母或者其他监护人不得因性别、身体状况、智力等歧视未成年人，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bae0cf870a55_20 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "因性别、身体状况、智力等歧视未成年人", .ban⟩
theorem rule_bae0cf870a55_20 (e : Evidence) :
    review check_bae0cf870a55_20 e = outcome check_bae0cf870a55_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_20.context = .yes ∧ e.party check_bae0cf870a55_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_20.action = .yes ∧ qualification check_bae0cf870a55_20 e = .yes :=
  review_iff check_bae0cf870a55_20 e
example : tests check_bae0cf870a55_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第十三条（节选）　快递企业应当按照行业服务标准分拣快件，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_34e1cbc683f0_13 : Rule :=
  ⟨"本条适用范围与共同条件", "快递企业", "", "按照行业服务标准分拣快件", .duty⟩
theorem rule_34e1cbc683f0_13 (e : Evidence) :
    review check_34e1cbc683f0_13 e = outcome check_34e1cbc683f0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e1cbc683f0_13.context = .yes ∧ e.party check_34e1cbc683f0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e1cbc683f0_13.action = .yes ∧ qualification check_34e1cbc683f0_13 e = .yes :=
  review_iff check_34e1cbc683f0_13 e
example : tests check_34e1cbc683f0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
