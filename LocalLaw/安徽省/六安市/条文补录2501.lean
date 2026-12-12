import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十九条（节选）　发展改革、自然资源和规划、住房和城乡建设等部门应当统一公布社会投资的小型低风险新建、改扩建工程项目的办理流程和办事指南，
办理程度核对
-/
def check_48e94eece620_19 : Rule := ⟨"发展改革、自然资源和规划、住房和城乡建设等部门", .quality, "统一", "公布社会投资的小型低风险新建、改扩建工程项目的办理流程和办事指南"⟩
theorem rule_48e94eece620_19 (e : Evidence) :
    review check_48e94eece620_19 e = .met ↔ fulfilled check_48e94eece620_19 e :=
  met_iff check_48e94eece620_19 e
example : tests check_48e94eece620_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第二十二条（节选）　对涉及市场准入和退出、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等市场主体经济活动的政策措施，应当依法进行公平竞争审查。
行动合法性核对
-/
def check_48e94eece620_22 : Rule := ⟨"对涉及市场准入和退出、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等市场主体经济活动的政策措施，", .lawful, "依法", "进行公平竞争审查"⟩
theorem rule_48e94eece620_22 (e : Evidence) :
    review check_48e94eece620_22 e = .met ↔ fulfilled check_48e94eece620_22 e :=
  met_iff check_48e94eece620_22 e
example : tests check_48e94eece620_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第十条（节选）　城市新区、各类园区、成片开发区域应当按照海绵城市建设要求进行连片建设和全过程管控，
行动与明示依据核对
-/
def check_f5a665315370_10 : Rule := ⟨"城市新区、各类园区、成片开发区域", .reference, "按照海绵城市建设要求", "进行连片建设和全过程管控"⟩
theorem rule_f5a665315370_10 (e : Evidence) :
    review check_f5a665315370_10 e = .met ↔ fulfilled check_f5a665315370_10 e :=
  met_iff check_f5a665315370_10 e
example : tests check_f5a665315370_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第十五条（节选）　人民调解组织应当依法开展调解，
行动合法性核对
-/
def check_9f4c4a6d8c16_15 : Rule := ⟨"人民调解组织", .lawful, "依法", "开展调解"⟩
theorem rule_9f4c4a6d8c16_15 (e : Evidence) :
    review check_9f4c4a6d8c16_15 e = .met ↔ fulfilled check_9f4c4a6d8c16_15 e :=
  met_iff check_9f4c4a6d8c16_15 e
example : tests check_9f4c4a6d8c16_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
