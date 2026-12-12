import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十六条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_72594047bd5b_26 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_72594047bd5b_26 (e : Evidence) :
    review check_72594047bd5b_26 e = .missing ↔ gap check_72594047bd5b_26 e :=
  gap_iff check_72594047bd5b_26 e
example : tests check_72594047bd5b_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十七条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门和文物主管部门应当根据历史建筑保护的需要，提供维护修缮等方面的信息和技术指导。
根据实际情况办理
-/
def check_08d775fd3901_27 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设主管部门和文物主管部门", .circumstance, "根据历史建筑保护的需要", "提供维护修缮等方面的信息和技术指导"⟩
theorem rule_08d775fd3901_27 (e : Evidence) :
    review check_08d775fd3901_27 e = .missing ↔ gap check_08d775fd3901_27 e :=
  gap_iff check_08d775fd3901_27 e
example : tests check_08d775fd3901_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其相关部门应当依据历史文化街区保护规划的要求，组织建设和完善历史文化街区相关道路、供水、排水、供电、环卫、消防等基础设施。
依明示要求办理
-/
def check_08d775fd3901_39 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .instruction, "依据历史文化街区保护规划的要求", "组织建设和完善历史文化街区相关道路、供水、排水、供电、环卫、消防等基础设施"⟩
theorem rule_08d775fd3901_39 (e : Evidence) :
    review check_08d775fd3901_39 e = .missing ↔ gap check_08d775fd3901_39 e :=
  gap_iff check_08d775fd3901_39 e
example : tests check_08d775fd3901_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据本地实际，组织编制市容和环境卫生事业发展规划，
根据实际情况办理
-/
def check_76429ab315e3_8 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本地实际", "组织编制市容和环境卫生事业发展规划"⟩
theorem rule_76429ab315e3_8 (e : Evidence) :
    review check_76429ab315e3_8 e = .missing ↔ gap check_76429ab315e3_8 e :=
  gap_iff check_76429ab315e3_8 e
example : tests check_76429ab315e3_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第五十六条（节选）　市容环卫行政主管部门应当根据环境卫生专项规划及环境卫生设施的设置标准，制定公共厕所、垃圾中转站、大件生活垃圾投放点、垃圾处置设施等环境卫生设施建设年度实施计划，
依明示要求办理
-/
def check_76429ab315e3_56 : Rule := ⟨"市容环卫行政主管部门", .instruction, "根据环境卫生专项规划及环境卫生设施的设置标准", "制定公共厕所、垃圾中转站、大件生活垃圾投放点、垃圾处置设施等环境卫生设施建设年度实施计划"⟩
theorem rule_76429ab315e3_56 (e : Evidence) :
    review check_76429ab315e3_56 e = .missing ↔ gap check_76429ab315e3_56 e :=
  gap_iff check_76429ab315e3_56 e
example : tests check_76429ab315e3_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十九条（节选）　工会、共青团、妇联和残联等群团组织应当根据各自章程规定，组织开展关爱困难家庭、留守儿童、空巢老人和残障人士等社会公益活动。
依明示要求办理
-/
def check_b44bda08991f_39 : Rule := ⟨"工会、共青团、妇联和残联等群团组织", .instruction, "根据各自章程规定", "组织开展关爱困难家庭、留守儿童、空巢老人和残障人士等社会公益活动"⟩
theorem rule_b44bda08991f_39 (e : Evidence) :
    review check_b44bda08991f_39 e = .missing ↔ gap check_b44bda08991f_39 e :=
  gap_iff check_b44bda08991f_39 e
example : tests check_b44bda08991f_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当根据流域生态环境功能需要，组织开展河流、湖泊、湿地保护与修复，
根据实际情况办理
-/
def check_958467b713fd_24 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据流域生态环境功能需要", "组织开展河流、湖泊、湿地保护与修复"⟩
theorem rule_958467b713fd_24 (e : Evidence) :
    review check_958467b713fd_24 e = .missing ↔ gap check_958467b713fd_24 e :=
  gap_iff check_958467b713fd_24 e
example : tests check_958467b713fd_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第五条（节选）　发展改革、财政、水行政、自然资源和规划、生态环境、气象、林业、交通运输、应急管理等主管部门应当按照各自职责，加强配合协调，
依明示要求办理
-/
def check_660871b695af_5 : Rule := ⟨"发展改革、财政、水行政、自然资源和规划、生态环境、气象、林业、交通运输、应急管理等主管部门", .instruction, "按照各自职责", "加强配合协调"⟩
theorem rule_660871b695af_5 (e : Evidence) :
    review check_660871b695af_5 e = .missing ↔ gap check_660871b695af_5 e :=
  gap_iff check_660871b695af_5 e
example : tests check_660871b695af_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十七条（节选）　供水、供电、供气等专业经营单位应当根据国家、省有关规定，建立安全检查制度，
依明示要求办理
-/
def check_e431ec3760cc_17 : Rule := ⟨"供水、供电、供气等专业经营单位", .instruction, "根据国家、省有关规定", "建立安全检查制度"⟩
theorem rule_e431ec3760cc_17 (e : Evidence) :
    review check_e431ec3760cc_17 e = .missing ↔ gap check_e431ec3760cc_17 e :=
  gap_iff check_e431ec3760cc_17 e
example : tests check_e431ec3760cc_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
