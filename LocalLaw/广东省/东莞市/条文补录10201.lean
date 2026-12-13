import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十九条（节选）　违反本条例第十五条规定，设置消纳场或者专门存放地的，由有关部门依法处罚。
同版引条前件
-/
def check_de37a1221e66_29 : Rule :=
  ⟨⟨"de37a1221e66", 15, 0, 0⟩, "设置消纳场或者专门存放地的，由有关部门依法处罚"⟩
theorem rule_de37a1221e66_29 (e : Evidence) :
    review check_de37a1221e66_29 e = .triggerMatched ↔
      e.basis = check_de37a1221e66_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_de37a1221e66_29.remainder = .yes :=
  trigger_iff check_de37a1221e66_29 e
example : tests check_de37a1221e66_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十九条（节选）　违反本条例第十二条第四款规定，将业主资料用于与物业管理无关活动的，由相关部门按照《中华人民共和国个人信息保护法》第六十六条予以处罚。
同版引款前件
-/
def check_0c0536d35958_59 : Rule :=
  ⟨⟨"0c0536d35958", 12, 4, 0⟩, "将业主资料用于与物业管理无关活动的，由相关部门按照《中华人民共和国个人信息保护法》第六十六条予以处罚"⟩
theorem rule_0c0536d35958_59 (e : Evidence) :
    review check_0c0536d35958_59 e = .triggerMatched ↔
      e.basis = check_0c0536d35958_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0c0536d35958_59.remainder = .yes :=
  trigger_iff check_0c0536d35958_59 e
example : tests check_0c0536d35958_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第六十二条（节选）　违反本条例第三十条第三款的规定，未按规定对地块开展治理修复，或者未按规定进行土壤污染风险评估的，依法处罚。
同版引款前件
-/
def check_01c1ef5b7e52_62 : Rule :=
  ⟨⟨"01c1ef5b7e52", 30, 3, 0⟩, "未按规定对地块开展治理修复，或者未按规定进行土壤污染风险评估的，依法处罚"⟩
theorem rule_01c1ef5b7e52_62 (e : Evidence) :
    review check_01c1ef5b7e52_62 e = .triggerMatched ↔
      e.basis = check_01c1ef5b7e52_62.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_01c1ef5b7e52_62.remainder = .yes :=
  trigger_iff check_01c1ef5b7e52_62 e
example : tests check_01c1ef5b7e52_62 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十四条（节选）　违反本条例第二十四条的规定，零散工业废水处理单位排放的水污染物不符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章要求的，由生态环境部门依照《中华人民共和国生态环境法典》的有关规定予以处罚。
同版引条前件
-/
def check_5075cc15ef91_34 : Rule :=
  ⟨⟨"5075cc15ef91", 24, 0, 0⟩, "零散工业废水处理单位排放的水污染物不符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章要求的，由生态环境部门依照《中华人民共和国生态环境法典》的有关规定予以处罚"⟩
theorem rule_5075cc15ef91_34 (e : Evidence) :
    review check_5075cc15ef91_34 e = .triggerMatched ↔
      e.basis = check_5075cc15ef91_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5075cc15ef91_34.remainder = .yes :=
  trigger_iff check_5075cc15ef91_34 e
example : tests check_5075cc15ef91_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
