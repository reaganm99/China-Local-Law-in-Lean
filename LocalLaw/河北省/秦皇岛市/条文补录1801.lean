import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十一条（节选）　市、县级人民政府应当根据入海河流水环境质量改善和污染防治等要求，科学确定养殖规模，
依明示要求办理
-/
def check_81b68c1c9d14_21 : Rule := ⟨"市、县级人民政府", .instruction, "根据入海河流水环境质量改善和污染防治等要求", "科学确定养殖规模"⟩
theorem rule_81b68c1c9d14_21 (e : Evidence) :
    review check_81b68c1c9d14_21 e = .missing ↔ gap check_81b68c1c9d14_21 e :=
  gap_iff check_81b68c1c9d14_21 e
example : tests check_81b68c1c9d14_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第二十条（节选）　市、区人民政府应当按照保护规划要求，建设和完善山海关古城及周边基础设施和公共服务设施。
依明示要求办理
-/
def check_0dc296fb761a_20 : Rule := ⟨"市、区人民政府", .instruction, "按照保护规划要求", "建设和完善山海关古城及周边基础设施和公共服务设施"⟩
theorem rule_0dc296fb761a_20 (e : Evidence) :
    review check_0dc296fb761a_20 e = .missing ↔ gap check_0dc296fb761a_20 e :=
  gap_iff check_0dc296fb761a_20 e
example : tests check_0dc296fb761a_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十六条（节选）　市、县（区）人民政府应当按照重点治理工作要求，建立健全治理协作和联动机制，
依明示要求办理
-/
def check_c340d8a07de7_26 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照重点治理工作要求", "建立健全治理协作和联动机制"⟩
theorem rule_c340d8a07de7_26 (e : Evidence) :
    review check_c340d8a07de7_26 e = .missing ↔ gap check_c340d8a07de7_26 e :=
  gap_iff check_c340d8a07de7_26 e
example : tests check_c340d8a07de7_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十三条（节选）　市、县（区）人民政府应当根据国家、省有关规定，加强对民宿的统筹规划，
依明示要求办理
-/
def check_c815a808ddc9_33 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据国家、省有关规定", "加强对民宿的统筹规划"⟩
theorem rule_c815a808ddc9_33 (e : Evidence) :
    review check_c815a808ddc9_33 e = .missing ↔ gap check_c815a808ddc9_33 e :=
  gap_iff check_c815a808ddc9_33 e
example : tests check_c815a808ddc9_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第四条（节选）　自然资源和规划、发展和改革、旅游和文化广电、城市管理综合行政执法、住房和城乡建设、生态环境、卫生健康、市场监督管理、应急管理、海事、公安、林业等部门应当按照各自法定职责，做好海水浴场相关管理工作。
依明示要求办理
-/
def check_89e5066661fc_4 : Rule := ⟨"自然资源和规划、发展和改革、旅游和文化广电、城市管理综合行政执法、住房和城乡建设、生态环境、卫生健康、市场监督管理、应急管理、海事、公安、林业等部门", .instruction, "按照各自法定职责", "做好海水浴场相关管理工作"⟩
theorem rule_89e5066661fc_4 (e : Evidence) :
    review check_89e5066661fc_4 e = .missing ↔ gap check_89e5066661fc_4 e :=
  gap_iff check_89e5066661fc_4 e
example : tests check_89e5066661fc_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第六十条（节选）　业主大会决定自行管理住宅专项维修资金的，应当按照国家、省、市有关规定，建立住宅专项维修资金管理制度，
依明示要求办理
-/
def check_a896823fe225_60 : Rule := ⟨"业主大会决定自行管理住宅专项维修资金的，", .instruction, "按照国家、省、市有关规定", "建立住宅专项维修资金管理制度"⟩
theorem rule_a896823fe225_60 (e : Evidence) :
    review check_a896823fe225_60 e = .missing ↔ gap check_a896823fe225_60 e :=
  gap_iff check_a896823fe225_60 e
example : tests check_a896823fe225_60 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
