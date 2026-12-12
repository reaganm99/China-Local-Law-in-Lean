import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十三条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当合理设置乡村公共卫生厕所，
办理程度核对
-/
def check_84cd01a5f514_13 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处", .quality, "合理", "设置乡村公共卫生厕所"⟩
theorem rule_84cd01a5f514_13 (e : Evidence) :
    review check_84cd01a5f514_13 e = .met ↔ fulfilled check_84cd01a5f514_13 e :=
  met_iff check_84cd01a5f514_13 e
example : tests check_84cd01a5f514_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第十一条（节选）　有关委员会应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_6ff3f224b483_11 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_6ff3f224b483_11 (e : Evidence) :
    review check_6ff3f224b483_11 e = .met ↔ fulfilled check_6ff3f224b483_11 e :=
  met_iff check_6ff3f224b483_11 e
example : tests check_6ff3f224b483_11 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位和其他社会组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_124ce75c09d8_7 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他社会组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_124ce75c09d8_7 (e : Evidence) :
    review check_124ce75c09d8_7 e = .met ↔ fulfilled check_124ce75c09d8_7 e :=
  met_iff check_124ce75c09d8_7 e
example : tests check_124ce75c09d8_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
