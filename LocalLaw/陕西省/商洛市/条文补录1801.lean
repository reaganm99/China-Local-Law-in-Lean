import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第三十六条（节选）　市、县（区）人民政府生态环境、卫生健康和水行政主管部门应当按照职责分工，加强对农村居民饮水安全工程供水水源、供水水质的保护和监督管理，
依明示要求办理
-/
def check_fa45f9e20bd7_36 : Rule := ⟨"市、县（区）人民政府生态环境、卫生健康和水行政主管部门", .instruction, "按照职责分工", "加强对农村居民饮水安全工程供水水源、供水水质的保护和监督管理"⟩
theorem rule_fa45f9e20bd7_36 (e : Evidence) :
    review check_fa45f9e20bd7_36 e = .missing ↔ gap check_fa45f9e20bd7_36 e :=
  gap_iff check_fa45f9e20bd7_36 e
example : tests check_fa45f9e20bd7_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十九条（节选）　市、县（区）人民政府应当根据清洁能源发展规划和燃煤总量控制计划，制定本行政区域实施方案并组织实施。
依明示要求办理
-/
def check_b5e6b62656eb_19 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据清洁能源发展规划和燃煤总量控制计划", "制定本行政区域实施方案并组织实施"⟩
theorem rule_b5e6b62656eb_19 (e : Evidence) :
    review check_b5e6b62656eb_19 e = .missing ↔ gap check_b5e6b62656eb_19 e :=
  gap_iff check_b5e6b62656eb_19 e
example : tests check_b5e6b62656eb_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第五条（节选）　市、县（区）人民政府发展和改革、教育、公安、民政、司法、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、林业、商务、文化和旅游、卫生健康、市场监管等行政主管部门应当按照各自职责，做好文明行为促进工作。
依明示要求办理
-/
def check_230b6b215b5e_5 : Rule := ⟨"市、县（区）人民政府发展和改革、教育、公安、民政、司法、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、林业、商务、文化和旅游、卫生健康、市场监管等行政主管部门", .instruction, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_230b6b215b5e_5 (e : Evidence) :
    review check_230b6b215b5e_5 e = .missing ↔ gap check_230b6b215b5e_5 e :=
  gap_iff check_230b6b215b5e_5 e
example : tests check_230b6b215b5e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
