import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十条（节选）　市、县级人民政府应当合理设置早市、夜市、临时摊点经营区域、经营时间。
办理程度核对
-/
def check_0ed34c737008_30 : Rule := ⟨"市、县级人民政府", .quality, "合理", "设置早市、夜市、临时摊点经营区域、经营时间"⟩
theorem rule_0ed34c737008_30 (e : Evidence) :
    review check_0ed34c737008_30 e = .met ↔ fulfilled check_0ed34c737008_30 e :=
  met_iff check_0ed34c737008_30 e
example : tests check_0ed34c737008_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
