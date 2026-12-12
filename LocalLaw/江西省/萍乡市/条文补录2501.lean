import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第十一条（节选）　公共厕所管理单位应当合理配备保洁人员，
办理程度核对
-/
def check_76e8e76704ba_11 : Rule := ⟨"公共厕所管理单位", .quality, "合理", "配备保洁人员"⟩
theorem rule_76e8e76704ba_11 (e : Evidence) :
    review check_76e8e76704ba_11 e = .met ↔ fulfilled check_76e8e76704ba_11 e :=
  met_iff check_76e8e76704ba_11 e
example : tests check_76e8e76704ba_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十三条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_918c4982f5e0_13 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_918c4982f5e0_13 (e : Evidence) :
    review check_918c4982f5e0_13 e = .met ↔ fulfilled check_918c4982f5e0_13 e :=
  met_iff check_918c4982f5e0_13 e
example : tests check_918c4982f5e0_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
