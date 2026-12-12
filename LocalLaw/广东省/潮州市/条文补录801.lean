import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第五条（节选）　市、县（区）人民政府农业农村主管部门负责茶叶生产的指导、服务、监督工作；
直接负责事项
-/
def check_11821b26a3c3_5 : Rule := ⟨.direct, "市、县（区）人民政府农业农村主管部门", "茶叶生产的指导、服务、监督工作"⟩
theorem rule_11821b26a3c3_5 (x : Record) :
    assess check_11821b26a3c3_5 x = .missing ↔
      x.inScope check_11821b26a3c3_5.office check_11821b26a3c3_5.matter = .yes ∧
      allocation check_11821b26a3c3_5 x = .yes ∧ x.performed check_11821b26a3c3_5.office check_11821b26a3c3_5.matter = .no :=
  missing_iff _ _
example : tests check_11821b26a3c3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十七条（节选）　市人民代表大会有关的专门委员会和市人民代表大会常务委员会有关的工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_03071e0ac407_17 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会和市人民代表大会常务委员会有关的工作机构", "组织实施"⟩
theorem rule_03071e0ac407_17 (x : Record) :
    assess check_03071e0ac407_17 x = .missing ↔
      x.inScope check_03071e0ac407_17.office check_03071e0ac407_17.matter = .yes ∧
      allocation check_03071e0ac407_17 x = .yes ∧ x.performed check_03071e0ac407_17.office check_03071e0ac407_17.matter = .no :=
  missing_iff _ _
example : tests check_03071e0ac407_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第四条（节选）　镇人民政府或者林场管理机构负责本区域内古茶树保护、管理和利用相关的具体工作。
直接负责事项
-/
def check_c1244ccf90f3_4 : Rule := ⟨.direct, "镇人民政府或者林场管理机构", "本区域内古茶树保护、管理和利用相关的具体工作"⟩
theorem rule_c1244ccf90f3_4 (x : Record) :
    assess check_c1244ccf90f3_4 x = .missing ↔
      x.inScope check_c1244ccf90f3_4.office check_c1244ccf90f3_4.matter = .yes ∧
      allocation check_c1244ccf90f3_4 x = .yes ∧ x.performed check_c1244ccf90f3_4.office check_c1244ccf90f3_4.matter = .no :=
  missing_iff _ _
example : tests check_c1244ccf90f3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第五条（节选）　市、县（区）市容和环境卫生行政主管部门负责本行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_33d3ab6c70fc_5 : Rule := ⟨.direct, "市、县（区）市容和环境卫生行政主管部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_33d3ab6c70fc_5 (x : Record) :
    assess check_33d3ab6c70fc_5 x = .missing ↔
      x.inScope check_33d3ab6c70fc_5.office check_33d3ab6c70fc_5.matter = .yes ∧
      allocation check_33d3ab6c70fc_5 x = .yes ∧ x.performed check_33d3ab6c70fc_5.office check_33d3ab6c70fc_5.matter = .no :=
  missing_iff _ _
example : tests check_33d3ab6c70fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第四条（节选）　村（居）民委员会负责协助市、县（区）有关主管部门和镇人民政府、街道办事处开展扬尘污染防治工作。
直接负责事项
-/
def check_d550d5eb17b2_4 : Rule := ⟨.direct, "村（居）民委员会", "协助市、县（区）有关主管部门和镇人民政府、街道办事处开展扬尘污染防治工作"⟩
theorem rule_d550d5eb17b2_4 (x : Record) :
    assess check_d550d5eb17b2_4 x = .missing ↔
      x.inScope check_d550d5eb17b2_4.office check_d550d5eb17b2_4.matter = .yes ∧
      allocation check_d550d5eb17b2_4 x = .yes ∧ x.performed check_d550d5eb17b2_4.office check_d550d5eb17b2_4.matter = .no :=
  missing_iff _ _
example : tests check_d550d5eb17b2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第五条（节选）　城市管理和综合执法部门负责市政工程施工、城市道路保洁、城市绿化作业等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_d550d5eb17b2_5 : Rule := ⟨.direct, "城市管理和综合执法部门", "市政工程施工、城市道路保洁、城市绿化作业等扬尘污染防治的监督管理工作"⟩
theorem rule_d550d5eb17b2_5 (x : Record) :
    assess check_d550d5eb17b2_5 x = .missing ↔
      x.inScope check_d550d5eb17b2_5.office check_d550d5eb17b2_5.matter = .yes ∧
      allocation check_d550d5eb17b2_5 x = .yes ∧ x.performed check_d550d5eb17b2_5.office check_d550d5eb17b2_5.matter = .no :=
  missing_iff _ _
example : tests check_d550d5eb17b2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第五条（节选）　市、县（区）文化和旅游主管部门负责本行政区域内旅游工作的统筹协调、行业指导、旅游推广、公共服务和监督管理等工作。
直接负责事项
-/
def check_2b4f352f131a_5 : Rule := ⟨.direct, "市、县（区）文化和旅游主管部门", "本行政区域内旅游工作的统筹协调、行业指导、旅游推广、公共服务和监督管理等工作"⟩
theorem rule_2b4f352f131a_5 (x : Record) :
    assess check_2b4f352f131a_5 x = .missing ↔
      x.inScope check_2b4f352f131a_5.office check_2b4f352f131a_5.matter = .yes ∧
      allocation check_2b4f352f131a_5 x = .yes ∧ x.performed check_2b4f352f131a_5.office check_2b4f352f131a_5.matter = .no :=
  missing_iff _ _
