import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门编制国土空间规划和相关规划，应当充分考虑本行政区域内自然地貌形态、气象条件，
办理程度核对
-/
def check_a29ee4c416a5_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门编制国土空间规划和相关规划，", .quality, "充分", "考虑本行政区域内自然地貌形态、气象条件"⟩
theorem rule_a29ee4c416a5_6 (e : Evidence) :
    review check_a29ee4c416a5_6 e = .met ↔ fulfilled check_a29ee4c416a5_6 e :=
  met_iff check_a29ee4c416a5_6 e
example : tests check_a29ee4c416a5_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第四条（节选）　企业事业单位、其他组织和公民应当积极支持、参与文明行为促进工作。
办理程度核对
-/
def check_83f7e081f7a3_4 : Rule := ⟨"企业事业单位、其他组织和公民", .quality, "积极", "支持、参与文明行为促进工作"⟩
theorem rule_83f7e081f7a3_4 (e : Evidence) :
    review check_83f7e081f7a3_4 e = .met ↔ fulfilled check_83f7e081f7a3_4 e :=
  met_iff check_83f7e081f7a3_4 e
example : tests check_83f7e081f7a3_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十六条（节选）　报刊杂志、广播电视、网络等媒体应当积极宣传社会公共文明建设成就，
办理程度核对
-/
def check_83f7e081f7a3_16 : Rule := ⟨"报刊杂志、广播电视、网络等媒体", .quality, "积极", "宣传社会公共文明建设成就"⟩
theorem rule_83f7e081f7a3_16 (e : Evidence) :
    review check_83f7e081f7a3_16 e = .met ↔ fulfilled check_83f7e081f7a3_16 e :=
  met_iff check_83f7e081f7a3_16 e
example : tests check_83f7e081f7a3_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
