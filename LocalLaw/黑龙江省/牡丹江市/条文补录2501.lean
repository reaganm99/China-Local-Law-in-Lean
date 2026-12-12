import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十五条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_6a4070e826e5_55 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_6a4070e826e5_55 (e : Evidence) :
    review check_6a4070e826e5_55 e = .met ↔ fulfilled check_6a4070e826e5_55 e :=
  met_iff check_6a4070e826e5_55 e
example : tests check_6a4070e826e5_55 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与市人民政府组织起草的地方性法规草案的调查研究、论证等工作；
行动时效性核对
-/
def check_6a4070e826e5_59 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与市人民政府组织起草的地方性法规草案的调查研究、论证等工作"⟩
theorem rule_6a4070e826e5_59 (e : Evidence) :
    review check_6a4070e826e5_59 e = .met ↔ fulfilled check_6a4070e826e5_59 e :=
  met_iff check_6a4070e826e5_59 e
example : tests check_6a4070e826e5_59 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_10f051256158_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_10f051256158_5 (e : Evidence) :
    review check_10f051256158_5 e = .met ↔ fulfilled check_10f051256158_5 e :=
  met_iff check_10f051256158_5 e
example : tests check_10f051256158_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十五条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_4644d65bf309_25 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_4644d65bf309_25 (e : Evidence) :
    review check_4644d65bf309_25 e = .met ↔ fulfilled check_4644d65bf309_25 e :=
  met_iff check_4644d65bf309_25 e
example : tests check_4644d65bf309_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第十三条（节选）　市、县（市）区人民政府应当按照事权划分的原则安排必要的资金，
行动与明示依据核对
-/
def check_afcd06292221_13 : Rule := ⟨"市、县（市）区人民政府", .reference, "按照事权划分的原则", "安排必要的资金"⟩
theorem rule_afcd06292221_13 (e : Evidence) :
    review check_afcd06292221_13 e = .met ↔ fulfilled check_afcd06292221_13 e :=
  met_iff check_afcd06292221_13 e
example : tests check_afcd06292221_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十九条（节选）　教育主管部门、各类学校应当充分利用红色文化遗存，
办理程度核对
-/
def check_a2f0d393d55a_29 : Rule := ⟨"教育主管部门、各类学校", .quality, "充分", "利用红色文化遗存"⟩
theorem rule_a2f0d393d55a_29 (e : Evidence) :
    review check_a2f0d393d55a_29 e = .met ↔ fulfilled check_a2f0d393d55a_29 e :=
  met_iff check_a2f0d393d55a_29 e
example : tests check_a2f0d393d55a_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十三条（节选）　经营者应当依法缴纳风景名胜资源有偿使用费。
行动合法性核对
-/
def check_e1e2cd7aaa95_13 : Rule := ⟨"经营者", .lawful, "依法", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_e1e2cd7aaa95_13 (e : Evidence) :
    review check_e1e2cd7aaa95_13 e = .met ↔ fulfilled check_e1e2cd7aaa95_13 e :=
  met_iff check_e1e2cd7aaa95_13 e
example : tests check_e1e2cd7aaa95_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
