import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十六条（节选）　建设单位建设公共停车场时，应当科学设置残疾人车辆专用车位和明显标志，
办理程度核对
-/
def check_ba7e7447f6be_16 : Rule := ⟨"建设单位建设公共停车场时，", .quality, "科学", "设置残疾人车辆专用车位和明显标志"⟩
theorem rule_ba7e7447f6be_16 (e : Evidence) :
    review check_ba7e7447f6be_16 e = .met ↔ fulfilled check_ba7e7447f6be_16 e :=
  met_iff check_ba7e7447f6be_16 e
example : tests check_ba7e7447f6be_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十八条（节选）　市、县（区）人民政府及相关部门应当依法运用各项财政税收优惠政策，
行动合法性核对
-/
def check_611785c54e3e_18 : Rule := ⟨"市、县（区）人民政府及相关部门", .lawful, "依法", "运用各项财政税收优惠政策"⟩
theorem rule_611785c54e3e_18 (e : Evidence) :
    review check_611785c54e3e_18 e = .met ↔ fulfilled check_611785c54e3e_18 e :=
  met_iff check_611785c54e3e_18 e
example : tests check_611785c54e3e_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与有关立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_89df44f09412_18 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关立法项目的调研、起草、论证等相关工作"⟩
theorem rule_89df44f09412_18 (e : Evidence) :
    review check_89df44f09412_18 e = .met ↔ fulfilled check_89df44f09412_18 e :=
  met_iff check_89df44f09412_18 e
example : tests check_89df44f09412_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第二十条（节选）　根据年度立法计划安排提请常务委员会审议的法规案，提案人应当按照年度立法计划确定的时间提请常务委员会审议，
行动与明示依据核对
-/
def check_89df44f09412_20 : Rule := ⟨"根据年度立法计划安排提请常务委员会审议的法规案，提案人", .reference, "按照年度立法计划", "确定的时间提请常务委员会审议"⟩
theorem rule_89df44f09412_20 (e : Evidence) :
    review check_89df44f09412_20 e = .met ↔ fulfilled check_89df44f09412_20 e :=
  met_iff check_89df44f09412_20 e
example : tests check_89df44f09412_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