example : tests check_2b4f352f131a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第六条（节选）　市、县（区）精神文明建设委员会办事机构负责本行政区域内文明行为促进工作的组织协调、督促检查等工作。
直接负责事项
-/
def check_16a035487d98_6 : Rule := ⟨.direct, "市、县（区）精神文明建设委员会办事机构", "本行政区域内文明行为促进工作的组织协调、督促检查等工作"⟩
theorem rule_16a035487d98_6 (x : Record) :
    assess check_16a035487d98_6 x = .missing ↔
      x.inScope check_16a035487d98_6.office check_16a035487d98_6.matter = .yes ∧
      allocation check_16a035487d98_6 x = .yes ∧ x.performed check_16a035487d98_6.office check_16a035487d98_6.matter = .no :=
  missing_iff _ _
example : tests check_16a035487d98_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第六条（节选）　市、县（区）人民政府文化和旅游主管部门负责本行政区域内潮剧的保护、传承、传播与发展等工作。
直接负责事项
-/
def check_6261a15caed8_6 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "本行政区域内潮剧的保护、传承、传播与发展等工作"⟩
theorem rule_6261a15caed8_6 (x : Record) :
    assess check_6261a15caed8_6 x = .missing ↔
      x.inScope check_6261a15caed8_6.office check_6261a15caed8_6.matter = .yes ∧
      allocation check_6261a15caed8_6 x = .yes ∧ x.performed check_6261a15caed8_6.office check_6261a15caed8_6.matter = .no :=
  missing_iff _ _
example : tests check_6261a15caed8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第四条（节选）　市、县（区）发展和改革部门负责本行政区域内电力设施建设与保护的监督管理工作。
直接负责事项
-/
def check_741c424fed92_4 : Rule := ⟨.direct, "市、县（区）发展和改革部门", "本行政区域内电力设施建设与保护的监督管理工作"⟩
theorem rule_741c424fed92_4 (x : Record) :
    assess check_741c424fed92_4 x = .missing ↔
      x.inScope check_741c424fed92_4.office check_741c424fed92_4.matter = .yes ∧
      allocation check_741c424fed92_4 x = .yes ∧ x.performed check_741c424fed92_4.office check_741c424fed92_4.matter = .no :=
  missing_iff _ _
example : tests check_741c424fed92_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第六条（节选）　市、县（区）文化主管部门负责本行政区域内畲族文化保护、传承和发展工作。
直接负责事项
-/
def check_87f4c2b0d161_6 : Rule := ⟨.direct, "市、县（区）文化主管部门", "本行政区域内畲族文化保护、传承和发展工作"⟩
theorem rule_87f4c2b0d161_6 (x : Record) :
    assess check_87f4c2b0d161_6 x = .missing ↔
      x.inScope check_87f4c2b0d161_6.office check_87f4c2b0d161_6.matter = .yes ∧
      allocation check_87f4c2b0d161_6 x = .yes ∧ x.performed check_87f4c2b0d161_6.office check_87f4c2b0d161_6.matter = .no :=
  missing_iff _ _
example : tests check_87f4c2b0d161_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第六条（节选）　市、县（区）人民政府文物行政主管部门负责本级行政区域内文物类红色文化资源保护利用工作。
直接负责事项
-/
def check_c27a8ab3f674_6 : Rule := ⟨.direct, "市、县（区）人民政府文物行政主管部门", "本级行政区域内文物类红色文化资源保护利用工作"⟩
theorem rule_c27a8ab3f674_6 (x : Record) :
    assess check_c27a8ab3f674_6 x = .missing ↔
      x.inScope check_c27a8ab3f674_6.office check_c27a8ab3f674_6.matter = .yes ∧
      allocation check_c27a8ab3f674_6 x = .yes ∧ x.performed check_c27a8ab3f674_6.office check_c27a8ab3f674_6.matter = .no :=
  missing_iff _ _
example : tests check_c27a8ab3f674_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第五条（节选）　市、县（区）水行政主管部门负责本行政区域内韩江流域水资源保护、河道综合治理监督管理工作。
直接负责事项
-/
def check_2c098f55f5e7_5 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "本行政区域内韩江流域水资源保护、河道综合治理监督管理工作"⟩
theorem rule_2c098f55f5e7_5 (x : Record) :
    assess check_2c098f55f5e7_5 x = .missing ↔
      x.inScope check_2c098f55f5e7_5.office check_2c098f55f5e7_5.matter = .yes ∧
      allocation check_2c098f55f5e7_5 x = .yes ∧ x.performed check_2c098f55f5e7_5.office check_2c098f55f5e7_5.matter = .no :=
  missing_iff _ _
example : tests check_2c098f55f5e7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第五条（节选）　市人民政府各职能部门在各自职责范围内，对饶平县黄冈河流域水环境保护工作实施监督管理。
职责分工事项
-/
def check_e2c06bf84c40_5 : Rule := ⟨.allocated, "市人民政府各职能部门", "对饶平县黄冈河流域水环境保护工作实施监督管理"⟩
theorem rule_e2c06bf84c40_5 (x : Record) :
    assess check_e2c06bf84c40_5 x = .missing ↔
      x.inScope check_e2c06bf84c40_5.office check_e2c06bf84c40_5.matter = .yes ∧
      allocation check_e2c06bf84c40_5 x = .yes ∧ x.performed check_e2c06bf84c40_5.office check_e2c06bf84c40_5.matter = .no :=
  missing_iff _ _
example : tests check_e2c06bf84c40_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
