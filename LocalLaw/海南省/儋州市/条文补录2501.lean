import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十七条（节选）　东坡非物质文化遗产代表性项目的代表性传承人应当依法履行开展传承活动、培养后继人才、保存相关资料、配合旅游文化主管部门进行非物质文化遗产调查、参与非物质文化遗产公益性宣传等传承、传播义务。
行动合法性核对
-/
def check_8065ca860bdc_17 : Rule := ⟨"东坡非物质文化遗产代表性项目的代表性传承人", .lawful, "依法", "履行开展传承活动、培养后继人才、保存相关资料、配合旅游文化主管部门进行非物质文化遗产调查、参与非物质文化遗产公益性宣传等传承、传播义务"⟩
theorem rule_8065ca860bdc_17 (e : Evidence) :
    review check_8065ca860bdc_17 e = .met ↔ fulfilled check_8065ca860bdc_17 e :=
  met_iff check_8065ca860bdc_17 e
example : tests check_8065ca860bdc_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第二十二条（节选）　市人民政府及有关部门应当按照需求导向、依法有序、分类分级、安全可控的原则推进新兴产业创新发展。
行动与明示依据核对
-/
def check_ad6a04e1e67a_22 : Rule := ⟨"市人民政府及有关部门", .reference, "按照需求导向、依法有序、分类分级、安全可控的原则", "推进新兴产业创新发展"⟩
theorem rule_ad6a04e1e67a_22 (e : Evidence) :
    review check_ad6a04e1e67a_22 e = .met ↔ fulfilled check_ad6a04e1e67a_22 e :=
  met_iff check_ad6a04e1e67a_22 e
example : tests check_ad6a04e1e67a_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第二十九条（节选）　市镇人民政府、办事处及有关部门应当积极完善多元化纠纷解决机制，
办理程度核对
-/
def check_ad6a04e1e67a_29 : Rule := ⟨"市镇人民政府、办事处及有关部门", .quality, "积极", "完善多元化纠纷解决机制"⟩
theorem rule_ad6a04e1e67a_29 (e : Evidence) :
    review check_ad6a04e1e67a_29 e = .met ↔ fulfilled check_ad6a04e1e67a_29 e :=
  met_iff check_ad6a04e1e67a_29 e
example : tests check_ad6a04e1e67a_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十条（节选）　编制立法规划和立法计划，应当认真研究人大代表议案和建议，
办理程度核对
-/
def check_739ad2d3b121_10 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究人大代表议案和建议"⟩
theorem rule_739ad2d3b121_10 (e : Evidence) :
    review check_739ad2d3b121_10 e = .met ↔ fulfilled check_739ad2d3b121_10 e :=
  met_iff check_739ad2d3b121_10 e
example : tests check_739ad2d3b121_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
