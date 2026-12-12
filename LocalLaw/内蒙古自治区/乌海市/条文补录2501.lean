import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第八条（节选）　编制立法规划和立法计划时，应当认真研究代表议案和建议，
办理程度核对
-/
def check_41f2a22450c3_8 : Rule := ⟨"编制立法规划和立法计划时，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_41f2a22450c3_8 (e : Evidence) :
    review check_41f2a22450c3_8 e = .met ↔ fulfilled check_41f2a22450c3_8 e :=
  met_iff check_41f2a22450c3_8 e
example : tests check_41f2a22450c3_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第九条（节选）　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_f521d3dd0251_9 : Rule := ⟨"各类涉及土地利用的规划和可能造成土壤污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_f521d3dd0251_9 (e : Evidence) :
    review check_f521d3dd0251_9 e = .met ↔ fulfilled check_f521d3dd0251_9 e :=
  met_iff check_f521d3dd0251_9 e
example : tests check_f521d3dd0251_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第二十八条（节选）　海勃湾区人民政府应当依法加强建设用地的规划管控和用途管制，
行动合法性核对
-/
def check_c28a15f0abe8_28 : Rule := ⟨"海勃湾区人民政府", .lawful, "依法", "加强建设用地的规划管控和用途管制"⟩
theorem rule_c28a15f0abe8_28 (e : Evidence) :
    review check_c28a15f0abe8_28 e = .met ↔ fulfilled check_c28a15f0abe8_28 e :=
  met_iff check_c28a15f0abe8_28 e
example : tests check_c28a15f0abe8_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十二条（节选）　矿山企业的开采活动应当严格履行初步设计和开采方案确定的相关标准和要求，
办理程度核对
-/
def check_57ba10c74ad3_22 : Rule := ⟨"矿山企业的开采活动", .quality, "严格", "履行初步设计和开采方案确定的相关标准和要求"⟩
theorem rule_57ba10c74ad3_22 (e : Evidence) :
    review check_57ba10c74ad3_22 e = .met ↔ fulfilled check_57ba10c74ad3_22 e :=
  met_iff check_57ba10c74ad3_22 e
example : tests check_57ba10c74ad3_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三十六条（节选）　矿山企业应当积极承担社会责任，
办理程度核对
-/
def check_57ba10c74ad3_36 : Rule := ⟨"矿山企业", .quality, "积极", "承担社会责任"⟩
theorem rule_57ba10c74ad3_36 (e : Evidence) :
    review check_57ba10c74ad3_36 e = .met ↔ fulfilled check_57ba10c74ad3_36 e :=
  met_iff check_57ba10c74ad3_36 e
example : tests check_57ba10c74ad3_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第八条（节选）　用水单位和个人应当严格执行用水定额相关规定。
办理程度核对
-/
def check_8e3948ef8961_8 : Rule := ⟨"用水单位和个人", .quality, "严格", "执行用水定额相关规定"⟩
theorem rule_8e3948ef8961_8 (e : Evidence) :
    review check_8e3948ef8961_8 e = .met ↔ fulfilled check_8e3948ef8961_8 e :=
  met_iff check_8e3948ef8961_8 e
example : tests check_8e3948ef8961_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
