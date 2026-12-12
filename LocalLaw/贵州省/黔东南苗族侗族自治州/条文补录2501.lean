import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第三十八条（节选）　有关专门委员会、常务委员会工作机构应当提前参与有关单位和组织对单行条例、地方性法规草案文本的起草、调查研究、论证等活动。
行动时效性核对
-/
def check_0e5a96aecc88_38 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关单位和组织对单行条例、地方性法规草案文本的起草、调查研究、论证等活动"⟩
theorem rule_0e5a96aecc88_38 (e : Evidence) :
    review check_0e5a96aecc88_38 e = .met ↔ fulfilled check_0e5a96aecc88_38 e :=
  met_iff check_0e5a96aecc88_38 e
example : tests check_0e5a96aecc88_38 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
