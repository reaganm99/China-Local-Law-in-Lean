import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第五条（节选）　历史文化名城名镇所在地县级市（区）人民政府，应当结合本地实际，建立相应的保护工作议事协调机制；
结合特定情况办理
-/
def check_906544868dc1_5 : Rule := ⟨"历史文化名城名镇所在地县级市（区）人民政府，", .consider, "结合本地实际", "建立相应的保护工作议事协调机制"⟩
theorem rule_906544868dc1_5 (e : Evidence) :
    review check_906544868dc1_5 e = .missing ↔ gap check_906544868dc1_5 e :=
  gap_iff check_906544868dc1_5 e
example : tests check_906544868dc1_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十一条（节选）　历史文化名城名镇所在地市、县级市（区）、镇人民政府，应当按照保护规划和统一管理要求，组织实施保护工作。
依明示要求办理
-/
def check_906544868dc1_21 : Rule := ⟨"历史文化名城名镇所在地市、县级市（区）、镇人民政府，", .instruction, "按照保护规划和统一管理要求", "组织实施保护工作"⟩
theorem rule_906544868dc1_21 (e : Evidence) :
    review check_906544868dc1_21 e = .missing ↔ gap check_906544868dc1_21 e :=
  gap_iff check_906544868dc1_21 e
example : tests check_906544868dc1_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当按照保护规划的要求，优先安排建设和改善历史城区、历史文化街区、历史文化名镇、历史地段保护范围内的道路、消防、供水、排水、电力、公共卫生、环境保护等基础设施。
依明示要求办理
-/
def check_906544868dc1_22 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照保护规划的要求", "优先安排建设和改善历史城区、历史文化街区、历史文化名镇、历史地段保护范围内的道路、消防、供水、排水、电力、公共卫生、环境保护等基础设施"⟩
theorem rule_906544868dc1_22 (e : Evidence) :
    review check_906544868dc1_22 e = .missing ↔ gap check_906544868dc1_22 e :=
  gap_iff check_906544868dc1_22 e
example : tests check_906544868dc1_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十一条（节选）　市、县级市人民政府应当根据历史建筑、泰州传统民居的保护需求，编制年度修缮计划，
根据实际情况办理
-/
def check_906544868dc1_31 : Rule := ⟨"市、县级市人民政府", .circumstance, "根据历史建筑、泰州传统民居的保护需求", "编制年度修缮计划"⟩
theorem rule_906544868dc1_31 (e : Evidence) :
    review check_906544868dc1_31 e = .missing ↔ gap check_906544868dc1_31 e :=
  gap_iff check_906544868dc1_31 e
example : tests check_906544868dc1_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当根据有关法律、法规的规定和水环境保护工作需要，依法划定畜禽养殖禁养区、限养区和适养区。
根据实际情况办理
-/
def check_91529792f64c_22 : Rule := ⟨"市、县级市（区）人民政府", .circumstance, "根据有关法律、法规的规定和水环境保护工作需要", "依法划定畜禽养殖禁养区、限养区和适养区"⟩
theorem rule_91529792f64c_22 (e : Evidence) :
    review check_91529792f64c_22 e = .missing ↔ gap check_91529792f64c_22 e :=
  gap_iff check_91529792f64c_22 e
example : tests check_91529792f64c_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十条（节选）　河长制工作责任单位应当按照职责分工，依法做好河湖治理管护相关工作。
依明示要求办理
-/
def check_4aee7ae41467_10 : Rule := ⟨"河长制工作责任单位", .instruction, "按照职责分工", "依法做好河湖治理管护相关工作"⟩
theorem rule_4aee7ae41467_10 (e : Evidence) :
    review check_4aee7ae41467_10 e = .missing ↔ gap check_4aee7ae41467_10 e :=
  gap_iff check_4aee7ae41467_10 e
example : tests check_4aee7ae41467_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第五条（节选）　发展改革、教育、公安、司法行政、财政、人力资源和社会保障、自然资源和规划、住房和城乡建设、城市管理、交通运输、文化广电和旅游、市场监督管理、医疗保障等部门应当按照各自职责，协同做好献血工作。
依明示要求办理
-/
def check_75d69d44958f_5 : Rule := ⟨"发展改革、教育、公安、司法行政、财政、人力资源和社会保障、自然资源和规划、住房和城乡建设、城市管理、交通运输、文化广电和旅游、市场监督管理、医疗保障等部门", .instruction, "按照各自职责", "协同做好献血工作"⟩
theorem rule_75d69d44958f_5 (e : Evidence) :
    review check_75d69d44958f_5 e = .missing ↔ gap check_75d69d44958f_5 e :=
  gap_iff check_75d69d44958f_5 e
example : tests check_75d69d44958f_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第六条（节选）　市、县级市（区）人民政府应当按照长三角知识产权一体化发展要求，加强与区域相关城市在知识产权领域的联动协作，
依明示要求办理
-/
def check_d96ca45a26fa_6 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照长三角知识产权一体化发展要求", "加强与区域相关城市在知识产权领域的联动协作"⟩
theorem rule_d96ca45a26fa_6 (e : Evidence) :
    review check_d96ca45a26fa_6 e = .missing ↔ gap check_d96ca45a26fa_6 e :=
  gap_iff check_d96ca45a26fa_6 e
example : tests check_d96ca45a26fa_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
