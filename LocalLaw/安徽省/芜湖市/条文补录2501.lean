import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十条（节选）　市、县（市）区人民政府及有关部门应当依法实行行政许可事项清单、行政权力中介服务清单和证明事项清单制度。
行动合法性核对
-/
def check_8ab36ce845a7_20 : Rule := ⟨"市、县（市）区人民政府及有关部门", .lawful, "依法", "实行行政许可事项清单、行政权力中介服务清单和证明事项清单制度"⟩
theorem rule_8ab36ce845a7_20 (e : Evidence) :
    review check_8ab36ce845a7_20 e = .met ↔ fulfilled check_8ab36ce845a7_20 e :=
  met_iff check_8ab36ce845a7_20 e
example : tests check_8ab36ce845a7_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第九条（节选）　城市新建区域应当全面落实海绵城市建设要求，
办理程度核对
-/
def check_20a3838f59d5_9 : Rule := ⟨"城市新建区域", .quality, "全面", "落实海绵城市建设要求"⟩
theorem rule_20a3838f59d5_9 (e : Evidence) :
    review check_20a3838f59d5_9 e = .met ↔ fulfilled check_20a3838f59d5_9 e :=
  met_iff check_20a3838f59d5_9 e
example : tests check_20a3838f59d5_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
