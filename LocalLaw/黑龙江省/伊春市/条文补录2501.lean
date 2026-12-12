import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第五条（节选）　其他镇、乡、村庄应当按照规定编制镇、乡、村庄规划。
行动与明示依据核对
-/
def check_e661935c6fa3_5 : Rule := ⟨"其他镇、乡、村庄", .reference, "按照规定", "编制镇、乡、村庄规划"⟩
theorem rule_e661935c6fa3_5 (e : Evidence) :
    review check_e661935c6fa3_5 e = .met ↔ fulfilled check_e661935c6fa3_5 e :=
  met_iff check_e661935c6fa3_5 e
example : tests check_e661935c6fa3_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十八条（节选）　建设单位应当依法组织编制建设项目的修建性详细规划，
行动合法性核对
-/
def check_e661935c6fa3_18 : Rule := ⟨"建设单位", .lawful, "依法", "组织编制建设项目的修建性详细规划"⟩
theorem rule_e661935c6fa3_18 (e : Evidence) :
    review check_e661935c6fa3_18 e = .met ↔ fulfilled check_e661935c6fa3_18 e :=
  met_iff check_e661935c6fa3_18 e
example : tests check_e661935c6fa3_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十一条（节选）　城乡建设和发展应当优先安排车辆干道、管网线路、休闲绿地、市场用地、公益项目等基础设施、公共服务设施、旅游设施和保障性住房建设。
行动优先性核对
-/
def check_e661935c6fa3_21 : Rule := ⟨"城乡建设和发展", .priority, "优先", "安排车辆干道、管网线路、休闲绿地、市场用地、公益项目等基础设施、公共服务设施、旅游设施和保障性住房建设"⟩
theorem rule_e661935c6fa3_21 (e : Evidence) :
    review check_e661935c6fa3_21 e = .met ↔ fulfilled check_e661935c6fa3_21 e :=
  met_iff check_e661935c6fa3_21 e
example : tests check_e661935c6fa3_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第六条（节选）　单位和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_4fdea2e1b9e2_6 : Rule := ⟨"单位和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_4fdea2e1b9e2_6 (e : Evidence) :
    review check_4fdea2e1b9e2_6 e = .met ↔ fulfilled check_4fdea2e1b9e2_6 e :=
  met_iff check_4fdea2e1b9e2_6 e
example : tests check_4fdea2e1b9e2_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十二条（节选）　市、县（市）区人民政府及相关部门应当按照规定推进无障碍环境建设。
行动与明示依据核对
-/
def check_4fdea2e1b9e2_22 : Rule := ⟨"市、县（市）区人民政府及相关部门", .reference, "按照规定", "推进无障碍环境建设"⟩
theorem rule_4fdea2e1b9e2_22 (e : Evidence) :
    review check_4fdea2e1b9e2_22 e = .met ↔ fulfilled check_4fdea2e1b9e2_22 e :=
  met_iff check_4fdea2e1b9e2_22 e
example : tests check_4fdea2e1b9e2_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
