import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第七条（节选）　市、旗县级人民政府住房和城乡建设主管部门应当根据城市供水专项规划和用水需求，制定本行政区域的城市供水设施年度建设计划，
根据实际情况办理
-/
def check_4b196dc35cd1_7 : Rule := ⟨"市、旗县级人民政府住房和城乡建设主管部门", .circumstance, "根据城市供水专项规划和用水需求", "制定本行政区域的城市供水设施年度建设计划"⟩
theorem rule_4b196dc35cd1_7 (e : Evidence) :
    review check_4b196dc35cd1_7 e = .missing ↔ gap check_4b196dc35cd1_7 e :=
  gap_iff check_4b196dc35cd1_7 e
example : tests check_4b196dc35cd1_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十二条（节选）　城市供水单位应当根据城市供水设施安全保护范围和保护要求，设立明显保护标志，
依明示要求办理
-/
def check_4b196dc35cd1_22 : Rule := ⟨"城市供水单位", .instruction, "根据城市供水设施安全保护范围和保护要求", "设立明显保护标志"⟩
theorem rule_4b196dc35cd1_22 (e : Evidence) :
    review check_4b196dc35cd1_22 e = .missing ↔ gap check_4b196dc35cd1_22 e :=
  gap_iff check_4b196dc35cd1_22 e
example : tests check_4b196dc35cd1_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第九条（节选）　市、旗县级人民政府排水主管部门应当根据城市排水专项规划和发展情况，制定本行政区域的城市排水设施年度建设计划并组织实施。
根据实际情况办理
-/
def check_b81ffa0b4bf9_9 : Rule := ⟨"市、旗县级人民政府排水主管部门", .circumstance, "根据城市排水专项规划和发展情况", "制定本行政区域的城市排水设施年度建设计划并组织实施"⟩
theorem rule_b81ffa0b4bf9_9 (e : Evidence) :
    review check_b81ffa0b4bf9_9 e = .missing ↔ gap check_b81ffa0b4bf9_9 e :=
  gap_iff check_b81ffa0b4bf9_9 e
example : tests check_b81ffa0b4bf9_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十一条（节选）　新建、改建、扩建建设项目应当按照城市排水专项规划等要求，建设雨水源头减排、收集利用、调蓄等设施，
依明示要求办理
-/
def check_b81ffa0b4bf9_11 : Rule := ⟨"新建、改建、扩建建设项目", .instruction, "按照城市排水专项规划等要求", "建设雨水源头减排、收集利用、调蓄等设施"⟩
theorem rule_b81ffa0b4bf9_11 (e : Evidence) :
    review check_b81ffa0b4bf9_11 e = .missing ↔ gap check_b81ffa0b4bf9_11 e :=
  gap_iff check_b81ffa0b4bf9_11 e
example : tests check_b81ffa0b4bf9_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三十六条（节选）　城市排水设施运行维护单位应当根据设施安全保护范围和保护要求，设立明显保护标志，
依明示要求办理
-/
def check_b81ffa0b4bf9_36 : Rule := ⟨"城市排水设施运行维护单位", .instruction, "根据设施安全保护范围和保护要求", "设立明显保护标志"⟩
theorem rule_b81ffa0b4bf9_36 (e : Evidence) :
    review check_b81ffa0b4bf9_36 e = .missing ↔ gap check_b81ffa0b4bf9_36 e :=
  gap_iff check_b81ffa0b4bf9_36 e
example : tests check_b81ffa0b4bf9_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第十四条（节选）　校外托管机构是安全管理第一责任人，应当根据需要，制定应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案，
根据实际情况办理
-/
def check_de3ca5baed3b_14 : Rule := ⟨"校外托管机构是安全管理第一责任人，", .circumstance, "根据需要", "制定应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案"⟩
theorem rule_de3ca5baed3b_14 (e : Evidence) :
    review check_de3ca5baed3b_14 e = .missing ↔ gap check_de3ca5baed3b_14 e :=
  gap_iff check_de3ca5baed3b_14 e
example : tests check_de3ca5baed3b_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第六条（节选）　市、旗县级人民政府应当依据上一级人民政府防沙治沙规划，组织编制本行政区域防沙治沙规划，
依明示要求办理
-/
def check_9fc27101db85_6 : Rule := ⟨"市、旗县级人民政府", .instruction, "依据上一级人民政府防沙治沙规划", "组织编制本行政区域防沙治沙规划"⟩
theorem rule_9fc27101db85_6 (e : Evidence) :
    review check_9fc27101db85_6 e = .missing ↔ gap check_9fc27101db85_6 e :=
  gap_iff check_9fc27101db85_6 e
example : tests check_9fc27101db85_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第六条（节选）　苏木乡镇人民政府、街道办事处应当按照上级人民政府及精神文明建设委员会要求，做好本行政区域内移风易俗工作。
依明示要求办理
-/
def check_bb92fda25d60_6 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .instruction, "按照上级人民政府及精神文明建设委员会要求", "做好本行政区域内移风易俗工作"⟩
theorem rule_bb92fda25d60_6 (e : Evidence) :
    review check_bb92fda25d60_6 e = .missing ↔ gap check_bb92fda25d60_6 e :=
  gap_iff check_bb92fda25d60_6 e
example : tests check_bb92fda25d60_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第六条（节选）　市、旗两级人民政府生态环境主管部门负责保护区的综合管理，林业和草原主管部门主管保护区的工作，农牧、水务、公安、自然资源、交通运输、住房和城乡建设、文化旅游等有关部门应当按照各自职责，做好保护区相关工作。
依明示要求办理
-/
def check_8b0ce4593f62_6 : Rule := ⟨"市、旗两级人民政府生态环境主管部门负责保护区的综合管理，林业和草原主管部门主管保护区的工作，农牧、水务、公安、自然资源、交通运输、住房和城乡建设、文化旅游等有关部门", .instruction, "按照各自职责", "做好保护区相关工作"⟩
theorem rule_8b0ce4593f62_6 (e : Evidence) :
    review check_8b0ce4593f62_6 e = .missing ↔ gap check_8b0ce4593f62_6 e :=
  gap_iff check_8b0ce4593f62_6 e
example : tests check_8b0ce4593f62_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
