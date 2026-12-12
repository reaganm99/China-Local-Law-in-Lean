import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四条（节选）　发展改革、自然资源、财政、民政、人力资源和社会保障、生态环境、交通运输、市场监督管理等有关部门，应当按照各自职责做好供热管理工作。
行动与明示依据核对
-/
def check_f36863c622a0_4 : Rule := ⟨"发展改革、自然资源、财政、民政、人力资源和社会保障、生态环境、交通运输、市场监督管理等有关部门，", .reference, "按照各自职责", "做好供热管理工作"⟩
theorem rule_f36863c622a0_4 (e : Evidence) :
    review check_f36863c622a0_4 e = .met ↔ fulfilled check_f36863c622a0_4 e :=
  met_iff check_f36863c622a0_4 e
example : tests check_f36863c622a0_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第七条（节选）　企业事业单位、社会团体、其他组织和公民应当积极支持和参与文明行为促进工作。
办理程度核对
-/
def check_23b6aaa64ac6_7 : Rule := ⟨"企业事业单位、社会团体、其他组织和公民", .quality, "积极", "支持和参与文明行为促进工作"⟩
theorem rule_23b6aaa64ac6_7 (e : Evidence) :
    review check_23b6aaa64ac6_7 e = .met ↔ fulfilled check_23b6aaa64ac6_7 e :=
  met_iff check_23b6aaa64ac6_7 e
example : tests check_23b6aaa64ac6_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第十一条（节选）　城市新区、各类园区、成片开发区应当全面落实海绵城市建设要求。
办理程度核对
-/
def check_a7647e004743_11 : Rule := ⟨"城市新区、各类园区、成片开发区", .quality, "全面", "落实海绵城市建设要求"⟩
theorem rule_a7647e004743_11 (e : Evidence) :
    review check_a7647e004743_11 e = .met ↔ fulfilled check_a7647e004743_11 e :=
  met_iff check_a7647e004743_11 e
example : tests check_a7647e004743_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第二十四条（节选）　市、县（市）人民政府应当积极推进海绵城市建设管理智慧监管系统建设，
办理程度核对
-/
def check_a7647e004743_24 : Rule := ⟨"市、县（市）人民政府", .quality, "积极", "推进海绵城市建设管理智慧监管系统建设"⟩
theorem rule_a7647e004743_24 (e : Evidence) :
    review check_a7647e004743_24 e = .met ↔ fulfilled check_a7647e004743_24 e :=
  met_iff check_a7647e004743_24 e
example : tests check_a7647e004743_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十五条（节选）　生活垃圾分类管理责任人应当按照规定设置生活垃圾收集容器，
行动与明示依据核对
-/
def check_9309fe406a6e_25 : Rule := ⟨"生活垃圾分类管理责任人", .reference, "按照规定", "设置生活垃圾收集容器"⟩
theorem rule_9309fe406a6e_25 (e : Evidence) :
    review check_9309fe406a6e_25 e = .met ↔ fulfilled check_9309fe406a6e_25 e :=
  met_iff check_9309fe406a6e_25 e
example : tests check_9309fe406a6e_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
