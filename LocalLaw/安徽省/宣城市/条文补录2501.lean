import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十四条（节选）　风景区内的山体、岩石、水体、林草植被、野生动物、地形地貌等自然景物以及园林建筑、文物古迹、石雕石刻、寺庙等人文景物及其所处的环境，均属风景名胜资源，应当依法予以保护。
行动合法性核对
-/
def check_44669932dc69_14 : Rule := ⟨"风景区内的山体、岩石、水体、林草植被、野生动物、地形地貌等自然景物以及园林建筑、文物古迹、石雕石刻、寺庙等人文景物及其所处的环境，均属风景名胜资源，", .lawful, "依法", "予以保护"⟩
theorem rule_44669932dc69_14 (e : Evidence) :
    review check_44669932dc69_14 e = .met ↔ fulfilled check_44669932dc69_14 e :=
  met_iff check_44669932dc69_14 e
example : tests check_44669932dc69_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十一条（节选）　市、县（市、区）人民政府相关部门，应当根据职责完善教育指导、检查监督、投诉举报、奖励惩戒等文明行为促进工作机制，
行动与明示依据核对
-/
def check_ee2f43aacf4d_31 : Rule := ⟨"市、县（市、区）人民政府相关部门，", .reference, "根据职责", "完善教育指导、检查监督、投诉举报、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_ee2f43aacf4d_31 (e : Evidence) :
    review check_ee2f43aacf4d_31 e = .met ↔ fulfilled check_ee2f43aacf4d_31 e :=
  met_iff check_ee2f43aacf4d_31 e
example : tests check_ee2f43aacf4d_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
