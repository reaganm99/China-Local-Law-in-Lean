import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十八条（节选）　旗（市、区）、苏木乡镇人民政府应当积极开展移风易俗活动，
办理程度核对
-/
def check_23f7c63f326b_58 : Rule := ⟨"旗（市、区）、苏木乡镇人民政府", .quality, "积极", "开展移风易俗活动"⟩
theorem rule_23f7c63f326b_58 (e : Evidence) :
    review check_23f7c63f326b_58 e = .met ↔ fulfilled check_23f7c63f326b_58 e :=
  met_iff check_23f7c63f326b_58 e
example : tests check_23f7c63f326b_58 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第八条（节选）　编制立法规划和立法计划时，应当认真研究代表议案和建议，
办理程度核对
-/
def check_84393de6381b_8 : Rule := ⟨"编制立法规划和立法计划时，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_84393de6381b_8 (e : Evidence) :
    review check_84393de6381b_8 e = .met ↔ fulfilled check_84393de6381b_8 e :=
  met_iff check_84393de6381b_8 e
example : tests check_84393de6381b_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第十八条（节选）　城市主要街道两侧和景观区域内的建（构）筑物和其他设施，应当按照规划的要求设置景观灯光设施。
行动与明示依据核对
-/
def check_9b3e344dd748_18 : Rule := ⟨"城市主要街道两侧和景观区域内的建（构）筑物和其他设施，", .reference, "按照规划的要求", "设置景观灯光设施"⟩
theorem rule_9b3e344dd748_18 (e : Evidence) :
    review check_9b3e344dd748_18 e = .met ↔ fulfilled check_9b3e344dd748_18 e :=
  met_iff check_9b3e344dd748_18 e
example : tests check_9b3e344dd748_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第七条（节选）　国家机关、企业事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_f609c299a580_7 : Rule := ⟨"国家机关、企业事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_f609c299a580_7 (e : Evidence) :
    review check_f609c299a580_7 e = .met ↔ fulfilled check_f609c299a580_7 e :=
  met_iff check_f609c299a580_7 e
example : tests check_f609c299a580_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十三条（节选）　市、旗（市、区）人民政府市场监督管理部门应当逐步推广智慧电梯系统，
办理程度核对
-/
def check_cfd7fc1dd184_33 : Rule := ⟨"市、旗（市、区）人民政府市场监督管理部门", .quality, "逐步", "推广智慧电梯系统"⟩
theorem rule_cfd7fc1dd184_33 (e : Evidence) :
    review check_cfd7fc1dd184_33 e = .met ↔ fulfilled check_cfd7fc1dd184_33 e :=
  met_iff check_cfd7fc1dd184_33 e
example : tests check_cfd7fc1dd184_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第五条（节选）　苏木乡镇人民政府、街道办事处应当依法做好本辖区内集中式饮用水水源保护工作。
行动合法性核对
-/
def check_0e6a442b04a8_5 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .lawful, "依法", "做好本辖区内集中式饮用水水源保护工作"⟩
theorem rule_0e6a442b04a8_5 (e : Evidence) :
    review check_0e6a442b04a8_5 e = .met ↔ fulfilled check_0e6a442b04a8_5 e :=
  met_iff check_0e6a442b04a8_5 e
example : tests check_0e6a442b04a8_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
