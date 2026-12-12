import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十一条（节选）　公共厕所应当规范设置标志。
办理程度核对
-/
def check_c5a06f06bd49_31 : Rule := ⟨"公共厕所", .quality, "规范", "设置标志"⟩
theorem rule_c5a06f06bd49_31 (e : Evidence) :
    review check_c5a06f06bd49_31 e = .met ↔ fulfilled check_c5a06f06bd49_31 e :=
  met_iff check_c5a06f06bd49_31 e
example : tests check_c5a06f06bd49_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十一条（节选）　编制立法计划草案，应当认真研究代表议案和建议，
办理程度核对
-/
def check_463c8cd5aa99_21 : Rule := ⟨"编制立法计划草案，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_463c8cd5aa99_21 (e : Evidence) :
    review check_463c8cd5aa99_21 e = .met ↔ fulfilled check_463c8cd5aa99_21 e :=
  met_iff check_463c8cd5aa99_21 e
example : tests check_463c8cd5aa99_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第八条（节选）　市人民政府有关部门应当积极推进有利于优化营商环境的改革创新措施的落实，
办理程度核对
-/
def check_e2b28ad575cd_8 : Rule := ⟨"市人民政府有关部门", .quality, "积极", "推进有利于优化营商环境的改革创新措施的落实"⟩
theorem rule_e2b28ad575cd_8 (e : Evidence) :
    review check_e2b28ad575cd_8 e = .met ↔ fulfilled check_e2b28ad575cd_8 e :=
  met_iff check_e2b28ad575cd_8 e
example : tests check_e2b28ad575cd_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第五条（节选）　国家机关、企事业单位、社会团体、其他组织和个人应当积极支持、参与文明行为促进工作。
办理程度核对
-/
def check_8467c397cbfe_5 : Rule := ⟨"国家机关、企事业单位、社会团体、其他组织和个人", .quality, "积极", "支持、参与文明行为促进工作"⟩
theorem rule_8467c397cbfe_5 (e : Evidence) :
    review check_8467c397cbfe_5 e = .met ↔ fulfilled check_8467c397cbfe_5 e :=
  met_iff check_8467c397cbfe_5 e
example : tests check_8467c397cbfe_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第二十一条（节选）　村级河湖长应当按照规定参加上级组织的业务培训。
行动与明示依据核对
-/
def check_5ac08cec1af6_21 : Rule := ⟨"村级河湖长", .reference, "按照规定", "参加上级组织的业务培训"⟩
theorem rule_5ac08cec1af6_21 (e : Evidence) :
    review check_5ac08cec1af6_21 e = .met ↔ fulfilled check_5ac08cec1af6_21 e :=
  met_iff check_5ac08cec1af6_21 e
example : tests check_5ac08cec1af6_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
