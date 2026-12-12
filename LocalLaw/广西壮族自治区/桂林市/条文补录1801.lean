import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第五条（节选）　商务、市场监督管理、农业农村、发展和改革、科学技术、文化广电和旅游、财政、人力资源和社会保障、自然资源、卫生健康、生态环境、交通运输、统计等主管部门应当按照各自职责，做好桂林米粉产业发展的相关工作。
依明示要求办理
-/
def check_5b2b4ccb410b_5 : Rule := ⟨"商务、市场监督管理、农业农村、发展和改革、科学技术、文化广电和旅游、财政、人力资源和社会保障、自然资源、卫生健康、生态环境、交通运输、统计等主管部门", .instruction, "按照各自职责", "做好桂林米粉产业发展的相关工作"⟩
theorem rule_5b2b4ccb410b_5 (e : Evidence) :
    review check_5b2b4ccb410b_5 e = .missing ↔ gap check_5b2b4ccb410b_5 e :=
  gap_iff check_5b2b4ccb410b_5 e
example : tests check_5b2b4ccb410b_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十二条（节选）　市、县级人民政府及其相关主管部门应当根据桂林米粉产业高质量发展需要，制定具体扶持和激励政策，
根据实际情况办理
-/
def check_5b2b4ccb410b_22 : Rule := ⟨"市、县级人民政府及其相关主管部门", .circumstance, "根据桂林米粉产业高质量发展需要", "制定具体扶持和激励政策"⟩
theorem rule_5b2b4ccb410b_22 (e : Evidence) :
    review check_5b2b4ccb410b_22 e = .missing ↔ gap check_5b2b4ccb410b_22 e :=
  gap_iff check_5b2b4ccb410b_22 e
example : tests check_5b2b4ccb410b_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第二十条（节选）　灵渠保护管理机构应当按照国家有关规定，及时组织对灵渠进行保护、修缮，
依明示要求办理
-/
def check_7d08e748f54f_20 : Rule := ⟨"灵渠保护管理机构", .instruction, "按照国家有关规定", "及时组织对灵渠进行保护、修缮"⟩
theorem rule_7d08e748f54f_20 (e : Evidence) :
    review check_7d08e748f54f_20 e = .missing ↔ gap check_7d08e748f54f_20 e :=
  gap_iff check_7d08e748f54f_20 e
example : tests check_7d08e748f54f_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
