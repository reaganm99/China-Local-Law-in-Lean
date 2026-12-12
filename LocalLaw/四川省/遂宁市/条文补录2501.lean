import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第七条（节选）　国家机关、企事业单位、社会团体、其它组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_5414b83900be_7 : Rule := ⟨"国家机关、企事业单位、社会团体、其它组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_5414b83900be_7 (e : Evidence) :
    review check_5414b83900be_7 e = .met ↔ fulfilled check_5414b83900be_7 e :=
  met_iff check_5414b83900be_7 e
example : tests check_5414b83900be_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十三条（节选）　城市新区、各类园区、成片开发区域应当按照海绵城市建设要求进行连片建设和全过程管控，
行动与明示依据核对
-/
def check_e854c666f069_13 : Rule := ⟨"城市新区、各类园区、成片开发区域", .reference, "按照海绵城市建设要求", "进行连片建设和全过程管控"⟩
theorem rule_e854c666f069_13 (e : Evidence) :
    review check_e854c666f069_13 e = .met ↔ fulfilled check_e854c666f069_13 e :=
  met_iff check_e854c666f069_13 e
example : tests check_e854c666f069_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
