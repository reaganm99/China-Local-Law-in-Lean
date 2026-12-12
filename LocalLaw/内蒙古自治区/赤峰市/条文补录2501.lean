import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第五条（节选）　发展改革、工业和信息化、自然资源、住房和城乡建设、交通运输、商务、市场监督管理、司法行政等部门，应当按照各自职责做好优化营商环境相关工作。
行动与明示依据核对
-/
def check_f5e52353b555_5 : Rule := ⟨"发展改革、工业和信息化、自然资源、住房和城乡建设、交通运输、商务、市场监督管理、司法行政等部门，", .reference, "按照各自职责", "做好优化营商环境相关工作"⟩
theorem rule_f5e52353b555_5 (e : Evidence) :
    review check_f5e52353b555_5 e = .met ↔ fulfilled check_f5e52353b555_5 e :=
  met_iff check_f5e52353b555_5 e
example : tests check_f5e52353b555_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第七条（节选）　市、旗县区人民政府及其有关部门应当按照国家规定实行全国统一的市场准入负面清单制度，
行动与明示依据核对
-/
def check_f5e52353b555_7 : Rule := ⟨"市、旗县区人民政府及其有关部门", .reference, "按照国家规定", "实行全国统一的市场准入负面清单制度"⟩
theorem rule_f5e52353b555_7 (e : Evidence) :
    review check_f5e52353b555_7 e = .met ↔ fulfilled check_f5e52353b555_7 e :=
  met_iff check_f5e52353b555_7 e
example : tests check_f5e52353b555_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第七条（节选）　国家机关、企事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_ca1911cce052_7 : Rule := ⟨"国家机关、企事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_ca1911cce052_7 (e : Evidence) :
    review check_ca1911cce052_7 e = .met ↔ fulfilled check_ca1911cce052_7 e :=
  met_iff check_ca1911cce052_7 e
example : tests check_ca1911cce052_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十七条（节选）　旅行社、餐饮、住宿等旅游从业人员应当依法使用旅游者个人信息，
行动合法性核对
-/
def check_d778c271d5ab_17 : Rule := ⟨"旅行社、餐饮、住宿等旅游从业人员", .lawful, "依法", "使用旅游者个人信息"⟩
theorem rule_d778c271d5ab_17 (e : Evidence) :
    review check_d778c271d5ab_17 e = .met ↔ fulfilled check_d778c271d5ab_17 e :=
  met_iff check_d778c271d5ab_17 e
example : tests check_d778c271d5ab_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
