import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十七条（节选）　互联网租赁电动自行车经营企业应当依法办理电动自行车登记挂牌，
行动合法性核对
-/
def check_3508e9d211d4_17 : Rule := ⟨"互联网租赁电动自行车经营企业", .lawful, "依法", "办理电动自行车登记挂牌"⟩
theorem rule_3508e9d211d4_17 (e : Evidence) :
    review check_3508e9d211d4_17 e = .met ↔ fulfilled check_3508e9d211d4_17 e :=
  met_iff check_3508e9d211d4_17 e
example : tests check_3508e9d211d4_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十三条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_69034bfeb53f_13 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_69034bfeb53f_13 (e : Evidence) :
    review check_69034bfeb53f_13 e = .met ↔ fulfilled check_69034bfeb53f_13 e :=
  met_iff check_69034bfeb53f_13 e
example : tests check_69034bfeb53f_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
