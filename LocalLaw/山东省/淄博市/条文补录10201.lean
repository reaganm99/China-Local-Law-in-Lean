import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第三十三条（节选）　违反本规定第十条规定，为假冒专利制作、发布广告的，由专利管理部门移交有关部门依法处理。
同版引条前件
-/
def check_c70014a067ec_33 : Rule :=
  ⟨⟨"c70014a067ec", 10, 0, 0⟩, "为假冒专利制作、发布广告的，由专利管理部门移交有关部门依法处理"⟩
theorem rule_c70014a067ec_33 (e : Evidence) :
    review check_c70014a067ec_33 e = .triggerMatched ↔
      e.basis = check_c70014a067ec_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c70014a067ec_33.remainder = .yes :=
  trigger_iff check_c70014a067ec_33 e
example : tests check_c70014a067ec_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第二十八条（节选）　违反本办法第二十一条规定，向基本农田提供不符合国家规定标准的肥料或者城市垃圾、污泥，造成基本农田严重损害的，由环保、农业等行政主管部门依照有关法律、法规的规定处理。
同版引条前件
-/
def check_ec16154cc421_28 : Rule :=
  ⟨⟨"ec16154cc421", 21, 0, 0⟩, "向基本农田提供不符合国家规定标准的肥料或者城市垃圾、污泥，造成基本农田严重损害的，由环保、农业等行政主管部门依照有关法律、法规的规定处理"⟩
theorem rule_ec16154cc421_28 (e : Evidence) :
    review check_ec16154cc421_28 e = .triggerMatched ↔
      e.basis = check_ec16154cc421_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ec16154cc421_28.remainder = .yes :=
  trigger_iff check_ec16154cc421_28 e
example : tests check_ec16154cc421_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第二十五条（节选）　违反本规定第十二条规定，未取得采伐许可证采伐林木的，按照森林法第三十九条的规定处罚。
同版引条前件
-/
def check_bba5986f57b5_25 : Rule :=
  ⟨⟨"bba5986f57b5", 12, 0, 0⟩, "未取得采伐许可证采伐林木的，按照森林法第三十九条的规定处罚"⟩
theorem rule_bba5986f57b5_25 (e : Evidence) :
    review check_bba5986f57b5_25 e = .triggerMatched ↔
      e.basis = check_bba5986f57b5_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bba5986f57b5_25.remainder = .yes :=
  trigger_iff check_bba5986f57b5_25 e
example : tests check_bba5986f57b5_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
