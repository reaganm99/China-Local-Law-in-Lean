import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三十八条（节选）　市、县（区）人民政府及其有关部门应当依法建立知识产权保护工作机制，
行动合法性核对
-/
def check_23826127f011_38 : Rule := ⟨"市、县（区）人民政府及其有关部门", .lawful, "依法", "建立知识产权保护工作机制"⟩
theorem rule_23826127f011_38 (e : Evidence) :
    review check_23826127f011_38 e = .met ↔ fulfilled check_23826127f011_38 e :=
  met_iff check_23826127f011_38 e
example : tests check_23826127f011_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十三条（节选）　编制地方立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_797c8ad1598d_13 : Rule := ⟨"编制地方立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_797c8ad1598d_13 (e : Evidence) :
    review check_797c8ad1598d_13 e = .met ↔ fulfilled check_797c8ad1598d_13 e :=
  met_iff check_797c8ad1598d_13 e
example : tests check_797c8ad1598d_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十一条（节选）　海岸带保护规划应当严格遵循生态保护红线，
办理程度核对
-/
def check_1613ce2759a8_11 : Rule := ⟨"海岸带保护规划", .quality, "严格", "遵循生态保护红线"⟩
theorem rule_1613ce2759a8_11 (e : Evidence) :
    review check_1613ce2759a8_11 e = .met ↔ fulfilled check_1613ce2759a8_11 e :=
  met_iff check_1613ce2759a8_11 e
example : tests check_1613ce2759a8_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二十二条（节选）　市、县（区）人民政府应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_68bcc2768834_22 : Rule := ⟨"市、县（区）人民政府", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_68bcc2768834_22 (e : Evidence) :
    review check_68bcc2768834_22 e = .met ↔ fulfilled check_68bcc2768834_22 e :=
  met_iff check_68bcc2768834_22 e
example : tests check_68bcc2768834_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十九条（节选）　市、县（区）人民政府应当积极推进城市公共领域节水，
办理程度核对
-/
def check_106482520aac_19 : Rule := ⟨"市、县（区）人民政府", .quality, "积极", "推进城市公共领域节水"⟩
theorem rule_106482520aac_19 (e : Evidence) :
    review check_106482520aac_19 e = .met ↔ fulfilled check_106482520aac_19 e :=
  met_iff check_106482520aac_19 e
example : tests check_106482520aac_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十九条（节选）　划定生态保护红线，应当严格执行国家有关规定，
办理程度核对
-/
def check_5658314f30bb_19 : Rule := ⟨"划定生态保护红线，", .quality, "严格", "执行国家有关规定"⟩
theorem rule_5658314f30bb_19 (e : Evidence) :
    review check_5658314f30bb_19 e = .met ↔ fulfilled check_5658314f30bb_19 e :=
  met_iff check_5658314f30bb_19 e
example : tests check_5658314f30bb_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
