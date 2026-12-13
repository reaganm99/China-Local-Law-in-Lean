import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第七十七条（节选）　违反本条例第四十四条第一款规定，未经定点从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具、设备以及违法所得，并依照有关规定处以罚款。
同版引款前件
-/
def check_acc75c4018f7_77 : Rule :=
  ⟨⟨"acc75c4018f7", 44, 1, 0⟩, "未经定点从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具、设备以及违法所得，并依照有关规定处以罚款"⟩
theorem rule_acc75c4018f7_77 (e : Evidence) :
    review check_acc75c4018f7_77 e = .triggerMatched ↔
      e.basis = check_acc75c4018f7_77.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_acc75c4018f7_77.remainder = .yes :=
  trigger_iff check_acc75c4018f7_77 e
example : tests check_acc75c4018f7_77 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十六条（节选）　违反本条例第三十三条规定，侵害饮用水水源地管理保护的，依照有关规定，予以处罚。
同版引条前件
-/
def check_bb8826a2bb84_46 : Rule :=
  ⟨⟨"bb8826a2bb84", 33, 0, 0⟩, "侵害饮用水水源地管理保护的，依照有关规定，予以处罚"⟩
theorem rule_bb8826a2bb84_46 (e : Evidence) :
    review check_bb8826a2bb84_46 e = .triggerMatched ↔
      e.basis = check_bb8826a2bb84_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bb8826a2bb84_46.remainder = .yes :=
  trigger_iff check_bb8826a2bb84_46 e
example : tests check_bb8826a2bb84_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
