import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四十六条（节选）　州人民代表大会有关专门委员会、常务委员会工作机构应当提前参与政府有关部门和其他机构承担的自治条例、单行条例、地方性法规草案的起草工作，
行动时效性核对
-/
def check_8d757626c2e2_46 : Rule := ⟨"州人民代表大会有关专门委员会、常务委员会工作机构", .timing, "提前", "参与政府有关部门和其他机构承担的自治条例、单行条例、地方性法规草案的起草工作"⟩
theorem rule_8d757626c2e2_46 (e : Evidence) :
    review check_8d757626c2e2_46 e = .met ↔ fulfilled check_8d757626c2e2_46 e :=
  met_iff check_8d757626c2e2_46 e
example : tests check_8d757626c2e2_46 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十一条（节选）　州、县（市）人民政府、大柴旦行委应当严格落实生态保护主体责任，
办理程度核对
-/
def check_4c63a627c2ee_11 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .quality, "严格", "落实生态保护主体责任"⟩
theorem rule_4c63a627c2ee_11 (e : Evidence) :
    review check_4c63a627c2ee_11 e = .met ↔ fulfilled check_4c63a627c2ee_11 e :=
  met_iff check_4c63a627c2ee_11 e
example : tests check_4c63a627c2ee_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十七条（节选）　州、县（市）人民政府、大柴旦行委应当依法加强与国际文化旅游组织、一带一路沿线国家、友好城市等的合作交流，
行动合法性核对
-/
def check_4c63a627c2ee_27 : Rule := ⟨"州、县（市）人民政府、大柴旦行委", .lawful, "依法", "加强与国际文化旅游组织、一带一路沿线国家、友好城市等的合作交流"⟩
theorem rule_4c63a627c2ee_27 (e : Evidence) :
    review check_4c63a627c2ee_27 e = .met ↔ fulfilled check_4c63a627c2ee_27 e :=
  met_iff check_4c63a627c2ee_27 e
example : tests check_4c63a627c2ee_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
