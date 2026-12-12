import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十六条（节选）　专门委员会、常务委员会工作机构应当认真研究市人民代表大会代表提出的立法议案和意见、建议，
办理程度核对
-/
def check_b2cfa1cf6481_26 : Rule := ⟨"专门委员会、常务委员会工作机构", .quality, "认真", "研究市人民代表大会代表提出的立法议案和意见、建议"⟩
theorem rule_b2cfa1cf6481_26 (e : Evidence) :
    review check_b2cfa1cf6481_26 e = .met ↔ fulfilled check_b2cfa1cf6481_26 e :=
  met_iff check_b2cfa1cf6481_26 e
example : tests check_b2cfa1cf6481_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第四条（节选）　其他镇、乡、村庄应当按照规定编制镇、乡、村庄规划。
行动与明示依据核对
-/
def check_f83da281729f_4 : Rule := ⟨"其他镇、乡、村庄", .reference, "按照规定", "编制镇、乡、村庄规划"⟩
theorem rule_f83da281729f_4 (e : Evidence) :
    review check_f83da281729f_4 e = .met ↔ fulfilled check_f83da281729f_4 e :=
  met_iff check_f83da281729f_4 e
example : tests check_f83da281729f_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第六条（节选）　供水、供电、供气、供热等单位，应当依法承担物业管理区域内相关管线和设施设备维修、养护的责任，
行动合法性核对
-/
def check_c95a34ffa890_6 : Rule := ⟨"供水、供电、供气、供热等单位，", .lawful, "依法", "承担物业管理区域内相关管线和设施设备维修、养护的责任"⟩
theorem rule_c95a34ffa890_6 (e : Evidence) :
    review check_c95a34ffa890_6 e = .met ↔ fulfilled check_c95a34ffa890_6 e :=
  met_iff check_c95a34ffa890_6 e
example : tests check_c95a34ffa890_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第十三条（节选）　本市行政区域内的少数民族和宗教人士应当依据国家和省有关规定开展祭祀活动。
行动与明示依据核对
-/
def check_c876273e193c_13 : Rule := ⟨"本市行政区域内的少数民族和宗教人士", .reference, "依据国家和省有关规定", "开展祭祀活动"⟩
theorem rule_c876273e193c_13 (e : Evidence) :
    review check_c876273e193c_13 e = .met ↔ fulfilled check_c876273e193c_13 e :=
  met_iff check_c876273e193c_13 e
example : tests check_c876273e193c_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
