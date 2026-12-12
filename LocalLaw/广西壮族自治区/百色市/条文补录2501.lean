import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第七条（节选）　市、县（市、区）自然资源部门应当根据停车场专项规划和年度供地计划制定停车场年度建设计划，
行动与明示依据核对
-/
def check_d8bfaac483b1_7 : Rule := ⟨"市、县（市、区）自然资源部门", .reference, "根据停车场专项规划和年度供地计划", "制定停车场年度建设计划"⟩
theorem rule_d8bfaac483b1_7 (e : Evidence) :
    review check_d8bfaac483b1_7 e = .met ↔ fulfilled check_d8bfaac483b1_7 e :=
  met_iff check_d8bfaac483b1_7 e
example : tests check_d8bfaac483b1_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十三条（节选）　流域内县（市、区）人民政府及其有关主管部门应当逐步建立农村生活垃圾分类收集、运输、无害化处理体系，
办理程度核对
-/
def check_61ffad8d2e7d_23 : Rule := ⟨"流域内县（市、区）人民政府及其有关主管部门", .quality, "逐步", "建立农村生活垃圾分类收集、运输、无害化处理体系"⟩
theorem rule_61ffad8d2e7d_23 (e : Evidence) :
    review check_61ffad8d2e7d_23 e = .met ↔ fulfilled check_61ffad8d2e7d_23 e :=
  met_iff check_61ffad8d2e7d_23 e
example : tests check_61ffad8d2e7d_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十一条（节选）　有关的专门委员会、常务委员会法制工作机构应当提前参与有关立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_a34a827487c2_21 : Rule := ⟨"有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关立法项目的调研、起草、论证等相关工作"⟩
theorem rule_a34a827487c2_21 (e : Evidence) :
    review check_a34a827487c2_21 e = .met ↔ fulfilled check_a34a827487c2_21 e :=
  met_iff check_a34a827487c2_21 e
example : tests check_a34a827487c2_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
