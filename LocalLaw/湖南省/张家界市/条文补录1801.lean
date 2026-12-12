import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第三条（节选）　住建、林业、水利、城乡规划、国土资源等主管部门应当按照职责分工，做好城镇绿化工作。
依明示要求办理
-/
def check_2a96f01a021d_3 : Rule := ⟨"住建、林业、水利、城乡规划、国土资源等主管部门", .instruction, "按照职责分工", "做好城镇绿化工作"⟩
theorem rule_2a96f01a021d_3 (e : Evidence) :
    review check_2a96f01a021d_3 e = .missing ↔ gap check_2a96f01a021d_3 e :=
  gap_iff check_2a96f01a021d_3 e
example : tests check_2a96f01a021d_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十一条（节选）　市、县（区）人民政府及有关部门、文明办应当根据国家和省、市有关规定，开展文明城市、文明村镇、文明单位、文明校园、文明家庭、文明旅游景区、文明旅游酒店、文明旅行社等群众性精神文明创建活动。
依明示要求办理
-/
def check_6ec67b33b8f9_31 : Rule := ⟨"市、县（区）人民政府及有关部门、文明办", .instruction, "根据国家和省、市有关规定", "开展文明城市、文明村镇、文明单位、文明校园、文明家庭、文明旅游景区、文明旅游酒店、文明旅行社等群众性精神文明创建活动"⟩
theorem rule_6ec67b33b8f9_31 (e : Evidence) :
    review check_6ec67b33b8f9_31 e = .missing ↔ gap check_6ec67b33b8f9_31 e :=
  gap_iff check_6ec67b33b8f9_31 e
example : tests check_6ec67b33b8f9_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第十一条（节选）　国家机关、社会组织、企业事业单位、村（居）民委员会等应当根据实际情况，设立爱国卫生工作组织，
根据实际情况办理
-/
def check_ee65727510aa_11 : Rule := ⟨"国家机关、社会组织、企业事业单位、村（居）民委员会等", .circumstance, "根据实际情况", "设立爱国卫生工作组织"⟩
theorem rule_ee65727510aa_11 (e : Evidence) :
    review check_ee65727510aa_11 e = .missing ↔ gap check_ee65727510aa_11 e :=
  gap_iff check_ee65727510aa_11 e
example : tests check_ee65727510aa_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
