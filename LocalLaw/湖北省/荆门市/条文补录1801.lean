import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第二十八条（节选）　畜禽养殖专业户应当根据养殖规模和污染防治要求，建设相应的畜禽粪污收集、贮存、综合利用、无害化处理等污染防治配套设施，
依明示要求办理
-/
def check_ac4e1145cbad_28 : Rule := ⟨"畜禽养殖专业户", .instruction, "根据养殖规模和污染防治要求", "建设相应的畜禽粪污收集、贮存、综合利用、无害化处理等污染防治配套设施"⟩
theorem rule_ac4e1145cbad_28 (e : Evidence) :
    review check_ac4e1145cbad_28 e = .missing ↔ gap check_ac4e1145cbad_28 e :=
  gap_iff check_ac4e1145cbad_28 e
example : tests check_ac4e1145cbad_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第七条（节选）　发展改革、公安、民政、司法行政、自然资源、生态环境、住房和城乡建设、交通运输、水行政、商务、文化和旅游、卫生健康、市场监督管理、林业等相关部门，应当按照各自职责，共同做好城市管理工作。
依明示要求办理
-/
def check_0369012b6af4_7 : Rule := ⟨"发展改革、公安、民政、司法行政、自然资源、生态环境、住房和城乡建设、交通运输、水行政、商务、文化和旅游、卫生健康、市场监督管理、林业等相关部门，", .instruction, "按照各自职责", "共同做好城市管理工作"⟩
theorem rule_0369012b6af4_7 (e : Evidence) :
    review check_0369012b6af4_7 e = .missing ↔ gap check_0369012b6af4_7 e :=
  gap_iff check_0369012b6af4_7 e
example : tests check_0369012b6af4_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
