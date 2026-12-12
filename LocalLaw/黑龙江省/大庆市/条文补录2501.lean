import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第二十九条（节选）　市人民代表大会各专门委员会、常务委员会工作机构应当认真研究市人民代表大会代表提出的立法议案和意见、建议，
办理程度核对
-/
def check_11d725c005da_29 : Rule := ⟨"市人民代表大会各专门委员会、常务委员会工作机构", .quality, "认真", "研究市人民代表大会代表提出的立法议案和意见、建议"⟩
theorem rule_11d725c005da_29 (e : Evidence) :
    review check_11d725c005da_29 e = .met ↔ fulfilled check_11d725c005da_29 e :=
  met_iff check_11d725c005da_29 e
example : tests check_11d725c005da_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第五条（节选）　残疾人工作联席会议成员单位应当按照各自职责做好残疾人社会保障工作，
行动与明示依据核对
-/
def check_4df25df5a7c3_5 : Rule := ⟨"残疾人工作联席会议成员单位", .reference, "按照各自职责", "做好残疾人社会保障工作"⟩
theorem rule_4df25df5a7c3_5 (e : Evidence) :
    review check_4df25df5a7c3_5 e = .met ↔ fulfilled check_4df25df5a7c3_5 e :=
  met_iff check_4df25df5a7c3_5 e
example : tests check_4df25df5a7c3_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十五条（节选）　城市新区、各类园区、成片开发区应当按照海绵城市建设要求进行连片建设和全过程管控，
行动与明示依据核对
-/
def check_bf5663d9e07e_15 : Rule := ⟨"城市新区、各类园区、成片开发区", .reference, "按照海绵城市建设要求", "进行连片建设和全过程管控"⟩
theorem rule_bf5663d9e07e_15 (e : Evidence) :
    review check_bf5663d9e07e_15 e = .met ↔ fulfilled check_bf5663d9e07e_15 e :=
  met_iff check_bf5663d9e07e_15 e
example : tests check_bf5663d9e07e_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
