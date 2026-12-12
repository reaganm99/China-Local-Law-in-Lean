import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二十六条（节选）　实行市场调节价的停车设施，应当依据价格法等相关法律法规，合理制定停车收费标准，
依明示要求办理
-/
def check_7604100afbcc_26 : Rule := ⟨"实行市场调节价的停车设施，", .instruction, "依据价格法等相关法律法规", "合理制定停车收费标准"⟩
theorem rule_7604100afbcc_26 (e : Evidence) :
    review check_7604100afbcc_26 e = .missing ↔ gap check_7604100afbcc_26 e :=
  gap_iff check_7604100afbcc_26 e
example : tests check_7604100afbcc_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十五条（节选）　市、县（市、区）人民政府司法行政部门、人民法院、人民检察院等应当按照各自职责，完善多元化解纠纷机制，
依明示要求办理
-/
def check_54774c10cd03_35 : Rule := ⟨"市、县（市、区）人民政府司法行政部门、人民法院、人民检察院等", .instruction, "按照各自职责", "完善多元化解纠纷机制"⟩
theorem rule_54774c10cd03_35 (e : Evidence) :
    review check_54774c10cd03_35 e = .missing ↔ gap check_54774c10cd03_35 e :=
  gap_iff check_54774c10cd03_35 e
example : tests check_54774c10cd03_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第三条（节选）　水资源保护管理实行刚性约束制度，应当按照以水定城、以水定地、以水定人、以水定产的要求，坚持科学规划、优先保护、量水而行、集约节约利用的原则，
依明示要求办理
-/
def check_f8bb4b746ed3_3 : Rule := ⟨"水资源保护管理实行刚性约束制度，", .instruction, "按照以水定城、以水定地、以水定人、以水定产的要求", "坚持科学规划、优先保护、量水而行、集约节约利用的原则"⟩
theorem rule_f8bb4b746ed3_3 (e : Evidence) :
    review check_f8bb4b746ed3_3 e = .missing ↔ gap check_f8bb4b746ed3_3 e :=
  gap_iff check_f8bb4b746ed3_3 e
example : tests check_f8bb4b746ed3_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第七条（节选）　市、县（市、区）人民政府应当按照黄河流域综合规划、山东省现代水网建设规划和上级水资源规划，统筹考虑山水林田湖草生态修复工程有关要求，
依明示要求办理
-/
def check_f8bb4b746ed3_7 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照黄河流域综合规划、山东省现代水网建设规划和上级水资源规划", "统筹考虑山水林田湖草生态修复工程有关要求"⟩
theorem rule_f8bb4b746ed3_7 (e : Evidence) :
    review check_f8bb4b746ed3_7 e = .missing ↔ gap check_f8bb4b746ed3_7 e :=
  gap_iff check_f8bb4b746ed3_7 e
example : tests check_f8bb4b746ed3_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当按照县级统管的原则，加强农村生活供水设施以及配套管网的建设与改造，
依明示要求办理
-/
def check_f8bb4b746ed3_25 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照县级统管的原则", "加强农村生活供水设施以及配套管网的建设与改造"⟩
theorem rule_f8bb4b746ed3_25 (e : Evidence) :
    review check_f8bb4b746ed3_25 e = .missing ↔ gap check_f8bb4b746ed3_25 e :=
  gap_iff check_f8bb4b746ed3_25 e
example : tests check_f8bb4b746ed3_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第六条（节选）　其他有关部门、单位应当按照各自职责，共同做好献血工作。
依明示要求办理
-/
def check_9d554cd35a04_6 : Rule := ⟨"其他有关部门、单位", .instruction, "按照各自职责", "共同做好献血工作"⟩
theorem rule_9d554cd35a04_6 (e : Evidence) :
    review check_9d554cd35a04_6 e = .missing ↔ gap check_9d554cd35a04_6 e :=
  gap_iff check_9d554cd35a04_6 e
example : tests check_9d554cd35a04_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第七条（节选）　市、县（市、区）人民政府应当结合经济社会发展实际情况和自然条件，加强农村生活垃圾污染的防治，
结合特定情况办理
-/
def check_0b36fc171dda_7 : Rule := ⟨"市、县（市、区）人民政府", .consider, "结合经济社会发展实际情况和自然条件", "加强农村生活垃圾污染的防治"⟩
theorem rule_0b36fc171dda_7 (e : Evidence) :
    review check_0b36fc171dda_7 e = .missing ↔ gap check_0b36fc171dda_7 e :=
  gap_iff check_0b36fc171dda_7 e
example : tests check_0b36fc171dda_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第十八条（节选）　从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位以及机场、码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，应当按照国家有关环境卫生的规定，配套建设生活垃圾收集设施。
依明示要求办理
-/
def check_0b36fc171dda_18 : Rule := ⟨"从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位以及机场、码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，", .instruction, "按照国家有关环境卫生的规定", "配套建设生活垃圾收集设施"⟩
theorem rule_0b36fc171dda_18 (e : Evidence) :
    review check_0b36fc171dda_18 e = .missing ↔ gap check_0b36fc171dda_18 e :=
  gap_iff check_0b36fc171dda_18 e
example : tests check_0b36fc171dda_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十条（节选）　市、县（市、区）人民政府应当按照地域统筹、设施共享的原则，建立跨区域生活垃圾处理生态补偿机制，
依明示要求办理
-/
def check_0b36fc171dda_40 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照地域统筹、设施共享的原则", "建立跨区域生活垃圾处理生态补偿机制"⟩
theorem rule_0b36fc171dda_40 (e : Evidence) :
    review check_0b36fc171dda_40 e = .missing ↔ gap check_0b36fc171dda_40 e :=
  gap_iff check_0b36fc171dda_40 e
example : tests check_0b36fc171dda_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
