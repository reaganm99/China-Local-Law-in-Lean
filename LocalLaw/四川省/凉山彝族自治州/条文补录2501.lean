import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第二十六条（节选）　自治州、县（市）人民政府相关部门应当主动加强与外出务工人员集中流入地政府相关部门的协作，
办理程度核对
-/
def check_baacb5e44359_26 : Rule := ⟨"自治州、县（市）人民政府相关部门", .quality, "主动", "加强与外出务工人员集中流入地政府相关部门的协作"⟩
theorem rule_baacb5e44359_26 (e : Evidence) :
    review check_baacb5e44359_26 e = .met ↔ fulfilled check_baacb5e44359_26 e :=
  met_iff check_baacb5e44359_26 e
example : tests check_baacb5e44359_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十五条（节选）　代表大会有关专门委员会、常务委员会有关办事工作机构，应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_c870e5fa9ef4_15 : Rule := ⟨"代表大会有关专门委员会、常务委员会有关办事工作机构，", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_c870e5fa9ef4_15 (e : Evidence) :
    review check_c870e5fa9ef4_15 e = .met ↔ fulfilled check_c870e5fa9ef4_15 e :=
  met_iff check_c870e5fa9ef4_15 e
example : tests check_c870e5fa9ef4_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
