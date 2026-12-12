import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十七条（节选）　生态环境、水务、住房和城乡建设、林业、自然资源和规划等部门应当根据历史文化名镇、名村保护规划的要求，加强对历史文化名镇、名村范围内河湖水系、园林绿化、山体、海域等自然环境与风貌的保护，
依明示要求办理
-/
def check_f3a2a7d50f39_17 : Rule := ⟨"生态环境、水务、住房和城乡建设、林业、自然资源和规划等部门", .instruction, "根据历史文化名镇、名村保护规划的要求", "加强对历史文化名镇、名村范围内河湖水系、园林绿化、山体、海域等自然环境与风貌的保护"⟩
theorem rule_f3a2a7d50f39_17 (e : Evidence) :
    review check_f3a2a7d50f39_17 e = .missing ↔ gap check_f3a2a7d50f39_17 e :=
  gap_iff check_f3a2a7d50f39_17 e
example : tests check_f3a2a7d50f39_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第十二条（节选）　餐厨垃圾产生者和收运、处置服务企业应当按照市环境卫生主管部门的要求，逐步使用电子台账、电子联单。
依明示要求办理
-/
def check_fcd175a53953_12 : Rule := ⟨"餐厨垃圾产生者和收运、处置服务企业", .instruction, "按照市环境卫生主管部门的要求", "逐步使用电子台账、电子联单"⟩
theorem rule_fcd175a53953_12 (e : Evidence) :
    review check_fcd175a53953_12 e = .missing ↔ gap check_fcd175a53953_12 e :=
  gap_iff check_fcd175a53953_12 e
example : tests check_fcd175a53953_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
