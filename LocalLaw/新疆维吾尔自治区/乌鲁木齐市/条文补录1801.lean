import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第十条（节选）　市、区（县）人民政府应当根据老年人自然增长和经济社会发展水平，逐步增加居家养老基本公共服务内容，
根据实际情况办理
-/
def check_8bd8b17d80c3_10 : Rule := ⟨"市、区（县）人民政府", .circumstance, "根据老年人自然增长和经济社会发展水平", "逐步增加居家养老基本公共服务内容"⟩
theorem rule_8bd8b17d80c3_10 (e : Evidence) :
    review check_8bd8b17d80c3_10 e = .missing ↔ gap check_8bd8b17d80c3_10 e :=
  gap_iff check_8bd8b17d80c3_10 e
example : tests check_8bd8b17d80c3_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十六条（节选）　市、区（县）人民政府应当根据公共消防安全需要，合理规划建设消防站，
根据实际情况办理
-/
def check_1750f1c76530_26 : Rule := ⟨"市、区（县）人民政府", .circumstance, "根据公共消防安全需要", "合理规划建设消防站"⟩
theorem rule_1750f1c76530_26 (e : Evidence) :
    review check_1750f1c76530_26 e = .missing ↔ gap check_1750f1c76530_26 e :=
  gap_iff check_1750f1c76530_26 e
example : tests check_1750f1c76530_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第七条（节选）　工会、共青团、妇联、残联、红十字会等社会团体应当按照各自职责，做好突发公共卫生事件应急工作。
依明示要求办理
-/
def check_69ddfbab9c65_7 : Rule := ⟨"工会、共青团、妇联、残联、红十字会等社会团体", .instruction, "按照各自职责", "做好突发公共卫生事件应急工作"⟩
theorem rule_69ddfbab9c65_7 (e : Evidence) :
    review check_69ddfbab9c65_7 e = .missing ↔ gap check_69ddfbab9c65_7 e :=
  gap_iff check_69ddfbab9c65_7 e
example : tests check_69ddfbab9c65_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第二十二条（节选）　市、区（县）人民政府应当根据国家有关规定，建立健全突发公共卫生事件监测预警系统，
依明示要求办理
-/
def check_69ddfbab9c65_22 : Rule := ⟨"市、区（县）人民政府", .instruction, "根据国家有关规定", "建立健全突发公共卫生事件监测预警系统"⟩
theorem rule_69ddfbab9c65_22 (e : Evidence) :
    review check_69ddfbab9c65_22 e = .missing ↔ gap check_69ddfbab9c65_22 e :=
  gap_iff check_69ddfbab9c65_22 e
example : tests check_69ddfbab9c65_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第二十四条（节选）　卫生健康、市场监督管理、农业农村、城市管理、林业和草原、教育、民政、交通等部门应当按照监测方案的要求和职责，开展相关监测工作，
依明示要求办理
-/
def check_69ddfbab9c65_24 : Rule := ⟨"卫生健康、市场监督管理、农业农村、城市管理、林业和草原、教育、民政、交通等部门", .instruction, "按照监测方案的要求和职责", "开展相关监测工作"⟩
theorem rule_69ddfbab9c65_24 (e : Evidence) :
    review check_69ddfbab9c65_24 e = .missing ↔ gap check_69ddfbab9c65_24 e :=
  gap_iff check_69ddfbab9c65_24 e
example : tests check_69ddfbab9c65_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
