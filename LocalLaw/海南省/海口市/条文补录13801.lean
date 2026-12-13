import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十六条（节选）　公园管理机构（单位）可以根据实际情况投保公众责任险。
适用语境与选择办理
-/
def check_91a3e2e534f7_36 : Rule :=
  ⟨"公园管理机构（单位）", "公园管理机构（单位）", "", "根据实际情况投保公众责任险", .choice⟩
theorem rule_91a3e2e534f7_36 (e : Evidence) :
    review check_91a3e2e534f7_36 e = outcome check_91a3e2e534f7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_91a3e2e534f7_36.context = .yes ∧ e.party check_91a3e2e534f7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91a3e2e534f7_36.action = .yes ∧ qualification check_91a3e2e534f7_36 e = .yes :=
  review_iff check_91a3e2e534f7_36 e
example : tests check_91a3e2e534f7_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十三条（节选）　如遇节假日，补办审批手续可以顺延至下一个工作日。
适用语境与选择办理
-/
def check_49e1a0e23cd7_33 : Rule :=
  ⟨"如遇节假日", "补办审批手续", "", "顺延至下一个工作日", .choice⟩
theorem rule_49e1a0e23cd7_33 (e : Evidence) :
    review check_49e1a0e23cd7_33 e = outcome check_49e1a0e23cd7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e1a0e23cd7_33.context = .yes ∧ e.party check_49e1a0e23cd7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e1a0e23cd7_33.action = .yes ∧ qualification check_49e1a0e23cd7_33 e = .yes :=
  review_iff check_49e1a0e23cd7_33 e
example : tests check_49e1a0e23cd7_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第六条（节选）　江东新区的开发建设应当落实《海口江东新区总体规划》中的生态环境保护要求，实行最严格的节约用地制度和自然生态空间用途管制，蓝绿空间占比不低于江东新区规划面积的百分之七十。
适用语境与履行义务
-/
def check_12485d76007f_6 : Rule :=
  ⟨"江东新区的开发建设", "江东新区的开发建设", "", "落实《海口江东新区总体规划》中的生态环境保护要求，实行最严格的节约用地制度和自然生态空间用途管制，蓝绿空间占比不低于江东新区规划面积的百分之七十", .duty⟩
theorem rule_12485d76007f_6 (e : Evidence) :
    review check_12485d76007f_6 e = outcome check_12485d76007f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_12485d76007f_6.context = .yes ∧ e.party check_12485d76007f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12485d76007f_6.action = .yes ∧ qualification check_12485d76007f_6 e = .yes :=
  review_iff check_12485d76007f_6 e
example : tests check_12485d76007f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第三十条（节选）　市、区爱卫会应当定期或者不定期组织对本办法的执行情况进行检查，并及时通报检查结果。
适用语境与履行义务
-/
def check_8d2962a991d6_30 : Rule :=
  ⟨"市、区爱卫会", "市、区爱卫会", "", "定期或者不定期组织对本办法的执行情况进行检查，并及时通报检查结果", .duty⟩
theorem rule_8d2962a991d6_30 (e : Evidence) :
    review check_8d2962a991d6_30 e = outcome check_8d2962a991d6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_30.context = .yes ∧ e.party check_8d2962a991d6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_30.action = .yes ∧ qualification check_8d2962a991d6_30 e = .yes :=
  review_iff check_8d2962a991d6_30 e
example : tests check_8d2962a991d6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第八条（节选）　任何单位、个人都有权举报违法建筑。
适用语境与行使权利
-/
def check_8ed4966f512e_8 : Rule :=
  ⟨"任何单位、个人都", "任何单位、个人都", "", "举报违法建筑", .right⟩
theorem rule_8ed4966f512e_8 (e : Evidence) :
    review check_8ed4966f512e_8 e = outcome check_8ed4966f512e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ed4966f512e_8.context = .yes ∧ e.party check_8ed4966f512e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ed4966f512e_8.action = .yes ∧ qualification check_8ed4966f512e_8 e = .yes :=
  review_iff check_8ed4966f512e_8 e
example : tests check_8ed4966f512e_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
