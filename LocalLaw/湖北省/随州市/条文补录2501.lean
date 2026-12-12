import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十条（节选）　有关专门委员会、法制工作委员会以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_fa2edce6597d_10 : Rule := ⟨"有关专门委员会、法制工作委员会以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_fa2edce6597d_10 (e : Evidence) :
    review check_fa2edce6597d_10 e = .met ↔ fulfilled check_fa2edce6597d_10 e :=
  met_iff check_fa2edce6597d_10 e
example : tests check_fa2edce6597d_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十六条（节选）　市、县（市、区）人民政府水行政主管部门应当依法组织编制府澴河流域河道采砂规划，
行动合法性核对
-/
def check_df40b98d88bb_16 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .lawful, "依法", "组织编制府澴河流域河道采砂规划"⟩
theorem rule_df40b98d88bb_16 (e : Evidence) :
    review check_df40b98d88bb_16 e = .met ↔ fulfilled check_df40b98d88bb_16 e :=
  met_iff check_df40b98d88bb_16 e
example : tests check_df40b98d88bb_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其有关部门在编制涉及府澴河流域的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_df40b98d88bb_39 : Rule := ⟨"市、县（市、区）人民政府及其有关部门在编制涉及府澴河流域的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_df40b98d88bb_39 (e : Evidence) :
    review check_df40b98d88bb_39 e = .met ↔ fulfilled check_df40b98d88bb_39 e :=
  met_iff check_df40b98d88bb_39 e
example : tests check_df40b98d88bb_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当积极支持和参与文明行为促进工作。
办理程度核对
-/
def check_33408a3b4faf_6 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .quality, "积极", "支持和参与文明行为促进工作"⟩
theorem rule_33408a3b4faf_6 (e : Evidence) :
    review check_33408a3b4faf_6 e = .met ↔ fulfilled check_33408a3b4faf_6 e :=
  met_iff check_33408a3b4faf_6 e
example : tests check_33408a3b4faf_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
