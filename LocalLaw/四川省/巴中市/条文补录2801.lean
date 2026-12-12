import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第十四条（节选）　乡镇人民政府（街道办事处）应当组织村（居）民委员会建设符合环境保护要求的易腐垃圾和有机废弃物处理设施，
组织职责核对
-/
def check_d3b3ec594ca7_14 : Rule := ⟨"乡镇人民政府（街道办事处）", .coordination, "组织", "村（居）民委员会建设符合环境保护要求的易腐垃圾和有机废弃物处理设施"⟩
theorem rule_d3b3ec594ca7_14 (e : Evidence) :
    review check_d3b3ec594ca7_14 e = .met ↔ fulfilled check_d3b3ec594ca7_14 e :=
  met_iff check_d3b3ec594ca7_14 e
example : tests check_d3b3ec594ca7_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第十七条（节选）　乡镇人民政府（街道办事处）应当督促村（居）民委员会管理和维护本村（社区）的乡村清洁设施设备。
督促职责核对
-/
def check_d3b3ec594ca7_17 : Rule := ⟨"乡镇人民政府（街道办事处）", .procedure, "督促", "村（居）民委员会管理和维护本村（社区）的乡村清洁设施设备"⟩
theorem rule_d3b3ec594ca7_17 (e : Evidence) :
    review check_d3b3ec594ca7_17 e = .met ↔ fulfilled check_d3b3ec594ca7_17 e :=
  met_iff check_d3b3ec594ca7_17 e
example : tests check_d3b3ec594ca7_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十七条（节选）　研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、市人民代表大会代表和有关专家等方面的意见，
听取职责核对
-/
def check_a86a5b2b49ea_17 : Rule := ⟨"研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、市人民代表大会代表和有关专家等方面的意见"⟩
theorem rule_a86a5b2b49ea_17 (e : Evidence) :
    review check_a86a5b2b49ea_17 e = .met ↔ fulfilled check_a86a5b2b49ea_17 e :=
  met_iff check_a86a5b2b49ea_17 e
example : tests check_a86a5b2b49ea_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十二条（节选）　市、县级人民政府污水处理主管部门应当会同本级人民政府生态环境主管部门根据污水处理规划、污水排放量、受纳水体的环境功能等因素，
会同职责核对
-/
def check_fde7b61664bb_12 : Rule := ⟨"市、县级人民政府污水处理主管部门", .coordination, "会同", "本级人民政府生态环境主管部门根据污水处理规划、污水排放量、受纳水体的环境功能等因素"⟩
theorem rule_fde7b61664bb_12 (e : Evidence) :
    review check_fde7b61664bb_12 e = .met ↔ fulfilled check_fde7b61664bb_12 e :=
  met_iff check_fde7b61664bb_12 e
example : tests check_fde7b61664bb_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三十七条（节选）　市、县级人民政府污水处理主管部门应当会同本级人民政府生态环境主管部门定期对城市、县城、乡镇、工业集聚区污水集中处理设施的运行管理进行综合考核，
会同职责核对
-/
def check_fde7b61664bb_37 : Rule := ⟨"市、县级人民政府污水处理主管部门", .coordination, "会同", "本级人民政府生态环境主管部门定期对城市、县城、乡镇、工业集聚区污水集中处理设施的运行管理进行综合考核"⟩
theorem rule_fde7b61664bb_37 (e : Evidence) :
    review check_fde7b61664bb_37 e = .met ↔ fulfilled check_fde7b61664bb_37 e :=
  met_iff check_fde7b61664bb_37 e
example : tests check_fde7b61664bb_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十三条（节选）　机动车驾驶人应当督促乘车人按照规定使用安全带。
督促职责核对
-/
def check_489506208185_33 : Rule := ⟨"机动车驾驶人", .procedure, "督促", "乘车人按照规定使用安全带"⟩
theorem rule_489506208185_33 (e : Evidence) :
    review check_489506208185_33 e = .met ↔ fulfilled check_489506208185_33 e :=
  met_iff check_489506208185_33 e
example : tests check_489506208185_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十四条（节选）　市、县级人民政府应当组织相关主管部门定期会商城市道路交通秩序管理工作，
组织职责核对
-/
def check_489506208185_34 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "相关主管部门定期会商城市道路交通秩序管理工作"⟩
theorem rule_489506208185_34 (e : Evidence) :
    review check_489506208185_34 e = .met ↔ fulfilled check_489506208185_34 e :=
  met_iff check_489506208185_34 e
example : tests check_489506208185_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十条（节选）　市、县级人民政府应当组织有关部门对城市饮用水水源一级、二级保护区内已设置的排污口和其他主要污染源进行调查，
组织职责核对
-/
def check_c5f5dd99b720_20 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "有关部门对城市饮用水水源一级、二级保护区内已设置的排污口和其他主要污染源进行调查"⟩
theorem rule_c5f5dd99b720_20 (e : Evidence) :
    review check_c5f5dd99b720_20 e = .met ↔ fulfilled check_c5f5dd99b720_20 e :=
  met_iff check_c5f5dd99b720_20 e
example : tests check_c5f5dd99b720_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十五条（节选）　市、县级人民政府应当组织相关部门加强对汛期、枯水期的城市饮用水水源污染风险源的监控，
组织职责核对
-/
def check_c5f5dd99b720_35 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "相关部门加强对汛期、枯水期的城市饮用水水源污染风险源的监控"⟩
theorem rule_c5f5dd99b720_35 (e : Evidence) :
    review check_c5f5dd99b720_35 e = .met ↔ fulfilled check_c5f5dd99b720_35 e :=
  met_iff check_c5f5dd99b720_35 e
example : tests check_c5f5dd99b720_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十条（节选）　公共设施管理维护单位应当加强日常检查，
加强工作力度核对
-/
def check_fcefaa2f431f_20 : Rule := ⟨"公共设施管理维护单位", .strengthen, "加强", "日常检查"⟩
theorem rule_fcefaa2f431f_20 (e : Evidence) :
    review check_fcefaa2f431f_20 e = .met ↔ fulfilled check_fcefaa2f431f_20 e :=
  met_iff check_fcefaa2f431f_20 e
example : tests check_fcefaa2f431f_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第三十二条（节选）　对信用状况不良的，应当加强日常监管，
加强工作力度核对
-/
def check_fcefaa2f431f_32 : Rule := ⟨"对信用状况不良的，", .strengthen, "加强", "日常监管"⟩
theorem rule_fcefaa2f431f_32 (e : Evidence) :
    review check_fcefaa2f431f_32 e = .met ↔ fulfilled check_fcefaa2f431f_32 e :=
  met_iff check_fcefaa2f431f_32 e
example : tests check_fcefaa2f431f_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第十二条（节选）　对新发现的不可移动红军文物，市、县级人民政府文物行政主管部门应当组织专家进行评审。
组织职责核对
-/
def check_05d6aa0fa83f_12 : Rule := ⟨"对新发现的不可移动红军文物，市、县级人民政府文物行政主管部门", .coordination, "组织", "专家进行评审"⟩
theorem rule_05d6aa0fa83f_12 (e : Evidence) :
    review check_05d6aa0fa83f_12 e = .met ↔ fulfilled check_05d6aa0fa83f_12 e :=
  met_iff check_05d6aa0fa83f_12 e
example : tests check_05d6aa0fa83f_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
