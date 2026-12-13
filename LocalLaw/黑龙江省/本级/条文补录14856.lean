import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十四条（节选）　消费者应当按照法律、法规的规定行使权利，
行动与明示依据核对
-/
def check_5f56872ff003_14 : Rule := ⟨"消费者", .reference, "按照法律、法规的规定", "行使权利"⟩
theorem rule_5f56872ff003_14 (e : Evidence) :
    review check_5f56872ff003_14 e = .met ↔ fulfilled check_5f56872ff003_14 e :=
  met_iff check_5f56872ff003_14 e
example : tests check_5f56872ff003_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第十六条（节选）　行政执法机关及其行政执法人员从事行政执法活动，应当严格履行法定职责，
办理程度核对
-/
def check_ab04127999c6_16 : Rule := ⟨"行政执法机关及其行政执法人员从事行政执法活动，", .quality, "严格", "履行法定职责"⟩
theorem rule_ab04127999c6_16 (e : Evidence) :
    review check_ab04127999c6_16 e = .met ↔ fulfilled check_ab04127999c6_16 e :=
  met_iff check_ab04127999c6_16 e
example : tests check_ab04127999c6_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
