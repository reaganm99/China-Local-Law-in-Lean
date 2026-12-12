import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十二条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_ccda66aa0b63_12 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_ccda66aa0b63_12 (e : Evidence) :
    review check_ccda66aa0b63_12 e = .met ↔ fulfilled check_ccda66aa0b63_12 e :=
  met_iff check_ccda66aa0b63_12 e
example : tests check_ccda66aa0b63_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四十一条（节选）　燃气经营者及其安全管理机构、安全生产管理人员应当依法履行职责，
行动合法性核对
-/
def check_a9765f70e928_41 : Rule := ⟨"燃气经营者及其安全管理机构、安全生产管理人员", .lawful, "依法", "履行职责"⟩
theorem rule_a9765f70e928_41 (e : Evidence) :
    review check_a9765f70e928_41 e = .met ↔ fulfilled check_a9765f70e928_41 e :=
  met_iff check_a9765f70e928_41 e
example : tests check_a9765f70e928_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十条（节选）　市、县（区）人民政府应当严格落实水资源用水总量控制、用水效率控制，
办理程度核对
-/
def check_56798317ad8d_20 : Rule := ⟨"市、县（区）人民政府", .quality, "严格", "落实水资源用水总量控制、用水效率控制"⟩
theorem rule_56798317ad8d_20 (e : Evidence) :
    review check_56798317ad8d_20 e = .met ↔ fulfilled check_56798317ad8d_20 e :=
  met_iff check_56798317ad8d_20 e
example : tests check_56798317ad8d_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
