import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第四条（节选）　市、县(市、区)人民政府供热行政主管部门负责本行政区域内的供热及相关活动的监督管理工作，其他有关部门和单位应当按照各自职责，依法做好城市供热管理等相关工作。
依明示要求办理
-/
def check_8bd86154a2e1_4 : Rule := ⟨"市、县(市、区)人民政府供热行政主管部门负责本行政区域内的供热及相关活动的监督管理工作，其他有关部门和单位", .instruction, "按照各自职责", "依法做好城市供热管理等相关工作"⟩
theorem rule_8bd86154a2e1_4 (e : Evidence) :
    review check_8bd86154a2e1_4 e = .missing ↔ gap check_8bd86154a2e1_4 e :=
  gap_iff check_8bd86154a2e1_4 e
example : tests check_8bd86154a2e1_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第六条（节选）　市、县级人民政府应当按照有关规定，承担快递服务末端基础设施等相关职责，
依明示要求办理
-/
def check_ac6330a8d3fd_6 : Rule := ⟨"市、县级人民政府", .instruction, "按照有关规定", "承担快递服务末端基础设施等相关职责"⟩
theorem rule_ac6330a8d3fd_6 (e : Evidence) :
    review check_ac6330a8d3fd_6 e = .missing ↔ gap check_ac6330a8d3fd_6 e :=
  gap_iff check_ac6330a8d3fd_6 e
example : tests check_ac6330a8d3fd_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第十一条（节选）　企业事业单位、商业网点、住宅小区管理单位应当根据实际情况，采取与经营快递业务的企业签订合同，
根据实际情况办理
-/
def check_ac6330a8d3fd_11 : Rule := ⟨"企业事业单位、商业网点、住宅小区管理单位", .circumstance, "根据实际情况", "采取与经营快递业务的企业签订合同"⟩
theorem rule_ac6330a8d3fd_11 (e : Evidence) :
    review check_ac6330a8d3fd_11 e = .missing ↔ gap check_ac6330a8d3fd_11 e :=
  gap_iff check_ac6330a8d3fd_11 e
example : tests check_ac6330a8d3fd_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十条（节选）　本市各级林长、河湖长是本区域内林长制、河湖长制的第一责任人，应当按照林长制、河湖长制要求，认真履行各自职责，
依明示要求办理
-/
def check_b1d9a93b99b6_10 : Rule := ⟨"本市各级林长、河湖长是本区域内林长制、河湖长制的第一责任人，", .instruction, "按照林长制、河湖长制要求", "认真履行各自职责"⟩
theorem rule_b1d9a93b99b6_10 (e : Evidence) :
    review check_b1d9a93b99b6_10 e = .missing ↔ gap check_b1d9a93b99b6_10 e :=
  gap_iff check_b1d9a93b99b6_10 e
example : tests check_b1d9a93b99b6_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第三十条（节选）　统计部门应当按照有关规定，提供业务技术等方面的支持和帮助。
依明示要求办理
-/
def check_29d50d881d55_30 : Rule := ⟨"统计部门", .instruction, "按照有关规定", "提供业务技术等方面的支持和帮助"⟩
theorem rule_29d50d881d55_30 (e : Evidence) :
    review check_29d50d881d55_30 e = .missing ↔ gap check_29d50d881d55_30 e :=
  gap_iff check_29d50d881d55_30 e
example : tests check_29d50d881d55_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十四条（节选）　新建、改建、扩建建设项目，建设单位应当根据工程建设内容制定节水措施方案，配套建设节水设施，
依明示要求办理
-/
def check_3a026e843f07_14 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", .instruction, "根据工程建设内容制定节水措施方案", "配套建设节水设施"⟩
theorem rule_3a026e843f07_14 (e : Evidence) :
    review check_3a026e843f07_14 e = .missing ↔ gap check_3a026e843f07_14 e :=
  gap_iff check_3a026e843f07_14 e
example : tests check_3a026e843f07_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
