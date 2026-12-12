import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十九条（节选）　市、县(市、区)应当依据历史文化街区保护规划的要求，组织建设和完善历史文化街区相关道路、供水、排水、供电、环卫、消防等基础设施。
依明示要求办理
-/
def check_082a4fa46c50_29 : Rule := ⟨"市、县(市、区)", .instruction, "依据历史文化街区保护规划的要求", "组织建设和完善历史文化街区相关道路、供水、排水、供电、环卫、消防等基础设施"⟩
theorem rule_082a4fa46c50_29 (e : Evidence) :
    review check_082a4fa46c50_29 e = .missing ↔ gap check_082a4fa46c50_29 e :=
  gap_iff check_082a4fa46c50_29 e
example : tests check_082a4fa46c50_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十一条（节选）　历史建筑保护责任人应当按照保护规划、保护图则和分类保护要求，负责历史建筑的维护和修缮。
依明示要求办理
-/
def check_082a4fa46c50_31 : Rule := ⟨"历史建筑保护责任人", .instruction, "按照保护规划、保护图则和分类保护要求", "负责历史建筑的维护和修缮"⟩
theorem rule_082a4fa46c50_31 (e : Evidence) :
    review check_082a4fa46c50_31 e = .missing ↔ gap check_082a4fa46c50_31 e :=
  gap_iff check_082a4fa46c50_31 e
example : tests check_082a4fa46c50_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第十八条（节选）　市、县（市、区）人民政府和有关部门应当按照有关规定，加强对提供居家养老服务的机构给予相应的建设补贴、运营补贴、养老护理员一次性入职补贴、岗位补贴和政府购买养老服务及居家老年人权益保障等优惠政策执行和监督管理。
依明示要求办理
-/
def check_1dd55f92e894_18 : Rule := ⟨"市、县（市、区）人民政府和有关部门", .instruction, "按照有关规定", "加强对提供居家养老服务的机构给予相应的建设补贴、运营补贴、养老护理员一次性入职补贴、岗位补贴和政府购买养老服务及居家老年人权益保障等优惠政策执行和监督管理"⟩
theorem rule_1dd55f92e894_18 (e : Evidence) :
    review check_1dd55f92e894_18 e = .missing ↔ gap check_1dd55f92e894_18 e :=
  gap_iff check_1dd55f92e894_18 e
example : tests check_1dd55f92e894_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第六条（节选）　市、县（市、区）平安建设组织协调机构应当根据需要，确定相关部门和单位作为平安建设联动和协调工作机制成员单位，
根据实际情况办理
-/
def check_12f1d109c61f_6 : Rule := ⟨"市、县（市、区）平安建设组织协调机构", .circumstance, "根据需要", "确定相关部门和单位作为平安建设联动和协调工作机制成员单位"⟩
theorem rule_12f1d109c61f_6 (e : Evidence) :
    review check_12f1d109c61f_6 e = .missing ↔ gap check_12f1d109c61f_6 e :=
  gap_iff check_12f1d109c61f_6 e
example : tests check_12f1d109c61f_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第二十二条（节选）　新建住宅竣工验收后，权利人应当按照《不动产登记暂行条例》《不动产登记暂行条例实施细则》的规定，提供登记材料，
依明示要求办理
-/
def check_ff5879871bbb_22 : Rule := ⟨"新建住宅竣工验收后，权利人", .instruction, "按照《不动产登记暂行条例》《不动产登记暂行条例实施细则》的规定", "提供登记材料"⟩
theorem rule_ff5879871bbb_22 (e : Evidence) :
    review check_ff5879871bbb_22 e = .missing ↔ gap check_ff5879871bbb_22 e :=
  gap_iff check_ff5879871bbb_22 e
example : tests check_ff5879871bbb_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
