import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案调研、起草等工作。
行动时效性核对
-/
def check_a86a5b2b49ea_20 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案调研、起草等工作"⟩
theorem rule_a86a5b2b49ea_20 (e : Evidence) :
    review check_a86a5b2b49ea_20 e = .met ↔ fulfilled check_a86a5b2b49ea_20 e :=
  met_iff check_a86a5b2b49ea_20 e
example : tests check_a86a5b2b49ea_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十条（节选）　市、县级人民政府自然资源和规划主管部门应当科学编制国土空间规划，
办理程度核对
-/
def check_c5f5dd99b720_30 : Rule := ⟨"市、县级人民政府自然资源和规划主管部门", .quality, "科学", "编制国土空间规划"⟩
theorem rule_c5f5dd99b720_30 (e : Evidence) :
    review check_c5f5dd99b720_30 e = .met ↔ fulfilled check_c5f5dd99b720_30 e :=
  met_iff check_c5f5dd99b720_30 e
example : tests check_c5f5dd99b720_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十六条（节选）　其他公路应当逐步实施机械化吸尘清扫作业、洒水降尘。
办理程度核对
-/
def check_8e7a61b3b04c_26 : Rule := ⟨"其他公路", .quality, "逐步", "实施机械化吸尘清扫作业、洒水降尘"⟩
theorem rule_8e7a61b3b04c_26 (e : Evidence) :
    review check_8e7a61b3b04c_26 e = .met ↔ fulfilled check_8e7a61b3b04c_26 e :=
  met_iff check_8e7a61b3b04c_26 e
example : tests check_8e7a61b3b04c_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第十四条（节选）　驾驶机动车应当规范使用灯光、喇叭，
办理程度核对
-/
def check_fcefaa2f431f_14 : Rule := ⟨"驾驶机动车", .quality, "规范", "使用灯光、喇叭"⟩
theorem rule_fcefaa2f431f_14 (e : Evidence) :
    review check_fcefaa2f431f_14 e = .met ↔ fulfilled check_fcefaa2f431f_14 e :=
  met_iff check_fcefaa2f431f_14 e
example : tests check_fcefaa2f431f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
