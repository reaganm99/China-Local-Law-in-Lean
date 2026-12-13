import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十七条（节选）　各级人民政府及自然资源、农业农村、水利等部门应当严格保护耕地，
办理程度核对
-/
def check_c19e42ea53c4_17 : Rule := ⟨"各级人民政府及自然资源、农业农村、水利等部门", .quality, "严格", "保护耕地"⟩
theorem rule_c19e42ea53c4_17 (e : Evidence) :
    review check_c19e42ea53c4_17 e = .met ↔ fulfilled check_c19e42ea53c4_17 e :=
  met_iff check_c19e42ea53c4_17 e
example : tests check_c19e42ea53c4_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当按照职责做好严重精神障碍患者的日常发现、协同随访、信息交换等工作；
行动与明示依据核对
-/
def check_375cf2a653a3_26 : Rule := ⟨"乡镇人民政府、街道办事处", .reference, "按照职责", "做好严重精神障碍患者的日常发现、协同随访、信息交换等工作"⟩
theorem rule_375cf2a653a3_26 (e : Evidence) :
    review check_375cf2a653a3_26 e = .met ↔ fulfilled check_375cf2a653a3_26 e :=
  met_iff check_375cf2a653a3_26 e
example : tests check_375cf2a653a3_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
