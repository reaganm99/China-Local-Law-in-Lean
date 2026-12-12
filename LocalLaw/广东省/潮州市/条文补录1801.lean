import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十二条（节选）　市、县（区）人民政府及其有关主管部门应当按照政府引导、行业指导、诚信为本、质量优良、企业主体、共建共享的原则，建立茶叶品牌发展、推介、溯源、保护利用、监督检查的运行机制。
依明示要求办理
-/
def check_11821b26a3c3_32 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", .instruction, "按照政府引导、行业指导、诚信为本、质量优良、企业主体、共建共享的原则", "建立茶叶品牌发展、推介、溯源、保护利用、监督检查的运行机制"⟩
theorem rule_11821b26a3c3_32 (e : Evidence) :
    review check_11821b26a3c3_32 e = .missing ↔ gap check_11821b26a3c3_32 e :=
  gap_iff check_11821b26a3c3_32 e
example : tests check_11821b26a3c3_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十二条（节选）　市、县（区）市容和环境卫生行政主管部门应当根据省、市国民经济和社会发展相关规划、国土空间规划要求以及环境卫生设施设置标准，制定环境卫生设施建设年度实施计划，
依明示要求办理
-/
def check_33d3ab6c70fc_32 : Rule := ⟨"市、县（区）市容和环境卫生行政主管部门", .instruction, "根据省、市国民经济和社会发展相关规划、国土空间规划要求以及环境卫生设施设置标准", "制定环境卫生设施建设年度实施计划"⟩
theorem rule_33d3ab6c70fc_32 (e : Evidence) :
    review check_33d3ab6c70fc_32 e = .missing ↔ gap check_33d3ab6c70fc_32 e :=
  gap_iff check_33d3ab6c70fc_32 e
example : tests check_33d3ab6c70fc_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第五条（节选）　市、县（区）人民政府发展改革、教育、公安、民政、城管执法、司法、生态环境、住房和城乡建设、交通运输、农业农村、卫生健康、商务、文化和旅游、市场监管等行政主管部门应当按照各自职责，做好文明行为促进工作。
依明示要求办理
-/
def check_16a035487d98_5 : Rule := ⟨"市、县（区）人民政府发展改革、教育、公安、民政、城管执法、司法、生态环境、住房和城乡建设、交通运输、农业农村、卫生健康、商务、文化和旅游、市场监管等行政主管部门", .instruction, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_16a035487d98_5 (e : Evidence) :
    review check_16a035487d98_5 e = .missing ↔ gap check_16a035487d98_5 e :=
  gap_iff check_16a035487d98_5 e
example : tests check_16a035487d98_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第三十三条（节选）　市、县水行政主管部门应当按照审批权限，负责对黄冈河流域范围内小水电工程最小生态流量进行审定，
依明示要求办理
-/
def check_e2c06bf84c40_33 : Rule := ⟨"市、县水行政主管部门", .instruction, "按照审批权限", "负责对黄冈河流域范围内小水电工程最小生态流量进行审定"⟩
theorem rule_e2c06bf84c40_33 (e : Evidence) :
    review check_e2c06bf84c40_33 e = .missing ↔ gap check_e2c06bf84c40_33 e :=
  gap_iff check_e2c06bf84c40_33 e
example : tests check_e2c06bf84c40_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
