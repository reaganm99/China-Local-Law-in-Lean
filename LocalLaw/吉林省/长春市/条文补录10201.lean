import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四十八条（节选）　违反本条例第二十二条规定的，按照有关法律、法规的规定处罚。
同版引条前件
-/
def check_08b28a7c83e7_48 : Rule :=
  ⟨⟨"08b28a7c83e7", 22, 0, 0⟩, "按照有关法律、法规的规定处罚"⟩
theorem rule_08b28a7c83e7_48 (e : Evidence) :
    review check_08b28a7c83e7_48 e = .triggerMatched ↔
      e.basis = check_08b28a7c83e7_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_08b28a7c83e7_48.remainder = .yes :=
  trigger_iff check_08b28a7c83e7_48 e
example : tests check_08b28a7c83e7_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十三条（节选）　违反本条例第四十一条第一款规定的，由林业行政主管部门按照有关规定予以处罚。
同版引款前件
-/
def check_08b28a7c83e7_53 : Rule :=
  ⟨⟨"08b28a7c83e7", 41, 1, 0⟩, "由林业行政主管部门按照有关规定予以处罚"⟩
theorem rule_08b28a7c83e7_53 (e : Evidence) :
    review check_08b28a7c83e7_53 e = .triggerMatched ↔
      e.basis = check_08b28a7c83e7_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_08b28a7c83e7_53.remainder = .yes :=
  trigger_iff check_08b28a7c83e7_53 e
example : tests check_08b28a7c83e7_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第五十二条（节选）　违反本条例第三十条第二款规定，乘客无票或者使用无效车票乘车，持伪造、变造的优惠乘车证件或者冒用他人优惠乘车证件购票乘车的，由轨道交通运营单位按照出闸站线网单程最高票价补收票款，并可加收五倍以下的票款。
同版引款前件
-/
def check_2ed894ca30c5_52 : Rule :=
  ⟨⟨"2ed894ca30c5", 30, 2, 0⟩, "乘客无票或者使用无效车票乘车，持伪造、变造的优惠乘车证件或者冒用他人优惠乘车证件购票乘车的，由轨道交通运营单位按照出闸站线网单程最高票价补收票款，并可加收五倍以下的票款"⟩
theorem rule_2ed894ca30c5_52 (e : Evidence) :
    review check_2ed894ca30c5_52 e = .triggerMatched ↔
      e.basis = check_2ed894ca30c5_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2ed894ca30c5_52.remainder = .yes :=
  trigger_iff check_2ed894ca30c5_52 e
example : tests check_2ed894ca30c5_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
