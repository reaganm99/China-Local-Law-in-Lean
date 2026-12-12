import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第四条（节选）　发展改革、教育、财政、人力资源和社会保障、自然资源和规划、住房城乡建设、交通运输、农业农村、卫生健康、国有资产管理、市场监督管理、统计、金融管理、税务等部门应当按照职责分工，做好促进企业科技创新工作。
依明示要求办理
-/
def check_c1dca7bc2f89_4 : Rule := ⟨"发展改革、教育、财政、人力资源和社会保障、自然资源和规划、住房城乡建设、交通运输、农业农村、卫生健康、国有资产管理、市场监督管理、统计、金融管理、税务等部门", .instruction, "按照职责分工", "做好促进企业科技创新工作"⟩
theorem rule_c1dca7bc2f89_4 (e : Evidence) :
    review check_c1dca7bc2f89_4 e = .missing ↔ gap check_c1dca7bc2f89_4 e :=
  gap_iff check_c1dca7bc2f89_4 e
example : tests check_c1dca7bc2f89_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三十条（节选）　传统村落所在地乡（镇）人民政府、街道办事处、村民委员会，应当按照传统村落保护发展规划要求，加强基础设施和公共服务设施建设，
依明示要求办理
-/
def check_caf39de3900f_30 : Rule := ⟨"传统村落所在地乡（镇）人民政府、街道办事处、村民委员会，", .instruction, "按照传统村落保护发展规划要求", "加强基础设施和公共服务设施建设"⟩
theorem rule_caf39de3900f_30 (e : Evidence) :
    review check_caf39de3900f_30 e = .missing ↔ gap check_caf39de3900f_30 e :=
  gap_iff check_caf39de3900f_30 e
example : tests check_caf39de3900f_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当根据文明行为促进工作的实际需要和相关部门的职责，设立不文明行为投诉举报平台，
依明示要求办理
-/
def check_801df106f9dd_24 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据文明行为促进工作的实际需要和相关部门的职责", "设立不文明行为投诉举报平台"⟩
theorem rule_801df106f9dd_24 (e : Evidence) :
    review check_801df106f9dd_24 e = .missing ↔ gap check_801df106f9dd_24 e :=
  gap_iff check_801df106f9dd_24 e
example : tests check_801df106f9dd_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第二十四条（节选）　轨道交通运营单位承担轨道交通运营安全的主体责任，应当依照有关安全生产法律、法规和规章的规定，设置安全管理机构，
依明示要求办理
-/
def check_f0df844969d1_24 : Rule := ⟨"轨道交通运营单位承担轨道交通运营安全的主体责任，", .instruction, "依照有关安全生产法律、法规和规章的规定", "设置安全管理机构"⟩
theorem rule_f0df844969d1_24 (e : Evidence) :
    review check_f0df844969d1_24 e = .missing ↔ gap check_f0df844969d1_24 e :=
  gap_iff check_f0df844969d1_24 e
example : tests check_f0df844969d1_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
