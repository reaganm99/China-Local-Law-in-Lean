import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第六条（节选）　市、县（区）人民政府矿产资源行政主管部门应当依法编制本行政区域的矿产资源规划。
行动合法性核对
-/
def check_acc68d3d4573_6 : Rule := ⟨"市、县（区）人民政府矿产资源行政主管部门", .lawful, "依法", "编制本行政区域的矿产资源规划"⟩
theorem rule_acc68d3d4573_6 (e : Evidence) :
    review check_acc68d3d4573_6 e = .met ↔ fulfilled check_acc68d3d4573_6 e :=
  met_iff check_acc68d3d4573_6 e
example : tests check_acc68d3d4573_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十六条（节选）　采矿权人应当依法编制矿山地质环境保护与土地复垦方案，
行动合法性核对
-/
def check_acc68d3d4573_16 : Rule := ⟨"采矿权人", .lawful, "依法", "编制矿山地质环境保护与土地复垦方案"⟩
theorem rule_acc68d3d4573_16 (e : Evidence) :
    review check_acc68d3d4573_16 e = .met ↔ fulfilled check_acc68d3d4573_16 e :=
  met_iff check_acc68d3d4573_16 e
example : tests check_acc68d3d4573_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与有关方面的法规草案调研、起草、论证等相关工作。
行动时效性核对
-/
def check_321b9ca12ad7_14 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关方面的法规草案调研、起草、论证等相关工作"⟩
theorem rule_321b9ca12ad7_14 (e : Evidence) :
    review check_321b9ca12ad7_14 e = .met ↔ fulfilled check_321b9ca12ad7_14 e :=
  met_iff check_321b9ca12ad7_14 e
example : tests check_321b9ca12ad7_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
