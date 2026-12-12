import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第九条（节选）　市、区人民政府应当严格执行保护规划，
办理程度核对
-/
def check_6327cbbf263b_9 : Rule := ⟨"市、区人民政府", .quality, "严格", "执行保护规划"⟩
theorem rule_6327cbbf263b_9 (e : Evidence) :
    review check_6327cbbf263b_9 e = .met ↔ fulfilled check_6327cbbf263b_9 e :=
  met_iff check_6327cbbf263b_9 e
example : tests check_6327cbbf263b_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第十二条（节选）　村民一户只能拥有一处宅基地，村民住房建设应当充分利用原有宅基地、空闲地、荒地和其他未利用地。
办理程度核对
-/
def check_381442d90b91_12 : Rule := ⟨"村民一户只能拥有一处宅基地，村民住房建设", .quality, "充分", "利用原有宅基地、空闲地、荒地和其他未利用地"⟩
theorem rule_381442d90b91_12 (e : Evidence) :
    review check_381442d90b91_12 e = .met ↔ fulfilled check_381442d90b91_12 e :=
  met_iff check_381442d90b91_12 e
example : tests check_381442d90b91_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
