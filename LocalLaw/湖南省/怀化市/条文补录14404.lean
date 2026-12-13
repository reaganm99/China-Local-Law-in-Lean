import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十三条（节选）　常务委员会对地方性法规的解释，与地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_11f709295a9f_33 : Rule :=
  ⟨"常务委员会", "常务委员会", "对地方性法规的解释，与地方性法规具有同等效力", .routine⟩
theorem rule_11f709295a9f_33 (e : Evidence) :
    completed check_11f709295a9f_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_11f709295a9f_33.scope = .yes ∧
    e.identity check_11f709295a9f_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11f709295a9f_33.office check_11f709295a9f_33.task = .yes ∧
    e.recorded check_11f709295a9f_33.office check_11f709295a9f_33.task = .yes ∧ routeCheck check_11f709295a9f_33.route e = .yes :=
  completed_iff check_11f709295a9f_33 e
example : tests check_11f709295a9f_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第四条（节选）　市、县（市）人民政府负责建立综合协调机制，统筹停车设施规划建设，制定相关优惠政策，鼓励社会资本参与停车设施建设运营。
指定主体实际经办的核对
-/
def check_30470bf9a6cb_4 : Rule :=
  ⟨"市、县（市）人民政府", "市、县（市）人民政府", "负责建立综合协调机制，统筹停车设施规划建设，制定相关优惠政策，鼓励社会资本参与停车设施建设运营", .routine⟩
theorem rule_30470bf9a6cb_4 (e : Evidence) :
    completed check_30470bf9a6cb_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_30470bf9a6cb_4.scope = .yes ∧
    e.identity check_30470bf9a6cb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30470bf9a6cb_4.office check_30470bf9a6cb_4.task = .yes ∧
    e.recorded check_30470bf9a6cb_4.office check_30470bf9a6cb_4.task = .yes ∧ routeCheck check_30470bf9a6cb_4.route e = .yes :=
  completed_iff check_30470bf9a6cb_4 e
example : tests check_30470bf9a6cb_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
