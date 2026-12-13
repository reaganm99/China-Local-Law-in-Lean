import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第十六条（节选）　重要法规起草实行双组长制，由市人大常委会、市人民政府分管领导共同担任起草小组组长，协调解决起草工作中的重大问题。
明列事项的承办核对
-/
def check_0c81645cd16c_16 : Rule :=
  ⟨"重要法规起草实行双组长制", .matter, "市人大常委会、市人民政府分管领导共同担任起草小组组长，协调解决起草工作中的重大问题"⟩
theorem rule_0c81645cd16c_16 (e : Evidence) :
    review check_0c81645cd16c_16 e = .recorded ↔ e.scope check_0c81645cd16c_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0c81645cd16c_16 e = .yes ∧ e.office check_0c81645cd16c_16.handling = .yes ∧
      e.action check_0c81645cd16c_16.handling = .yes :=
  recorded_iff check_0c81645cd16c_16 e
example : tests check_0c81645cd16c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十二条（节选）　拟列入常务委员会会议议程的法规案，由市人民代表大会有关专门委员会审议或者常务委员会有关工作机构研究，提出审议意见或者研究意见，并向常务委员会主任会议报告。
明列事项的承办核对
-/
def check_0c81645cd16c_32 : Rule :=
  ⟨"拟列入常务委员会会议议程的法规案", .matter, "市人民代表大会有关专门委员会审议或者常务委员会有关工作机构研究，提出审议意见或者研究意见，并向常务委员会主任会议报告"⟩
theorem rule_0c81645cd16c_32 (e : Evidence) :
    review check_0c81645cd16c_32 e = .recorded ↔ e.scope check_0c81645cd16c_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0c81645cd16c_32 e = .yes ∧ e.office check_0c81645cd16c_32.handling = .yes ∧
      e.action check_0c81645cd16c_32.handling = .yes :=
  recorded_iff check_0c81645cd16c_32 e
example : tests check_0c81645cd16c_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第五十一条（节选）　列入常务委员会会议议程的法规解释案，常务委员会法制工作委员会在会议上作法规解释草案说明，由常务委员会会议对法规解释草案进行审议。
明列事项的承办核对
-/
def check_0c81645cd16c_51 : Rule :=
  ⟨"列入常务委员会会议议程的法规解释案，常务委员会法制工作委员会在会议上作法规解释草案说明", .matter, "常务委员会会议对法规解释草案进行审议"⟩
theorem rule_0c81645cd16c_51 (e : Evidence) :
    review check_0c81645cd16c_51 e = .recorded ↔ e.scope check_0c81645cd16c_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0c81645cd16c_51 e = .yes ∧ e.office check_0c81645cd16c_51.handling = .yes ∧
      e.action check_0c81645cd16c_51.handling = .yes :=
  recorded_iff check_0c81645cd16c_51 e
example : tests check_0c81645cd16c_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
