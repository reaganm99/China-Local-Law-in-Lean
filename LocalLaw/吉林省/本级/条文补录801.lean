import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第四条（节选）　县级以上人民政府专利行政主管部门负责本行政区域内的专利工作。
直接负责事项
-/
def check_8ba98cc32898_4 : Rule := ⟨.direct, "县级以上人民政府专利行政主管部门", "本行政区域内的专利工作"⟩
theorem rule_8ba98cc32898_4 (x : Record) :
    assess check_8ba98cc32898_4 x = .missing ↔
      x.inScope check_8ba98cc32898_4.office check_8ba98cc32898_4.matter = .yes ∧
      allocation check_8ba98cc32898_4 x = .yes ∧ x.performed check_8ba98cc32898_4.office check_8ba98cc32898_4.matter = .no :=
  missing_iff _ _
example : tests check_8ba98cc32898_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、宏观指导和监督检查。
直接负责事项
-/
def check_445e192f3103_6 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、宏观指导和监督检查"⟩
theorem rule_445e192f3103_6 (x : Record) :
    assess check_445e192f3103_6 x = .missing ↔
      x.inScope check_445e192f3103_6.office check_445e192f3103_6.matter = .yes ∧
      allocation check_445e192f3103_6 x = .yes ∧ x.performed check_445e192f3103_6.office check_445e192f3103_6.matter = .no :=
  missing_iff _ _
example : tests check_445e192f3103_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十六条（节选）　县级以上人民政府发展改革、财政、农业农村、审计等部门按照各自职责，对农业农村投入优先保障机制落实情况、乡村振兴资金的使用和绩效情况等进行监督检查。
职责分工事项
-/
def check_445e192f3103_86 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、农业农村、审计等部门", "对农业农村投入优先保障机制落实情况、乡村振兴资金的使用和绩效情况等进行监督检查"⟩
theorem rule_445e192f3103_86 (x : Record) :
    assess check_445e192f3103_86 x = .missing ↔
      x.inScope check_445e192f3103_86.office check_445e192f3103_86.matter = .yes ∧
      allocation check_445e192f3103_86 x = .yes ∧ x.performed check_445e192f3103_86.office check_445e192f3103_86.matter = .no :=
  missing_iff _ _
example : tests check_445e192f3103_86 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十一条（节选）　县级人民政府司法行政部门负责行政执法相关培训的考试、考核工作。
直接负责事项
-/
def check_d04c90d55be5_41 : Rule := ⟨.direct, "县级人民政府司法行政部门", "行政执法相关培训的考试、考核工作"⟩
theorem rule_d04c90d55be5_41 (x : Record) :
    assess check_d04c90d55be5_41 x = .missing ↔
      x.inScope check_d04c90d55be5_41.office check_d04c90d55be5_41.matter = .yes ∧
      allocation check_d04c90d55be5_41 x = .yes ∧ x.performed check_d04c90d55be5_41.office check_d04c90d55be5_41.matter = .no :=
  missing_iff _ _
example : tests check_d04c90d55be5_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十三条（节选）　县级人民政府司法行政部门负责乡镇和街道行政执法证件的审核发放和监督管理工作。
直接负责事项
-/
def check_d04c90d55be5_43 : Rule := ⟨.direct, "县级人民政府司法行政部门", "乡镇和街道行政执法证件的审核发放和监督管理工作"⟩
theorem rule_d04c90d55be5_43 (x : Record) :
    assess check_d04c90d55be5_43 x = .missing ↔
      x.inScope check_d04c90d55be5_43.office check_d04c90d55be5_43.matter = .yes ∧
      allocation check_d04c90d55be5_43 x = .yes ∧ x.performed check_d04c90d55be5_43.office check_d04c90d55be5_43.matter = .no :=
  missing_iff _ _
example : tests check_d04c90d55be5_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第五条（节选）　省人民政府人力资源社会保障部门负责全省人力资源市场的统筹规划和综合管理工作。
直接负责事项
-/
def check_e3d8dc5376ba_5 : Rule := ⟨.direct, "省人民政府人力资源社会保障部门", "全省人力资源市场的统筹规划和综合管理工作"⟩
theorem rule_e3d8dc5376ba_5 (x : Record) :
    assess check_e3d8dc5376ba_5 x = .missing ↔
      x.inScope check_e3d8dc5376ba_5.office check_e3d8dc5376ba_5.matter = .yes ∧
      allocation check_e3d8dc5376ba_5 x = .yes ∧ x.performed check_e3d8dc5376ba_5.office check_e3d8dc5376ba_5.matter = .no :=
  missing_iff _ _
example : tests check_e3d8dc5376ba_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第五条（节选）　省人民政府农业农村主管部门负责全省人参产业管理工作。
直接负责事项
-/
def check_2e4d9cf7473b_5 : Rule := ⟨.direct, "省人民政府农业农村主管部门", "全省人参产业管理工作"⟩
theorem rule_2e4d9cf7473b_5 (x : Record) :
    assess check_2e4d9cf7473b_5 x = .missing ↔
      x.inScope check_2e4d9cf7473b_5.office check_2e4d9cf7473b_5.matter = .yes ∧
      allocation check_2e4d9cf7473b_5 x = .yes ∧ x.performed check_2e4d9cf7473b_5.office check_2e4d9cf7473b_5.matter = .no :=
  missing_iff _ _
example : tests check_2e4d9cf7473b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第十四条（节选）　有关的县（市、区）人民政府农业农村、林业和草原主管部门负责组织人参种植者按照要求填报人参种植地块、面积、品种、参龄及预计作货时间、作货面积和产量等信息。
直接负责事项
-/
def check_2e4d9cf7473b_14 : Rule := ⟨.direct, "有关的县（市、区）人民政府农业农村、林业和草原主管部门", "组织人参种植者按照要求填报人参种植地块、面积、品种、参龄及预计作货时间、作货面积和产量等信息"⟩
theorem rule_2e4d9cf7473b_14 (x : Record) :
    assess check_2e4d9cf7473b_14 x = .missing ↔
      x.inScope check_2e4d9cf7473b_14.office check_2e4d9cf7473b_14.matter = .yes ∧
      allocation check_2e4d9cf7473b_14 x = .yes ∧ x.performed check_2e4d9cf7473b_14.office check_2e4d9cf7473b_14.matter = .no :=
  missing_iff _ _
example : tests check_2e4d9cf7473b_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十条（节选）　省人大专门委员会负责重点督办代表建议、批评和意见的督促办理。
直接负责事项
-/
def check_94d34cf9a1e6_30 : Rule := ⟨.direct, "省人大专门委员会", "重点督办代表建议、批评和意见的督促办理"⟩
theorem rule_94d34cf9a1e6_30 (x : Record) :
    assess check_94d34cf9a1e6_30 x = .missing ↔
      x.inScope check_94d34cf9a1e6_30.office check_94d34cf9a1e6_30.matter = .yes ∧
      allocation check_94d34cf9a1e6_30 x = .yes ∧ x.performed check_94d34cf9a1e6_30.office check_94d34cf9a1e6_30.matter = .no :=
  missing_iff _ _
example : tests check_94d34cf9a1e6_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第七条（节选）　县级以上人民政府人力资源和社会保障行政部门负责指导、协调和监督工资集体协商工作。
直接负责事项
-/
def check_044effc70ce4_7 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障行政部门", "指导、协调和监督工资集体协商工作"⟩
theorem rule_044effc70ce4_7 (x : Record) :
    assess check_044effc70ce4_7 x = .missing ↔
      x.inScope check_044effc70ce4_7.office check_044effc70ce4_7.matter = .yes ∧
      allocation check_044effc70ce4_7 x = .yes ∧ x.performed check_044effc70ce4_7.office check_044effc70ce4_7.matter = .no :=
  missing_iff _ _
example : tests check_044effc70ce4_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内的中小企业促进工作。
直接负责事项
-/
def check_29f2b5dcb97a_5 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域内的中小企业促进工作"⟩
theorem rule_29f2b5dcb97a_5 (x : Record) :
    assess check_29f2b5dcb97a_5 x = .missing ↔
      x.inScope check_29f2b5dcb97a_5.office check_29f2b5dcb97a_5.matter = .yes ∧
      allocation check_29f2b5dcb97a_5 x = .yes ∧ x.performed check_29f2b5dcb97a_5.office check_29f2b5dcb97a_5.matter = .no :=
  missing_iff _ _
example : tests check_29f2b5dcb97a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四条（节选）　县级以上人民政府科学技术主管部门负责科技成果转化的管理、指导、协调和服务等具体工作。
直接负责事项
-/
def check_4624ad00a18e_4 : Rule := ⟨.direct, "县级以上人民政府科学技术主管部门", "科技成果转化的管理、指导、协调和服务等具体工作"⟩
theorem rule_4624ad00a18e_4 (x : Record) :
    assess check_4624ad00a18e_4 x = .missing ↔
      x.inScope check_4624ad00a18e_4.office check_4624ad00a18e_4.matter = .yes ∧
      allocation check_4624ad00a18e_4 x = .yes ∧ x.performed check_4624ad00a18e_4.office check_4624ad00a18e_4.matter = .no :=
  missing_iff _ _
example : tests check_4624ad00a18e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第四条（节选）　县级以上人民政府卫生主管部门负责本行政区域内保健用品的监督管理工作。
直接负责事项
-/
def check_ab354f853351_4 : Rule := ⟨.direct, "县级以上人民政府卫生主管部门", "本行政区域内保健用品的监督管理工作"⟩
theorem rule_ab354f853351_4 (x : Record) :
    assess check_ab354f853351_4 x = .missing ↔
      x.inScope check_ab354f853351_4.office check_ab354f853351_4.matter = .yes ∧
      allocation check_ab354f853351_4 x = .yes ∧ x.performed check_ab354f853351_4.office check_ab354f853351_4.matter = .no :=
  missing_iff _ _
example : tests check_ab354f853351_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第七条（节选）　县级以上人民政府其他有关部门在各自职责范围内负责全民阅读促进相关工作。
职责分工事项
-/
def check_e2c4a707c4fe_7 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责全民阅读促进相关工作"⟩
theorem rule_e2c4a707c4fe_7 (x : Record) :
    assess check_e2c4a707c4fe_7 x = .missing ↔
      x.inScope check_e2c4a707c4fe_7.office check_e2c4a707c4fe_7.matter = .yes ∧
      allocation check_e2c4a707c4fe_7 x = .yes ∧ x.performed check_e2c4a707c4fe_7.office check_e2c4a707c4fe_7.matter = .no :=
  missing_iff _ _
example : tests check_e2c4a707c4fe_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第五条（节选）　县级以上人民政府发展改革、教育、科技、民政、财政、人力资源社会保障、交通运输等部门根据各自职责，协同做好公共文化服务工作。
职责分工事项
-/
def check_46c110c3a547_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、科技、民政、财政、人力资源社会保障、交通运输等部门", "协同做好公共文化服务工作"⟩
theorem rule_46c110c3a547_5 (x : Record) :
    assess check_46c110c3a547_5 x = .missing ↔
      x.inScope check_46c110c3a547_5.office check_46c110c3a547_5.matter = .yes ∧
      allocation check_46c110c3a547_5 x = .yes ∧ x.performed check_46c110c3a547_5.office check_46c110c3a547_5.matter = .no :=
  missing_iff _ _
example : tests check_46c110c3a547_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五条（节选）　市、县级人民政府交通运输主管部门负责普通国道、省道路政执法工作。
直接负责事项
-/
def check_7a7bb120f123_5 : Rule := ⟨.direct, "市、县级人民政府交通运输主管部门", "普通国道、省道路政执法工作"⟩
theorem rule_7a7bb120f123_5 (x : Record) :
    assess check_7a7bb120f123_5 x = .missing ↔
      x.inScope check_7a7bb120f123_5.office check_7a7bb120f123_5.matter = .yes ∧
      allocation check_7a7bb120f123_5 x = .yes ∧ x.performed check_7a7bb120f123_5.office check_7a7bb120f123_5.matter = .no :=
  missing_iff _ _
example : tests check_7a7bb120f123_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内，负责公路水运工程质量和安全生产的监督管理。
职责分工事项
-/
def check_67bb7440d11e_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责公路水运工程质量和安全生产的监督管理"⟩
theorem rule_67bb7440d11e_4 (x : Record) :
    assess check_67bb7440d11e_4 x = .missing ↔
      x.inScope check_67bb7440d11e_4.office check_67bb7440d11e_4.matter = .yes ∧
      allocation check_67bb7440d11e_4 x = .yes ∧ x.performed check_67bb7440d11e_4.office check_67bb7440d11e_4.matter = .no :=
  missing_iff _ _
example : tests check_67bb7440d11e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内养老服务的指导、管理和监督工作。
直接负责事项
-/
def check_7b8e5a0b6768_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内养老服务的指导、管理和监督工作"⟩
theorem rule_7b8e5a0b6768_5 (x : Record) :
    assess check_7b8e5a0b6768_5 x = .missing ↔
      x.inScope check_7b8e5a0b6768_5.office check_7b8e5a0b6768_5.matter = .yes ∧
      allocation check_7b8e5a0b6768_5 x = .yes ∧ x.performed check_7b8e5a0b6768_5.office check_7b8e5a0b6768_5.matter = .no :=
  missing_iff _ _
example : tests check_7b8e5a0b6768_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十八条（节选）　省农业机械试验鉴定机构负责对定型生产或者销售的农机产品的先进性、适用性、安全性、可靠性和农业机械维修质量、作业质量进行鉴定、检验。
直接负责事项
-/
def check_5659c0141131_18 : Rule := ⟨.direct, "省农业机械试验鉴定机构", "对定型生产或者销售的农机产品的先进性、适用性、安全性、可靠性和农业机械维修质量、作业质量进行鉴定、检验"⟩
theorem rule_5659c0141131_18 (x : Record) :
    assess check_5659c0141131_18 x = .missing ↔
      x.inScope check_5659c0141131_18.office check_5659c0141131_18.matter = .yes ∧
      allocation check_5659c0141131_18 x = .yes ∧ x.performed check_5659c0141131_18.office check_5659c0141131_18.matter = .no :=
  missing_iff _ _
example : tests check_5659c0141131_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十五条（节选）　县级以上人民政府农业机械行政主管部门负责农业机械从业人员的培训管理工作。
直接负责事项
-/
def check_5659c0141131_25 : Rule := ⟨.direct, "县级以上人民政府农业机械行政主管部门", "农业机械从业人员的培训管理工作"⟩
theorem rule_5659c0141131_25 (x : Record) :
    assess check_5659c0141131_25 x = .missing ↔
      x.inScope check_5659c0141131_25.office check_5659c0141131_25.matter = .yes ∧
      allocation check_5659c0141131_25 x = .yes ∧ x.performed check_5659c0141131_25.office check_5659c0141131_25.matter = .no :=
  missing_iff _ _
example : tests check_5659c0141131_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内农村供水工程建设以及运行管护的监督管理工作。
直接负责事项
-/
def check_14a4fb4679e8_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内农村供水工程建设以及运行管护的监督管理工作"⟩
theorem rule_14a4fb4679e8_5 (x : Record) :
    assess check_14a4fb4679e8_5 x = .missing ↔
      x.inScope check_14a4fb4679e8_5.office check_14a4fb4679e8_5.matter = .yes ∧
      allocation check_14a4fb4679e8_5 x = .yes ∧ x.performed check_14a4fb4679e8_5.office check_14a4fb4679e8_5.matter = .no :=
  missing_iff _ _
example : tests check_14a4fb4679e8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第八条（节选）　乡（镇）人民政府负责本行政区域内农村土地承包及承包合同管理。
直接负责事项
-/
def check_a225ee1f527c_8 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内农村土地承包及承包合同管理"⟩
theorem rule_a225ee1f527c_8 (x : Record) :
    assess check_a225ee1f527c_8 x = .missing ↔
      x.inScope check_a225ee1f527c_8.office check_a225ee1f527c_8.matter = .yes ∧
      allocation check_a225ee1f527c_8 x = .yes ∧ x.performed check_a225ee1f527c_8.office check_a225ee1f527c_8.matter = .no :=
  missing_iff _ _
example : tests check_a225ee1f527c_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十五条（节选）　县（市、区）农村土地承包纠纷仲裁委员会负责本辖区农村土地承包纠纷仲裁工作。
直接负责事项
-/
def check_a225ee1f527c_35 : Rule := ⟨.direct, "县（市、区）农村土地承包纠纷仲裁委员会", "本辖区农村土地承包纠纷仲裁工作"⟩
theorem rule_a225ee1f527c_35 (x : Record) :
    assess check_a225ee1f527c_35 x = .missing ↔
      x.inScope check_a225ee1f527c_35.office check_a225ee1f527c_35.matter = .yes ∧
      allocation check_a225ee1f527c_35 x = .yes ∧ x.performed check_a225ee1f527c_35.office check_a225ee1f527c_35.matter = .no :=
  missing_iff _ _
example : tests check_a225ee1f527c_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十七条（节选）　农村审计机构负责本行政区域内的审计事项。
直接负责事项
-/
def check_533c0384460f_17 : Rule := ⟨.direct, "农村审计机构", "本行政区域内的审计事项"⟩
theorem rule_533c0384460f_17 (x : Record) :
    assess check_533c0384460f_17 x = .missing ↔
      x.inScope check_533c0384460f_17.office check_533c0384460f_17.matter = .yes ∧
      allocation check_533c0384460f_17 x = .yes ∧ x.performed check_533c0384460f_17.office check_533c0384460f_17.matter = .no :=
  missing_iff _ _
example : tests check_533c0384460f_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十二条（节选）　财政部门负责建设资金及水质监测和检验资金；
直接负责事项
-/
def check_0499cfb75e65_22 : Rule := ⟨.direct, "财政部门", "建设资金及水质监测和检验资金"⟩
theorem rule_0499cfb75e65_22 (x : Record) :
    assess check_0499cfb75e65_22 x = .missing ↔
      x.inScope check_0499cfb75e65_22.office check_0499cfb75e65_22.matter = .yes ∧
      allocation check_0499cfb75e65_22 x = .yes ∧ x.performed check_0499cfb75e65_22.office check_0499cfb75e65_22.matter = .no :=
  missing_iff _ _
example : tests check_0499cfb75e65_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第六条（节选）　县级以上人民政府有关部门在各自职责范围内，对用人单位遵守劳动保障法律、法规的情况进行监督。
职责分工事项
-/
def check_83574a9fca6b_6 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "对用人单位遵守劳动保障法律、法规的情况进行监督"⟩
theorem rule_83574a9fca6b_6 (x : Record) :
    assess check_83574a9fca6b_6 x = .missing ↔
      x.inScope check_83574a9fca6b_6.office check_83574a9fca6b_6.matter = .yes ∧
      allocation check_83574a9fca6b_6 x = .yes ∧ x.performed check_83574a9fca6b_6.office check_83574a9fca6b_6.matter = .no :=
  missing_iff _ _
example : tests check_83574a9fca6b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第五条（节选）　县级以上人民政府文物主管部门负责本行政区域的博物馆监督管理工作。
直接负责事项
-/
def check_c585ace03d55_5 : Rule := ⟨.direct, "县级以上人民政府文物主管部门", "本行政区域的博物馆监督管理工作"⟩
theorem rule_c585ace03d55_5 (x : Record) :
    assess check_c585ace03d55_5 x = .missing ↔
      x.inScope check_c585ace03d55_5.office check_c585ace03d55_5.matter = .yes ∧
      allocation check_c585ace03d55_5 x = .yes ∧ x.performed check_c585ace03d55_5.office check_c585ace03d55_5.matter = .no :=
  missing_iff _ _
example : tests check_c585ace03d55_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第四条（节选）　发展改革、工业和信息化、应急管理、公安、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、海关等主管部门在各自职责范围内负责危险废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_d09ea93f6dae_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、应急管理、公安、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、海关等主管部门", "负责危险废物污染环境防治的监督管理工作"⟩
theorem rule_d09ea93f6dae_4 (x : Record) :
    assess check_d09ea93f6dae_4 x = .missing ↔
      x.inScope check_d09ea93f6dae_4.office check_d09ea93f6dae_4.matter = .yes ∧
      allocation check_d09ea93f6dae_4 x = .yes ∧ x.performed check_d09ea93f6dae_4.office check_d09ea93f6dae_4.matter = .no :=
  missing_iff _ _
example : tests check_d09ea93f6dae_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四条（节选）　各级人民政府负责本行政区域历史文化名城、名镇、名村的保护利用和监督管理工作。
直接负责事项
-/
def check_cb72b751a051_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域历史文化名城、名镇、名村的保护利用和监督管理工作"⟩
theorem rule_cb72b751a051_4 (x : Record) :
    assess check_cb72b751a051_4 x = .missing ↔
      x.inScope check_cb72b751a051_4.office check_cb72b751a051_4.matter = .yes ∧
      allocation check_cb72b751a051_4 x = .yes ∧ x.performed check_cb72b751a051_4.office check_cb72b751a051_4.matter = .no :=
  missing_iff _ _
example : tests check_cb72b751a051_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门负责不正当竞争行为的监督检查工作；
直接负责事项
-/
def check_308f8be9c30e_4 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "不正当竞争行为的监督检查工作"⟩
theorem rule_308f8be9c30e_4 (x : Record) :
    assess check_308f8be9c30e_4 x = .missing ↔
      x.inScope check_308f8be9c30e_4.office check_308f8be9c30e_4.matter = .yes ∧
      allocation check_308f8be9c30e_4 x = .yes ∧ x.performed check_308f8be9c30e_4.office check_308f8be9c30e_4.matter = .no :=
  missing_iff _ _
example : tests check_308f8be9c30e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十一条（节选）　县级以上教育、科学技术、民族事务、民政、司法行政、农业农村、文化旅游、卫生健康、应急管理、市场监督管理、广播电视、新闻出版等部门应当按照各自职责，做好哲学社会科学普及工作。
职责分工事项
-/
def check_1496b6826732_11 : Rule := ⟨.allocated, "县级以上教育、科学技术、民族事务、民政、司法行政、农业农村、文化旅游、卫生健康、应急管理、市场监督管理、广播电视、新闻出版等部门", "做好哲学社会科学普及工作"⟩
theorem rule_1496b6826732_11 (x : Record) :
    assess check_1496b6826732_11 x = .missing ↔
      x.inScope check_1496b6826732_11.office check_1496b6826732_11.matter = .yes ∧
      allocation check_1496b6826732_11 x = .yes ∧ x.performed check_1496b6826732_11.office check_1496b6826732_11.matter = .no :=
  missing_iff _ _
example : tests check_1496b6826732_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十九条（节选）　县级以上人民政府语言文字工作部门负责本行政区域内的国家通用语言文字工作。
直接负责事项
-/
def check_df63dd0f45c9_19 : Rule := ⟨.direct, "县级以上人民政府语言文字工作部门", "本行政区域内的国家通用语言文字工作"⟩
theorem rule_df63dd0f45c9_19 (x : Record) :
    assess check_df63dd0f45c9_19 x = .missing ↔
      x.inScope check_df63dd0f45c9_19.office check_df63dd0f45c9_19.matter = .yes ∧
      allocation check_df63dd0f45c9_19 x = .yes ∧ x.performed check_df63dd0f45c9_19.office check_df63dd0f45c9_19.matter = .no :=
  missing_iff _ _
example : tests check_df63dd0f45c9_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第二十五条（节选）　省语言文字工作部门负责颁发国家统一印制的普通话水平测试等级证书。
直接负责事项
-/
def check_df63dd0f45c9_25 : Rule := ⟨.direct, "省语言文字工作部门", "颁发国家统一印制的普通话水平测试等级证书"⟩
theorem rule_df63dd0f45c9_25 (x : Record) :
    assess check_df63dd0f45c9_25 x = .missing ↔
      x.inScope check_df63dd0f45c9_25.office check_df63dd0f45c9_25.matter = .yes ∧
      allocation check_df63dd0f45c9_25 x = .yes ∧ x.performed check_df63dd0f45c9_25.office check_df63dd0f45c9_25.matter = .no :=
  missing_iff _ _
example : tests check_df63dd0f45c9_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第五条（节选）　县级以上人民政府土地行政主管部门负责本行政区域内的土地监察工作。
直接负责事项
-/
def check_f912aa76fab2_5 : Rule := ⟨.direct, "县级以上人民政府土地行政主管部门", "本行政区域内的土地监察工作"⟩
theorem rule_f912aa76fab2_5 (x : Record) :
    assess check_f912aa76fab2_5 x = .missing ↔
      x.inScope check_f912aa76fab2_5.office check_f912aa76fab2_5.matter = .yes ∧
      allocation check_f912aa76fab2_5 x = .yes ∧ x.performed check_f912aa76fab2_5.office check_f912aa76fab2_5.matter = .no :=
  missing_iff _ _
example : tests check_f912aa76fab2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第六条（节选）　各级建设、公安、监察等部门应当按照各自职责，配合土地行政主管部门做好土地监察工作。
职责分工事项
-/
def check_f912aa76fab2_6 : Rule := ⟨.allocated, "各级建设、公安、监察等部门", "配合土地行政主管部门做好土地监察工作"⟩
theorem rule_f912aa76fab2_6 (x : Record) :
    assess check_f912aa76fab2_6 x = .missing ↔
      x.inScope check_f912aa76fab2_6.office check_f912aa76fab2_6.matter = .yes ∧
      allocation check_f912aa76fab2_6 x = .yes ∧ x.performed check_f912aa76fab2_6.office check_f912aa76fab2_6.matter = .no :=
  missing_iff _ _
example : tests check_f912aa76fab2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内土地管理和监督工作。
直接负责事项
-/
def check_818527fe48c0_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内土地管理和监督工作"⟩
theorem rule_818527fe48c0_4 (x : Record) :
    assess check_818527fe48c0_4 x = .missing ↔
      x.inScope check_818527fe48c0_4.office check_818527fe48c0_4.matter = .yes ∧
      allocation check_818527fe48c0_4 x = .yes ∧ x.performed check_818527fe48c0_4.office check_818527fe48c0_4.matter = .no :=
  missing_iff _ _
example : tests check_818527fe48c0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第八条（节选）　各级人民政府负责地方志工作的机构可聘请有关方面的专家、学者兼职从事地方志的编纂工作。
直接负责事项
-/
def check_c89f8631037f_8 : Rule := ⟨.direct, "各级人民政府", "地方志工作的机构可聘请有关方面的专家、学者兼职从事地方志的编纂工作"⟩
theorem rule_c89f8631037f_8 (x : Record) :
    assess check_c89f8631037f_8 x = .missing ↔
      x.inScope check_c89f8631037f_8.office check_c89f8631037f_8.matter = .yes ∧
      allocation check_c89f8631037f_8 x = .yes ∧ x.performed check_c89f8631037f_8.office check_c89f8631037f_8.matter = .no :=
  missing_iff _ _
example : tests check_c89f8631037f_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十四条（节选）　常务委员会法制工作机构负责编制立法规划和拟订立法计划。
直接负责事项
-/
def check_cd18224d19e5_64 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划和拟订立法计划"⟩
theorem rule_cd18224d19e5_64 (x : Record) :
    assess check_cd18224d19e5_64 x = .missing ↔
      x.inScope check_cd18224d19e5_64.office check_cd18224d19e5_64.matter = .yes ∧
      allocation check_cd18224d19e5_64 x = .yes ∧ x.performed check_cd18224d19e5_64.office check_cd18224d19e5_64.matter = .no :=
  missing_iff _ _
example : tests check_cd18224d19e5_64 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第四条（节选）　铁路沿线县级以上人民政府有关部门应当按照各自职责做好地方铁路的相关工作。
职责分工事项
-/
def check_3e23d8a78fae_4 : Rule := ⟨.allocated, "铁路沿线县级以上人民政府有关部门", "做好地方铁路的相关工作"⟩
theorem rule_3e23d8a78fae_4 (x : Record) :
    assess check_3e23d8a78fae_4 x = .missing ↔
      x.inScope check_3e23d8a78fae_4.office check_3e23d8a78fae_4.matter = .yes ∧
      allocation check_3e23d8a78fae_4 x = .yes ∧ x.performed check_3e23d8a78fae_4.office check_3e23d8a78fae_4.matter = .no :=
  missing_iff _ _
example : tests check_3e23d8a78fae_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三条（节选）　县级以上人民政府房产行政主管部门负责本行政区域内的城市房产管理工作。
直接负责事项
-/
def check_3c433f1e91c9_3 : Rule := ⟨.direct, "县级以上人民政府房产行政主管部门", "本行政区域内的城市房产管理工作"⟩
theorem rule_3c433f1e91c9_3 (x : Record) :
    assess check_3c433f1e91c9_3 x = .missing ↔
      x.inScope check_3c433f1e91c9_3.office check_3c433f1e91c9_3.matter = .yes ∧
      allocation check_3c433f1e91c9_3 x = .yes ∧ x.performed check_3c433f1e91c9_3.office check_3c433f1e91c9_3.matter = .no :=
  missing_iff _ _
example : tests check_3c433f1e91c9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第十三条（节选）　县级以上人民政府负责城镇饮用水水源保护区划定方案的制定工作。
直接负责事项
-/
def check_38d11e89674b_13 : Rule := ⟨.direct, "县级以上人民政府", "城镇饮用水水源保护区划定方案的制定工作"⟩
theorem rule_38d11e89674b_13 (x : Record) :
    assess check_38d11e89674b_13 x = .missing ↔
      x.inScope check_38d11e89674b_13.office check_38d11e89674b_13.matter = .yes ∧
      allocation check_38d11e89674b_13 x = .yes ∧ x.performed check_38d11e89674b_13.office check_38d11e89674b_13.matter = .no :=
  missing_iff _ _
example : tests check_38d11e89674b_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第九条（节选）　各级统筹协调社会治安综合治理的部门负责多元化解纠纷的组织协调、督导检查和考核评估等工作。
直接负责事项
-/
def check_7e9aa5386f95_9 : Rule := ⟨.direct, "各级统筹协调社会治安综合治理的部门", "多元化解纠纷的组织协调、督导检查和考核评估等工作"⟩
theorem rule_7e9aa5386f95_9 (x : Record) :
    assess check_7e9aa5386f95_9 x = .missing ↔
      x.inScope check_7e9aa5386f95_9.office check_7e9aa5386f95_9.matter = .yes ∧
      allocation check_7e9aa5386f95_9 x = .yes ∧ x.performed check_7e9aa5386f95_9.office check_7e9aa5386f95_9.matter = .no :=
  missing_iff _ _
example : tests check_7e9aa5386f95_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第六条（节选）　市级和县级大数据主管部门负责组织推进本行政区域内大数据的具体工作。
直接负责事项
-/
def check_d64efb7df639_6 : Rule := ⟨.direct, "市级和县级大数据主管部门", "组织推进本行政区域内大数据的具体工作"⟩
theorem rule_d64efb7df639_6 (x : Record) :
    assess check_d64efb7df639_6 x = .missing ↔
      x.inScope check_d64efb7df639_6.office check_d64efb7df639_6.matter = .yes ∧
      allocation check_d64efb7df639_6 x = .yes ∧ x.performed check_d64efb7df639_6.office check_d64efb7df639_6.matter = .no :=
  missing_iff _ _
example : tests check_d64efb7df639_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十四条（节选）　省大数据主管部门负责统筹协调、指导监督全省公共数据采集汇聚、共享开放、开发应用等工作。
直接负责事项
-/
def check_d64efb7df639_24 : Rule := ⟨.direct, "省大数据主管部门", "统筹协调、指导监督全省公共数据采集汇聚、共享开放、开发应用等工作"⟩
theorem rule_d64efb7df639_24 (x : Record) :
    assess check_d64efb7df639_24 x = .missing ↔
      x.inScope check_d64efb7df639_24.office check_d64efb7df639_24.matter = .yes ∧
      allocation check_d64efb7df639_24 x = .yes ∧ x.performed check_d64efb7df639_24.office check_d64efb7df639_24.matter = .no :=
  missing_iff _ _
example : tests check_d64efb7df639_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第四十条（节选）　省、市级大数据主管部门负责统筹管理本级行政机关、公共企事业单位对企业数据的采购工作。
直接负责事项
-/
def check_d64efb7df639_40 : Rule := ⟨.direct, "省、市级大数据主管部门", "统筹管理本级行政机关、公共企事业单位对企业数据的采购工作"⟩
theorem rule_d64efb7df639_40 (x : Record) :
    assess check_d64efb7df639_40 x = .missing ↔
      x.inScope check_d64efb7df639_40.office check_d64efb7df639_40.matter = .yes ∧
      allocation check_d64efb7df639_40 x = .yes ∧ x.performed check_d64efb7df639_40.office check_d64efb7df639_40.matter = .no :=
  missing_iff _ _
example : tests check_d64efb7df639_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十一条（节选）　活动举办地的乡（镇）人民政府、街道办事处和有关部门应当按照各自职责实施必要的管理和指导。
职责分工事项
-/
def check_60fdad97aa85_31 : Rule := ⟨.allocated, "活动举办地的乡（镇）人民政府、街道办事处和有关部门", "实施必要的管理和指导"⟩
theorem rule_60fdad97aa85_31 (x : Record) :
    assess check_60fdad97aa85_31 x = .missing ↔
      x.inScope check_60fdad97aa85_31.office check_60fdad97aa85_31.matter = .yes ∧
      allocation check_60fdad97aa85_31 x = .yes ∧ x.performed check_60fdad97aa85_31.office check_60fdad97aa85_31.matter = .no :=
  missing_iff _ _
example : tests check_60fdad97aa85_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第九条（节选）　乡（镇）人民政府负责综合、协调和监督工作。
直接负责事项
-/
def check_d713a09afa9a_9 : Rule := ⟨.direct, "乡（镇）人民政府", "综合、协调和监督工作"⟩
theorem rule_d713a09afa9a_9 (x : Record) :
    assess check_d713a09afa9a_9 x = .missing ↔
      x.inScope check_d713a09afa9a_9.office check_d713a09afa9a_9.matter = .yes ∧
      allocation check_d713a09afa9a_9 x = .yes ∧ x.performed check_d713a09afa9a_9.office check_d713a09afa9a_9.matter = .no :=
  missing_iff _ _
example : tests check_d713a09afa9a_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十九条（节选）　各级计划、财政等行政部门按照各自职责予以落实。
职责分工事项
-/
def check_d713a09afa9a_19 : Rule := ⟨.allocated, "各级计划、财政等行政部门", "予以落实"⟩
theorem rule_d713a09afa9a_19 (x : Record) :
    assess check_d713a09afa9a_19 x = .missing ↔
      x.inScope check_d713a09afa9a_19.office check_d713a09afa9a_19.matter = .yes ∧
      allocation check_d713a09afa9a_19 x = .yes ∧ x.performed check_d713a09afa9a_19.office check_d713a09afa9a_19.matter = .no :=
  missing_iff _ _
example : tests check_d713a09afa9a_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第三条（节选）　各级民政部门负责居民委员会建设的指导工作。
直接负责事项
-/
def check_7c539404dc9a_3 : Rule := ⟨.direct, "各级民政部门", "居民委员会建设的指导工作"⟩
theorem rule_7c539404dc9a_3 (x : Record) :
    assess check_7c539404dc9a_3 x = .missing ↔
      x.inScope check_7c539404dc9a_3.office check_7c539404dc9a_3.matter = .yes ∧
      allocation check_7c539404dc9a_3 x = .yes ∧ x.performed check_7c539404dc9a_3.office check_7c539404dc9a_3.matter = .no :=
  missing_iff _ _
example : tests check_7c539404dc9a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_cf489207f45e_6 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_cf489207f45e_6 (x : Record) :
    assess check_cf489207f45e_6 x = .missing ↔
      x.inScope check_cf489207f45e_6.office check_cf489207f45e_6.matter = .yes ∧
      allocation check_cf489207f45e_6 x = .yes ∧ x.performed check_cf489207f45e_6.office check_cf489207f45e_6.matter = .no :=
  missing_iff _ _
example : tests check_cf489207f45e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第六条（节选）　县级以上人民政府负责妇女儿童工作的机构组织、协调、指导、督促有关部门做好家庭教育工作。
直接负责事项
-/
def check_2c2c9f7ed72f_6 : Rule := ⟨.direct, "县级以上人民政府", "妇女儿童工作的机构组织、协调、指导、督促有关部门做好家庭教育工作"⟩
theorem rule_2c2c9f7ed72f_6 (x : Record) :
    assess check_2c2c9f7ed72f_6 x = .missing ↔
      x.inScope check_2c2c9f7ed72f_6.office check_2c2c9f7ed72f_6.matter = .yes ∧
      allocation check_2c2c9f7ed72f_6 x = .yes ∧ x.performed check_2c2c9f7ed72f_6.office check_2c2c9f7ed72f_6.matter = .no :=
  missing_iff _ _
example : tests check_2c2c9f7ed72f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第八条（节选）　省人民政府住房和城乡建设主管部门负责推动建设省建筑市场监管公共服务平台。
直接负责事项
-/
def check_251b2e9bf458_8 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "推动建设省建筑市场监管公共服务平台"⟩
theorem rule_251b2e9bf458_8 (x : Record) :
    assess check_251b2e9bf458_8 x = .missing ↔
      x.inScope check_251b2e9bf458_8.office check_251b2e9bf458_8.matter = .yes ∧
      allocation check_251b2e9bf458_8 x = .yes ∧ x.performed check_251b2e9bf458_8.office check_251b2e9bf458_8.matter = .no :=
  missing_iff _ _
example : tests check_251b2e9bf458_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内勘察设计活动的监督管理。
直接负责事项
-/
def check_35b941641280_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内勘察设计活动的监督管理"⟩
theorem rule_35b941641280_5 (x : Record) :
    assess check_35b941641280_5 x = .missing ↔
      x.inScope check_35b941641280_5.office check_35b941641280_5.matter = .yes ∧
      allocation check_35b941641280_5 x = .yes ∧ x.performed check_35b941641280_5.office check_35b941641280_5.matter = .no :=
  missing_iff _ _
example : tests check_35b941641280_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十条（节选）　县级以上人民政府住房和城乡建设主管部门和相关行业主管部门负责勘察设计活动中国家标准、行业标准、地方标准的监督实施。
直接负责事项
-/
def check_35b941641280_30 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门和相关行业主管部门", "勘察设计活动中国家标准、行业标准、地方标准的监督实施"⟩
theorem rule_35b941641280_30 (x : Record) :
    assess check_35b941641280_30 x = .missing ↔
      x.inScope check_35b941641280_30.office check_35b941641280_30.matter = .yes ∧
      allocation check_35b941641280_30 x = .yes ∧ x.performed check_35b941641280_30.office check_35b941641280_30.matter = .no :=
  missing_iff _ _
example : tests check_35b941641280_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十六条（节选）　省人民政府文物行政部门负责组织全省的文物考古调查、勘探、发掘工作。
直接负责事项
-/
def check_79b0a8d5c013_16 : Rule := ⟨.direct, "省人民政府文物行政部门", "组织全省的文物考古调查、勘探、发掘工作"⟩
theorem rule_79b0a8d5c013_16 (x : Record) :
    assess check_79b0a8d5c013_16 x = .missing ↔
      x.inScope check_79b0a8d5c013_16.office check_79b0a8d5c013_16.matter = .yes ∧
      allocation check_79b0a8d5c013_16 x = .yes ∧ x.performed check_79b0a8d5c013_16.office check_79b0a8d5c013_16.matter = .no :=
  missing_iff _ _
example : tests check_79b0a8d5c013_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四条（节选）　本级人民政府旅游主管部门负责旅游综合协调的日常事务。
直接负责事项
-/
def check_919056f00d1e_4 : Rule := ⟨.direct, "本级人民政府旅游主管部门", "旅游综合协调的日常事务"⟩
theorem rule_919056f00d1e_4 (x : Record) :
    assess check_919056f00d1e_4 x = .missing ↔
      x.inScope check_919056f00d1e_4.office check_919056f00d1e_4.matter = .yes ∧
      allocation check_919056f00d1e_4 x = .yes ∧ x.performed check_919056f00d1e_4.office check_919056f00d1e_4.matter = .no :=
  missing_iff _ _
example : tests check_919056f00d1e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五条（节选）　县级以上人民政府旅游主管部门负责本行政区域内旅游业的统筹协调、综合指导、公共服务和监督管理工作。
直接负责事项
-/
def check_919056f00d1e_5 : Rule := ⟨.direct, "县级以上人民政府旅游主管部门", "本行政区域内旅游业的统筹协调、综合指导、公共服务和监督管理工作"⟩
theorem rule_919056f00d1e_5 (x : Record) :
    assess check_919056f00d1e_5 x = .missing ↔
      x.inScope check_919056f00d1e_5.office check_919056f00d1e_5.matter = .yes ∧
      allocation check_919056f00d1e_5 x = .yes ∧ x.performed check_919056f00d1e_5.office check_919056f00d1e_5.matter = .no :=
  missing_iff _ _
example : tests check_919056f00d1e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第六条（节选）　省人民政府无线电主管部门负责全省无线电管理工作。
直接负责事项
-/
def check_f7d5f7ad694b_6 : Rule := ⟨.direct, "省人民政府无线电主管部门", "全省无线电管理工作"⟩
theorem rule_f7d5f7ad694b_6 (x : Record) :
    assess check_f7d5f7ad694b_6 x = .missing ↔
      x.inScope check_f7d5f7ad694b_6.office check_f7d5f7ad694b_6.matter = .yes ∧
      allocation check_f7d5f7ad694b_6 x = .yes ∧ x.performed check_f7d5f7ad694b_6.office check_f7d5f7ad694b_6.matter = .no :=
  missing_iff _ _
example : tests check_f7d5f7ad694b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十六条（节选）　县级以上人民政府畜牧兽医主管部门负责本行政区域内动物诊疗机构的管理和监督执法工作。
直接负责事项
-/
def check_788e56ce49a4_46 : Rule := ⟨.direct, "县级以上人民政府畜牧兽医主管部门", "本行政区域内动物诊疗机构的管理和监督执法工作"⟩
theorem rule_788e56ce49a4_46 (x : Record) :
    assess check_788e56ce49a4_46 x = .missing ↔
      x.inScope check_788e56ce49a4_46.office check_788e56ce49a4_46.matter = .yes ∧
      allocation check_788e56ce49a4_46 x = .yes ∧ x.performed check_788e56ce49a4_46.office check_788e56ce49a4_46.matter = .no :=
  missing_iff _ _
example : tests check_788e56ce49a4_46 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第四条（节选）　县级以上人民政府公安、交通运输、市场监督管理、商务、住房和城乡建设、农业农村等有关部门在各自职责范围内，对机动车和非道路移动机械排放污染防治实施监督管理。
职责分工事项
-/
def check_d42be48565b9_4 : Rule := ⟨.allocated, "县级以上人民政府公安、交通运输、市场监督管理、商务、住房和城乡建设、农业农村等有关部门", "对机动车和非道路移动机械排放污染防治实施监督管理"⟩
theorem rule_d42be48565b9_4 (x : Record) :
    assess check_d42be48565b9_4 x = .missing ↔
      x.inScope check_d42be48565b9_4.office check_d42be48565b9_4.matter = .yes ∧
      allocation check_d42be48565b9_4 x = .yes ∧ x.performed check_d42be48565b9_4.office check_d42be48565b9_4.matter = .no :=
  missing_iff _ _
example : tests check_d42be48565b9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第七条（节选）　县级以上人民政府民政部门负责指导本行政区域内村民委员会选举的日常工作。
直接负责事项
-/
def check_7844bf58a150_7 : Rule := ⟨.direct, "县级以上人民政府民政部门", "指导本行政区域内村民委员会选举的日常工作"⟩
theorem rule_7844bf58a150_7 (x : Record) :
    assess check_7844bf58a150_7 x = .missing ↔
      x.inScope check_7844bf58a150_7.office check_7844bf58a150_7.matter = .yes ∧
      allocation check_7844bf58a150_7 x = .yes ∧ x.performed check_7844bf58a150_7.office check_7844bf58a150_7.matter = .no :=
  missing_iff _ _
example : tests check_7844bf58a150_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第五条（节选）　县级以上人民政府建设行政主管部门负责本行政区域内的村镇规划建设管理工作。
直接负责事项
-/
def check_19385eb33238_5 : Rule := ⟨.direct, "县级以上人民政府建设行政主管部门", "本行政区域内的村镇规划建设管理工作"⟩
theorem rule_19385eb33238_5 (x : Record) :
    assess check_19385eb33238_5 x = .missing ↔
      x.inScope check_19385eb33238_5.office check_19385eb33238_5.matter = .yes ∧
      allocation check_19385eb33238_5 x = .yes ∧ x.performed check_19385eb33238_5.office check_19385eb33238_5.matter = .no :=
  missing_iff _ _
example : tests check_19385eb33238_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第六条（节选）　乡（镇）人民政府负责本行政区域内村镇规划建设管理工作。
直接负责事项
-/
def check_19385eb33238_6 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内村镇规划建设管理工作"⟩
theorem rule_19385eb33238_6 (x : Record) :
    assess check_19385eb33238_6 x = .missing ↔
      x.inScope check_19385eb33238_6.office check_19385eb33238_6.matter = .yes ∧
      allocation check_19385eb33238_6 x = .yes ∧ x.performed check_19385eb33238_6.office check_19385eb33238_6.matter = .no :=
  missing_iff _ _
example : tests check_19385eb33238_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第四十三条（节选）　松花江流域县（市、区）人民政府负责组织本行政区域河道管理范围内的水域漂浮物、垃圾等废弃物的清理处置。
直接负责事项
-/
def check_d30df981da4e_43 : Rule := ⟨.direct, "松花江流域县（市、区）人民政府", "组织本行政区域河道管理范围内的水域漂浮物、垃圾等废弃物的清理处置"⟩
theorem rule_d30df981da4e_43 (x : Record) :
    assess check_d30df981da4e_43 x = .missing ↔
      x.inScope check_d30df981da4e_43.office check_d30df981da4e_43.matter = .yes ∧
      allocation check_d30df981da4e_43 x = .yes ∧ x.performed check_d30df981da4e_43.office check_d30df981da4e_43.matter = .no :=
  missing_iff _ _
example : tests check_d30df981da4e_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第七条（节选）　县级以上人民政府林业和草原主管部门负责本行政区域内的林地保护管理工作。
直接负责事项
-/
def check_ab302f4a14e9_7 : Rule := ⟨.direct, "县级以上人民政府林业和草原主管部门", "本行政区域内的林地保护管理工作"⟩
theorem rule_ab302f4a14e9_7 (x : Record) :
    assess check_ab302f4a14e9_7 x = .missing ↔
      x.inScope check_ab302f4a14e9_7.office check_ab302f4a14e9_7.matter = .yes ∧
      allocation check_ab302f4a14e9_7 x = .yes ∧ x.performed check_ab302f4a14e9_7.office check_ab302f4a14e9_7.matter = .no :=
  missing_iff _ _
example : tests check_ab302f4a14e9_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十条（节选）　县级以上妇幼保健机构按照各自的职责，对托儿所和幼儿园的卫生保健工作进行监督和指导。
职责分工事项
-/
def check_ef929c25537b_20 : Rule := ⟨.allocated, "县级以上妇幼保健机构", "对托儿所和幼儿园的卫生保健工作进行监督和指导"⟩
theorem rule_ef929c25537b_20 (x : Record) :
    assess check_ef929c25537b_20 x = .missing ↔
      x.inScope check_ef929c25537b_20.office check_ef929c25537b_20.matter = .yes ∧
      allocation check_ef929c25537b_20 x = .yes ∧ x.performed check_ef929c25537b_20.office check_ef929c25537b_20.matter = .no :=
  missing_iff _ _
example : tests check_ef929c25537b_20 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第九条（节选）　各机关各部门在各自职责范围内开展铸牢中华民族共同体意识、促进民族团结进步工作。
职责分工事项
-/
def check_a981f432ac65_9 : Rule := ⟨.allocated, "各机关各部门", "开展铸牢中华民族共同体意识、促进民族团结进步工作"⟩
theorem rule_a981f432ac65_9 (x : Record) :
    assess check_a981f432ac65_9 x = .missing ↔
      x.inScope check_a981f432ac65_9.office check_a981f432ac65_9.matter = .yes ∧
      allocation check_a981f432ac65_9 x = .yes ∧ x.performed check_a981f432ac65_9.office check_a981f432ac65_9.matter = .no :=
  missing_iff _ _
example : tests check_a981f432ac65_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第六条（节选）　县级以上人民政府林业、农业、国土资源、环境保护、发展改革以及住房和城乡建设等有关部门按照各自职责，做好有关的水土流失预防和治理工作。
职责分工事项
-/
def check_090c60e210c8_6 : Rule := ⟨.allocated, "县级以上人民政府林业、农业、国土资源、环境保护、发展改革以及住房和城乡建设等有关部门", "做好有关的水土流失预防和治理工作"⟩
theorem rule_090c60e210c8_6 (x : Record) :
    assess check_090c60e210c8_6 x = .missing ↔
      x.inScope check_090c60e210c8_6.office check_090c60e210c8_6.matter = .yes ∧
      allocation check_090c60e210c8_6 x = .yes ∧ x.performed check_090c60e210c8_6.office check_090c60e210c8_6.matter = .no :=
  missing_iff _ _
example : tests check_090c60e210c8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十八条（节选）　县级以上人民政府水行政主管部门负责对生产建设项目水土保持方案实施情况进行监督检查；
直接负责事项
-/
def check_090c60e210c8_48 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "对生产建设项目水土保持方案实施情况进行监督检查"⟩
theorem rule_090c60e210c8_48 (x : Record) :
    assess check_090c60e210c8_48 x = .missing ↔
      x.inScope check_090c60e210c8_48.office check_090c60e210c8_48.matter = .yes ∧
      allocation check_090c60e210c8_48 x = .yes ∧ x.performed check_090c60e210c8_48.office check_090c60e210c8_48.matter = .no :=
  missing_iff _ _
example : tests check_090c60e210c8_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十九条（节选）　省水文机构负责全省水文监测资料的收集、整理、汇总和审定工作。
直接负责事项
-/
def check_fdf66984b7a3_19 : Rule := ⟨.direct, "省水文机构", "全省水文监测资料的收集、整理、汇总和审定工作"⟩
theorem rule_fdf66984b7a3_19 (x : Record) :
    assess check_fdf66984b7a3_19 x = .missing ↔
      x.inScope check_fdf66984b7a3_19.office check_fdf66984b7a3_19.matter = .yes ∧
      allocation check_fdf66984b7a3_19 x = .yes ∧ x.performed check_fdf66984b7a3_19.office check_fdf66984b7a3_19.matter = .no :=
  missing_iff _ _
example : tests check_fdf66984b7a3_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水能资源开发、利用、监督、管理工作；
直接负责事项
-/
def check_a85a2dc4d327_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内水能资源开发、利用、监督、管理工作"⟩
theorem rule_a85a2dc4d327_5 (x : Record) :
    assess check_a85a2dc4d327_5 x = .missing ↔
      x.inScope check_a85a2dc4d327_5.office check_a85a2dc4d327_5.matter = .yes ∧
      allocation check_a85a2dc4d327_5 x = .yes ∧ x.performed check_a85a2dc4d327_5.office check_a85a2dc4d327_5.matter = .no :=
  missing_iff _ _
example : tests check_a85a2dc4d327_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第四条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内水路交通工作。
直接负责事项
-/
def check_b768892dad70_4 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内水路交通工作"⟩
theorem rule_b768892dad70_4 (x : Record) :
    assess check_b768892dad70_4 x = .missing ↔
      x.inScope check_b768892dad70_4.office check_b768892dad70_4.matter = .yes ∧
      allocation check_b768892dad70_4 x = .yes ∧ x.performed check_b768892dad70_4.office check_b768892dad70_4.matter = .no :=
  missing_iff _ _
example : tests check_b768892dad70_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四条（节选）　县级以上人民政府公安、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、应急管理、林业和草原等有关部门按照各自职责，做好河道管理的有关工作。
职责分工事项
-/
def check_01dab53e3469_4 : Rule := ⟨.allocated, "县级以上人民政府公安、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、应急管理、林业和草原等有关部门", "做好河道管理的有关工作"⟩
theorem rule_01dab53e3469_4 (x : Record) :
    assess check_01dab53e3469_4 x = .missing ↔
      x.inScope check_01dab53e3469_4.office check_01dab53e3469_4.matter = .yes ∧
      allocation check_01dab53e3469_4 x = .yes ∧ x.performed check_01dab53e3469_4.office check_01dab53e3469_4.matter = .no :=
  missing_iff _ _
example : tests check_01dab53e3469_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第六条（节选）　县级以上人民政府司法行政部门负责监督管理本行政区域的法律援助工作。
直接负责事项
-/
def check_b04da6b8ebff_6 : Rule := ⟨.direct, "县级以上人民政府司法行政部门", "监督管理本行政区域的法律援助工作"⟩
theorem rule_b04da6b8ebff_6 (x : Record) :
    assess check_b04da6b8ebff_6 x = .missing ↔
      x.inScope check_b04da6b8ebff_6.office check_b04da6b8ebff_6.matter = .yes ∧
      allocation check_b04da6b8ebff_6 x = .yes ∧ x.performed check_b04da6b8ebff_6.office check_b04da6b8ebff_6.matter = .no :=
  missing_iff _ _
example : tests check_b04da6b8ebff_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第三条（节选）　各级人民政府计划生育行政管理部门负责本行政区域内流动人口的计划生育管理工作。
直接负责事项
-/
def check_8531d98ee642_3 : Rule := ⟨.direct, "各级人民政府计划生育行政管理部门", "本行政区域内流动人口的计划生育管理工作"⟩
theorem rule_8531d98ee642_3 (x : Record) :
    assess check_8531d98ee642_3 x = .missing ↔
      x.inScope check_8531d98ee642_3.office check_8531d98ee642_3.matter = .yes ∧
      allocation check_8531d98ee642_3 x = .yes ∧ x.performed check_8531d98ee642_3.office check_8531d98ee642_3.matter = .no :=
  missing_iff _ _
example : tests check_8531d98ee642_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第三条（节选）　省人民政府测绘地理信息主管部门负责全省测绘地理信息工作的统一监督管理。
直接负责事项
-/
def check_6d08c8f9923f_3 : Rule := ⟨.direct, "省人民政府测绘地理信息主管部门", "全省测绘地理信息工作的统一监督管理"⟩
theorem rule_6d08c8f9923f_3 (x : Record) :
    assess check_6d08c8f9923f_3 x = .missing ↔
      x.inScope check_6d08c8f9923f_3.office check_6d08c8f9923f_3.matter = .yes ∧
      allocation check_6d08c8f9923f_3 x = .yes ∧ x.performed check_6d08c8f9923f_3.office check_6d08c8f9923f_3.matter = .no :=
  missing_iff _ _
example : tests check_6d08c8f9923f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五条（节选）　发展和改革、财政、国土资源、住房和城乡建设、工商行政管理、质量技术监督、安全生产监督管理等部门应当在各自的职责范围内做好消防工作。
职责分工事项
-/
def check_25a3e998ed82_5 : Rule := ⟨.allocated, "发展和改革、财政、国土资源、住房和城乡建设、工商行政管理、质量技术监督、安全生产监督管理等部门", "做好消防工作"⟩
theorem rule_25a3e998ed82_5 (x : Record) :
    assess check_25a3e998ed82_5 x = .missing ↔
      x.inScope check_25a3e998ed82_5.office check_25a3e998ed82_5.matter = .yes ∧
      allocation check_25a3e998ed82_5 x = .yes ∧ x.performed check_25a3e998ed82_5.office check_25a3e998ed82_5.matter = .no :=
  missing_iff _ _
example : tests check_25a3e998ed82_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第四条（节选）　县级以上人民政府有关部门按照各自职责，负责相关的渔业监督管理工作。
职责分工事项
-/
def check_cd30c5ab4628_4 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责相关的渔业监督管理工作"⟩
theorem rule_cd30c5ab4628_4 (x : Record) :
    assess check_cd30c5ab4628_4 x = .missing ↔
      x.inScope check_cd30c5ab4628_4.office check_cd30c5ab4628_4.matter = .yes ∧
      allocation check_cd30c5ab4628_4 x = .yes ∧ x.performed check_cd30c5ab4628_4.office check_cd30c5ab4628_4.matter = .no :=
  missing_iff _ _
example : tests check_cd30c5ab4628_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内湿地资源的监督管理。
直接负责事项
-/
def check_09d8848d4898_5 : Rule := ⟨.direct, "县级以上人民政府林业草原主管部门", "本行政区域内湿地资源的监督管理"⟩
theorem rule_09d8848d4898_5 (x : Record) :
    assess check_09d8848d4898_5 x = .missing ↔
      x.inScope check_09d8848d4898_5.office check_09d8848d4898_5.matter = .yes ∧
      allocation check_09d8848d4898_5 x = .yes ∧ x.performed check_09d8848d4898_5.office check_09d8848d4898_5.matter = .no :=
  missing_iff _ _
example : tests check_09d8848d4898_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设、水利、环境保护等部门在各自职责范围内负责饮用水的管理工作。
职责分工事项
-/
def check_b95ea75c776f_5 : Rule := ⟨.allocated, "县级以上人民政府住房和城乡建设、水利、环境保护等部门", "负责饮用水的管理工作"⟩
theorem rule_b95ea75c776f_5 (x : Record) :
    assess check_b95ea75c776f_5 x = .missing ↔
      x.inScope check_b95ea75c776f_5.office check_b95ea75c776f_5.matter = .yes ∧
      allocation check_b95ea75c776f_5 x = .yes ∧ x.performed check_b95ea75c776f_5.office check_b95ea75c776f_5.matter = .no :=
  missing_iff _ _
example : tests check_b95ea75c776f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十五条（节选）　农村饮用水安全工程设施管理机构负责农村饮用水安全工程设施日常管理及维护。
直接负责事项
-/
def check_b95ea75c776f_25 : Rule := ⟨.direct, "农村饮用水安全工程设施管理机构", "农村饮用水安全工程设施日常管理及维护"⟩
theorem rule_b95ea75c776f_25 (x : Record) :
    assess check_b95ea75c776f_25 x = .missing ↔
      x.inScope check_b95ea75c776f_25.office check_b95ea75c776f_25.matter = .yes ∧
      allocation check_b95ea75c776f_25 x = .yes ∧ x.performed check_b95ea75c776f_25.office check_b95ea75c776f_25.matter = .no :=
  missing_iff _ _
example : tests check_b95ea75c776f_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第五条（节选）　县级以上人民政府电力管理部门负责本行政区域内电力设施保护的监督管理工作。
直接负责事项
-/
def check_d70b7ebaa6e2_5 : Rule := ⟨.direct, "县级以上人民政府电力管理部门", "本行政区域内电力设施保护的监督管理工作"⟩
theorem rule_d70b7ebaa6e2_5 (x : Record) :
    assess check_d70b7ebaa6e2_5 x = .missing ↔
      x.inScope check_d70b7ebaa6e2_5.office check_d70b7ebaa6e2_5.matter = .yes ∧
      allocation check_d70b7ebaa6e2_5 x = .yes ∧ x.performed check_d70b7ebaa6e2_5.office check_d70b7ebaa6e2_5.matter = .no :=
  missing_iff _ _
example : tests check_d70b7ebaa6e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第五条（节选）　县级以上人民政府畜禽屠宰主管部门负责本行政区域内畜禽屠宰监督管理工作。
直接负责事项
-/
def check_4345d502c9a6_5 : Rule := ⟨.direct, "县级以上人民政府畜禽屠宰主管部门", "本行政区域内畜禽屠宰监督管理工作"⟩
theorem rule_4345d502c9a6_5 (x : Record) :
    assess check_4345d502c9a6_5 x = .missing ↔
      x.inScope check_4345d502c9a6_5.office check_4345d502c9a6_5.matter = .yes ∧
      allocation check_4345d502c9a6_5 x = .yes ∧ x.performed check_4345d502c9a6_5.office check_4345d502c9a6_5.matter = .no :=
  missing_iff _ _
example : tests check_4345d502c9a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第五条（节选）　县级以上人民政府农业农村、林业和草原部门按照各自职责依法承担植物新品种保护和促进的具体工作。
职责分工事项
-/
def check_ac3a896e93af_5 : Rule := ⟨.allocated, "县级以上人民政府农业农村、林业和草原部门", "依法承担植物新品种保护和促进的具体工作"⟩
theorem rule_ac3a896e93af_5 (x : Record) :
    assess check_ac3a896e93af_5 x = .missing ↔
      x.inScope check_ac3a896e93af_5.office check_ac3a896e93af_5.matter = .yes ∧
      allocation check_ac3a896e93af_5 x = .yes ∧ x.performed check_ac3a896e93af_5.office check_ac3a896e93af_5.matter = .no :=
  missing_iff _ _
example : tests check_ac3a896e93af_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第六条（节选）　县级以上人民政府地质矿产主管部门负责本行政区域内矿产资源开发利用与保护的监督管理工作。
直接负责事项
-/
def check_60f8bc77ca1d_6 : Rule := ⟨.direct, "县级以上人民政府地质矿产主管部门", "本行政区域内矿产资源开发利用与保护的监督管理工作"⟩
theorem rule_60f8bc77ca1d_6 (x : Record) :
    assess check_60f8bc77ca1d_6 x = .missing ↔
      x.inScope check_60f8bc77ca1d_6.office check_60f8bc77ca1d_6.matter = .yes ∧
      allocation check_60f8bc77ca1d_6 x = .yes ∧ x.performed check_60f8bc77ca1d_6.office check_60f8bc77ca1d_6.matter = .no :=
  missing_iff _ _
example : tests check_60f8bc77ca1d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六条（节选）　省人民政府科学技术主管部门负责全省科学技术进步工作的宏观管理、统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_513a1b55672b_6 : Rule := ⟨.direct, "省人民政府科学技术主管部门", "全省科学技术进步工作的宏观管理、统筹协调、服务保障和监督实施"⟩
theorem rule_513a1b55672b_6 (x : Record) :
    assess check_513a1b55672b_6 x = .missing ↔
      x.inScope check_513a1b55672b_6.office check_513a1b55672b_6.matter = .yes ∧
      allocation check_513a1b55672b_6 x = .yes ∧ x.performed check_513a1b55672b_6.office check_513a1b55672b_6.matter = .no :=
  missing_iff _ _
example : tests check_513a1b55672b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第五条（节选）　县级以上人民政府粮食和储备主管部门负责本行政区域粮食流通的行政管理、行业指导。
直接负责事项
-/
def check_48e77c1b2f4f_5 : Rule := ⟨.direct, "县级以上人民政府粮食和储备主管部门", "本行政区域粮食流通的行政管理、行业指导"⟩
theorem rule_48e77c1b2f4f_5 (x : Record) :
    assess check_48e77c1b2f4f_5 x = .missing ↔
      x.inScope check_48e77c1b2f4f_5.office check_48e77c1b2f4f_5.matter = .yes ∧
      allocation check_48e77c1b2f4f_5 x = .yes ∧ x.performed check_48e77c1b2f4f_5.office check_48e77c1b2f4f_5.matter = .no :=
  missing_iff _ _
example : tests check_48e77c1b2f4f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第八条（节选）　县级以上文化和旅游、退役军人事务、工信、文物及档案等红色资源管理部门按照各自职责，负责红色资源保护传承具体工作。
职责分工事项
-/
def check_72d025b3457e_8 : Rule := ⟨.allocated, "县级以上文化和旅游、退役军人事务、工信、文物及档案等红色资源管理部门", "负责红色资源保护传承具体工作"⟩
theorem rule_72d025b3457e_8 (x : Record) :
    assess check_72d025b3457e_8 x = .missing ↔
      x.inScope check_72d025b3457e_8.office check_72d025b3457e_8.matter = .yes ∧
      allocation check_72d025b3457e_8 x = .yes ∧ x.performed check_72d025b3457e_8.office check_72d025b3457e_8.matter = .no :=
  missing_iff _ _
example : tests check_72d025b3457e_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三条（节选）　省人民政府统计机构负责组织领导全省统计工作。
直接负责事项
-/
def check_b0296096f321_3 : Rule := ⟨.direct, "省人民政府统计机构", "组织领导全省统计工作"⟩
theorem rule_b0296096f321_3 (x : Record) :
    assess check_b0296096f321_3 x = .missing ↔
      x.inScope check_b0296096f321_3.office check_b0296096f321_3.matter = .yes ∧
      allocation check_b0296096f321_3 x = .yes ∧ x.performed check_b0296096f321_3.office check_b0296096f321_3.matter = .no :=
  missing_iff _ _
example : tests check_b0296096f321_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第五条（节选）　各级绿化委员会办公室负责本级绿化委员会的日常工作。
直接负责事项
-/
def check_7d0bac280339_5 : Rule := ⟨.direct, "各级绿化委员会办公室", "本级绿化委员会的日常工作"⟩
theorem rule_7d0bac280339_5 (x : Record) :
    assess check_7d0bac280339_5 x = .missing ↔
      x.inScope check_7d0bac280339_5.office check_7d0bac280339_5.matter = .yes ∧
      allocation check_7d0bac280339_5 x = .yes ∧ x.performed check_7d0bac280339_5.office check_7d0bac280339_5.matter = .no :=
  missing_iff _ _
example : tests check_7d0bac280339_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内绿色建筑发展的指导和监督管理工作。
直接负责事项
-/
def check_f4c0d6af6ef0_4 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内绿色建筑发展的指导和监督管理工作"⟩
theorem rule_f4c0d6af6ef0_4 (x : Record) :
    assess check_f4c0d6af6ef0_4 x = .missing ↔
      x.inScope check_f4c0d6af6ef0_4.office check_f4c0d6af6ef0_4.matter = .yes ∧
      allocation check_f4c0d6af6ef0_4 x = .yes ∧ x.performed check_f4c0d6af6ef0_4.office check_f4c0d6af6ef0_4.matter = .no :=
  missing_iff _ _
example : tests check_f4c0d6af6ef0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责耕地质量保护和监督管理工作。
直接负责事项
-/
def check_aed8d7f8c4bc_6 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "耕地质量保护和监督管理工作"⟩
theorem rule_aed8d7f8c4bc_6 (x : Record) :
    assess check_aed8d7f8c4bc_6 x = .missing ↔
      x.inScope check_aed8d7f8c4bc_6.office check_aed8d7f8c4bc_6.matter = .yes ∧
      allocation check_aed8d7f8c4bc_6 x = .yes ∧ x.performed check_aed8d7f8c4bc_6.office check_aed8d7f8c4bc_6.matter = .no :=
  missing_iff _ _
example : tests check_aed8d7f8c4bc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第五条（节选）　省人民政府教育行政部门负责职业教育工作的统筹规划、综合协调和宏观管理。
直接负责事项
-/
def check_828c7e744b38_5 : Rule := ⟨.direct, "省人民政府教育行政部门", "职业教育工作的统筹规划、综合协调和宏观管理"⟩
theorem rule_828c7e744b38_5 (x : Record) :
    assess check_828c7e744b38_5 x = .missing ↔
      x.inScope check_828c7e744b38_5.office check_828c7e744b38_5.matter = .yes ∧
      allocation check_828c7e744b38_5 x = .yes ∧ x.performed check_828c7e744b38_5.office check_828c7e744b38_5.matter = .no :=
  missing_iff _ _
example : tests check_828c7e744b38_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第七条（节选）　县级以上人民政府负责举办具有示范作用的职业学校和职业培训机构。
直接负责事项
-/
def check_828c7e744b38_7 : Rule := ⟨.direct, "县级以上人民政府", "举办具有示范作用的职业学校和职业培训机构"⟩
theorem rule_828c7e744b38_7 (x : Record) :
    assess check_828c7e744b38_7 x = .missing ↔
      x.inScope check_828c7e744b38_7.office check_828c7e744b38_7.matter = .yes ∧
      allocation check_828c7e744b38_7 x = .yes ∧ x.performed check_828c7e744b38_7.office check_828c7e744b38_7.matter = .no :=
  missing_iff _ _
example : tests check_828c7e744b38_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第三条（节选）　省人民政府畜牧兽医主管部门负责全省肉牛种业的监督管理工作。
直接负责事项
-/
def check_e6a6128832ef_3 : Rule := ⟨.direct, "省人民政府畜牧兽医主管部门", "全省肉牛种业的监督管理工作"⟩
theorem rule_e6a6128832ef_3 (x : Record) :
    assess check_e6a6128832ef_3 x = .missing ↔
      x.inScope check_e6a6128832ef_3.office check_e6a6128832ef_3.matter = .yes ∧
      allocation check_e6a6128832ef_3 x = .yes ∧ x.performed check_e6a6128832ef_3.office check_e6a6128832ef_3.matter = .no :=
  missing_iff _ _
example : tests check_e6a6128832ef_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自的职责负责相关艾滋病防治及其监督管理工作。
职责分工事项
-/
def check_5bf8b144e547_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责相关艾滋病防治及其监督管理工作"⟩
theorem rule_5bf8b144e547_5 (x : Record) :
    assess check_5bf8b144e547_5 x = .missing ↔
      x.inScope check_5bf8b144e547_5.office check_5bf8b144e547_5.matter = .yes ∧
      allocation check_5bf8b144e547_5 x = .yes ∧ x.performed check_5bf8b144e547_5.office check_5bf8b144e547_5.matter = .no :=
  missing_iff _ _
example : tests check_5bf8b144e547_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第六条（节选）　省人民政府水主管部门负责全省节约用水、计划用水工作；
直接负责事项
-/
def check_79cf5b887d7a_6 : Rule := ⟨.direct, "省人民政府水主管部门", "全省节约用水、计划用水工作"⟩
theorem rule_79cf5b887d7a_6 (x : Record) :
    assess check_79cf5b887d7a_6 x = .missing ↔
      x.inScope check_79cf5b887d7a_6.office check_79cf5b887d7a_6.matter = .yes ∧
      allocation check_79cf5b887d7a_6 x = .yes ∧ x.performed check_79cf5b887d7a_6.office check_79cf5b887d7a_6.matter = .no :=
  missing_iff _ _
example : tests check_79cf5b887d7a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第九条（节选）　各级节能监察机构负责具体实施节能监督检查工作。
直接负责事项
-/
def check_208942c30fe6_9 : Rule := ⟨.direct, "各级节能监察机构", "具体实施节能监督检查工作"⟩
theorem rule_208942c30fe6_9 (x : Record) :
    assess check_208942c30fe6_9 x = .missing ↔
      x.inScope check_208942c30fe6_9.office check_208942c30fe6_9.matter = .yes ∧
      allocation check_208942c30fe6_9 x = .yes ∧ x.performed check_208942c30fe6_9.office check_208942c30fe6_9.matter = .no :=
  missing_iff _ _
example : tests check_208942c30fe6_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第十七条（节选）　县级以上人民政府工业和信息化主管部门负责本行政区域内工业节能的监督管理工作。
直接负责事项
-/
def check_208942c30fe6_17 : Rule := ⟨.direct, "县级以上人民政府工业和信息化主管部门", "本行政区域内工业节能的监督管理工作"⟩
theorem rule_208942c30fe6_17 (x : Record) :
    assess check_208942c30fe6_17 x = .missing ↔
      x.inScope check_208942c30fe6_17.office check_208942c30fe6_17.matter = .yes ∧
      allocation check_208942c30fe6_17 x = .yes ∧ x.performed check_208942c30fe6_17.office check_208942c30fe6_17.matter = .no :=
  missing_iff _ _
example : tests check_208942c30fe6_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第二十二条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内建筑节能的监督管理工作。
直接负责事项
-/
def check_208942c30fe6_22 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内建筑节能的监督管理工作"⟩
theorem rule_208942c30fe6_22 (x : Record) :
    assess check_208942c30fe6_22 x = .missing ↔
      x.inScope check_208942c30fe6_22.office check_208942c30fe6_22.matter = .yes ∧
      allocation check_208942c30fe6_22 x = .yes ∧ x.performed check_208942c30fe6_22.office check_208942c30fe6_22.matter = .no :=
  missing_iff _ _
example : tests check_208942c30fe6_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第三十一条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内交通运输节能监督管理工作。
直接负责事项
-/
def check_208942c30fe6_31 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内交通运输节能监督管理工作"⟩
theorem rule_208942c30fe6_31 (x : Record) :
    assess check_208942c30fe6_31 x = .missing ↔
      x.inScope check_208942c30fe6_31.office check_208942c30fe6_31.matter = .yes ∧
      allocation check_208942c30fe6_31 x = .yes ∧ x.performed check_208942c30fe6_31.office check_208942c30fe6_31.matter = .no :=
  missing_iff _ _
example : tests check_208942c30fe6_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第三十五条（节选）　县级以上人民政府农业主管部门负责本行政区域内农业节能的监督管理工作。
直接负责事项
-/
def check_208942c30fe6_35 : Rule := ⟨.direct, "县级以上人民政府农业主管部门", "本行政区域内农业节能的监督管理工作"⟩
theorem rule_208942c30fe6_35 (x : Record) :
    assess check_208942c30fe6_35 x = .missing ↔
      x.inScope check_208942c30fe6_35.office check_208942c30fe6_35.matter = .yes ∧
      allocation check_208942c30fe6_35 x = .yes ∧ x.performed check_208942c30fe6_35.office check_208942c30fe6_35.matter = .no :=
  missing_iff _ _
example : tests check_208942c30fe6_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第五条（节选）　省人民政府草原主管部门负责全省草原监督管理工作。
直接负责事项
-/
def check_85509be71e2d_5 : Rule := ⟨.direct, "省人民政府草原主管部门", "全省草原监督管理工作"⟩
theorem rule_85509be71e2d_5 (x : Record) :
    assess check_85509be71e2d_5 x = .missing ↔
      x.inScope check_85509be71e2d_5.office check_85509be71e2d_5.matter = .yes ∧
      allocation check_85509be71e2d_5 x = .yes ∧ x.performed check_85509be71e2d_5.office check_85509be71e2d_5.matter = .no :=
  missing_iff _ _
example : tests check_85509be71e2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第五条（节选）　县级以上人民政府有关部门在各自职责范围内负责与药品有关的监督管理工作。
职责分工事项
-/
def check_2ec210b2fe84_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责与药品有关的监督管理工作"⟩
theorem rule_2ec210b2fe84_5 (x : Record) :
    assess check_2ec210b2fe84_5 x = .missing ↔
      x.inScope check_2ec210b2fe84_5.office check_2ec210b2fe84_5.matter = .yes ∧
      allocation check_2ec210b2fe84_5 x = .yes ∧ x.performed check_2ec210b2fe84_5.office check_2ec210b2fe84_5.matter = .no :=
  missing_iff _ _
example : tests check_2ec210b2fe84_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第四条（节选）　县级以上人民政府计量行政部门负责本行政区域内贸易计量监督工作。
直接负责事项
-/
def check_b7724ec948d2_4 : Rule := ⟨.direct, "县级以上人民政府计量行政部门", "本行政区域内贸易计量监督工作"⟩
theorem rule_b7724ec948d2_4 (x : Record) :
    assess check_b7724ec948d2_4 x = .missing ↔
      x.inScope check_b7724ec948d2_4.office check_b7724ec948d2_4.matter = .yes ∧
      allocation check_b7724ec948d2_4 x = .yes ∧ x.performed check_b7724ec948d2_4.office check_b7724ec948d2_4.matter = .no :=
  missing_iff _ _
example : tests check_b7724ec948d2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五十五条（节选）　县级人民政府负责组织本行政区域河道管理范围内的水域漂浮物、垃圾等废弃物的清理处置。
直接负责事项
-/
def check_219ff7648ca9_55 : Rule := ⟨.direct, "县级人民政府", "组织本行政区域河道管理范围内的水域漂浮物、垃圾等废弃物的清理处置"⟩
theorem rule_219ff7648ca9_55 (x : Record) :
    assess check_219ff7648ca9_55 x = .missing ↔
      x.inScope check_219ff7648ca9_55.office check_219ff7648ca9_55.matter = .yes ∧
      allocation check_219ff7648ca9_55 x = .yes ∧ x.performed check_219ff7648ca9_55.office check_219ff7648ca9_55.matter = .no :=
  missing_iff _ _
example : tests check_219ff7648ca9_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第三条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内的道路运输管理工作。
直接负责事项
-/
def check_116a26f32e0c_3 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内的道路运输管理工作"⟩
theorem rule_116a26f32e0c_3 (x : Record) :
    assess check_116a26f32e0c_3 x = .missing ↔
      x.inScope check_116a26f32e0c_3.office check_116a26f32e0c_3.matter = .yes ∧
      allocation check_116a26f32e0c_3 x = .yes ∧ x.performed check_116a26f32e0c_3.office check_116a26f32e0c_3.matter = .no :=
  missing_iff _ _
example : tests check_116a26f32e0c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四条（节选）　省和市、州邮政管理部门负责本行政区域内邮政普遍服务和邮政市场的监督管理。
直接负责事项
-/
def check_efd5e265efff_4 : Rule := ⟨.direct, "省和市、州邮政管理部门", "本行政区域内邮政普遍服务和邮政市场的监督管理"⟩
theorem rule_efd5e265efff_4 (x : Record) :
    assess check_efd5e265efff_4 x = .missing ↔
      x.inScope check_efd5e265efff_4.office check_efd5e265efff_4.matter = .yes ∧
      allocation check_efd5e265efff_4 x = .yes ∧ x.performed check_efd5e265efff_4.office check_efd5e265efff_4.matter = .no :=
  missing_iff _ _
example : tests check_efd5e265efff_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第五十三条（节选）　邮政管理部门负责本行政区域内集邮票品集中交易市场、单位或者个人经营集邮票品以及邮票印制与销售的监督管理。
直接负责事项
-/
def check_efd5e265efff_53 : Rule := ⟨.direct, "邮政管理部门", "本行政区域内集邮票品集中交易市场、单位或者个人经营集邮票品以及邮票印制与销售的监督管理"⟩
theorem rule_efd5e265efff_53 (x : Record) :
    assess check_efd5e265efff_53 x = .missing ↔
      x.inScope check_efd5e265efff_53.office check_efd5e265efff_53.matter = .yes ∧
      allocation check_efd5e265efff_53 x = .yes ∧ x.performed check_efd5e265efff_53.office check_efd5e265efff_53.matter = .no :=
  missing_iff _ _
example : tests check_efd5e265efff_53 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十一条（节选）　接到报告的铁路运输企业、接到举报的部门应当根据各自职责及时处理。
职责分工事项
-/
def check_72b5d14dd88c_11 : Rule := ⟨.allocated, "接到报告的铁路运输企业、接到举报的部门", "及时处理"⟩
theorem rule_72b5d14dd88c_11 (x : Record) :
    assess check_72b5d14dd88c_11 x = .missing ↔
      x.inScope check_72b5d14dd88c_11.office check_72b5d14dd88c_11.matter = .yes ∧
      allocation check_72b5d14dd88c_11 x = .yes ∧ x.performed check_72b5d14dd88c_11.office check_72b5d14dd88c_11.matter = .no :=
  missing_iff _ _
example : tests check_72b5d14dd88c_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、审计、教育、体育、旅游、民族宗教、住房和城乡建设、国土资源、环境保护等部门应当在各自职责范围内，做好非物质文化遗产的保护、保存工作。
职责分工事项
-/
def check_fbe185460fad_6 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、审计、教育、体育、旅游、民族宗教、住房和城乡建设、国土资源、环境保护等部门", "做好非物质文化遗产的保护、保存工作"⟩
theorem rule_fbe185460fad_6 (x : Record) :
    assess check_fbe185460fad_6 x = .missing ↔
      x.inScope check_fbe185460fad_6.office check_fbe185460fad_6.matter = .yes ∧
      allocation check_fbe185460fad_6 x = .yes ∧ x.performed check_fbe185460fad_6.office check_fbe185460fad_6.matter = .no :=
  missing_iff _ _
example : tests check_fbe185460fad_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第六条（节选）　县级以上人民政府市场监督管理部门负责本行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的食品安全监督管理工作。
直接负责事项
-/
def check_3ca79ad0afe8_6 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "本行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的食品安全监督管理工作"⟩
theorem rule_3ca79ad0afe8_6 (x : Record) :
    assess check_3ca79ad0afe8_6 x = .missing ↔
      x.inScope check_3ca79ad0afe8_6.office check_3ca79ad0afe8_6.matter = .yes ∧
      allocation check_3ca79ad0afe8_6 x = .yes ∧ x.performed check_3ca79ad0afe8_6.office check_3ca79ad0afe8_6.matter = .no :=
  missing_iff _ _
example : tests check_3ca79ad0afe8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十二条（节选）　县级人民政府市场监督管理部门及其派出机构负责对符合条件的食品小作坊、小餐饮店、小食杂店登记证和食品摊贩备案卡的核发。
直接负责事项
-/
def check_3ca79ad0afe8_12 : Rule := ⟨.direct, "县级人民政府市场监督管理部门及其派出机构", "对符合条件的食品小作坊、小餐饮店、小食杂店登记证和食品摊贩备案卡的核发"⟩
theorem rule_3ca79ad0afe8_12 (x : Record) :
    assess check_3ca79ad0afe8_12 x = .missing ↔
      x.inScope check_3ca79ad0afe8_12.office check_3ca79ad0afe8_12.matter = .yes ∧
      allocation check_3ca79ad0afe8_12 x = .yes ∧ x.performed check_3ca79ad0afe8_12.office check_3ca79ad0afe8_12.matter = .no :=
  missing_iff _ _
example : tests check_3ca79ad0afe8_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第七条（节选）　县级以上人民政府地质矿产行政主管部门负责本行政区域内矿泉水资源开发和保护的监督管理工作。
直接负责事项
-/
def check_c29aecaf7aab_7 : Rule := ⟨.direct, "县级以上人民政府地质矿产行政主管部门", "本行政区域内矿泉水资源开发和保护的监督管理工作"⟩
theorem rule_c29aecaf7aab_7 (x : Record) :
    assess check_c29aecaf7aab_7 x = .missing ↔
      x.inScope check_c29aecaf7aab_7.office check_c29aecaf7aab_7.matter = .yes ∧
      allocation check_c29aecaf7aab_7 x = .yes ∧ x.performed check_c29aecaf7aab_7.office check_c29aecaf7aab_7.matter = .no :=
  missing_iff _ _
example : tests check_c29aecaf7aab_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第九条（节选）　省人民政府、通化市人民政府和集安市人民政府有关部门依照各自的职责，依法做好与高句丽王城、王陵及贵族墓葬保护、管理相关的工作。
职责分工事项
-/
def check_37f9f0266aea_9 : Rule := ⟨.allocated, "省人民政府、通化市人民政府和集安市人民政府有关部门", "依法做好与高句丽王城、王陵及贵族墓葬保护、管理相关的工作"⟩
theorem rule_37f9f0266aea_9 (x : Record) :
    assess check_37f9f0266aea_9 x = .missing ↔
      x.inScope check_37f9f0266aea_9.office check_37f9f0266aea_9.matter = .yes ∧
      allocation check_37f9f0266aea_9 x = .yes ∧ x.performed check_37f9f0266aea_9.office check_37f9f0266aea_9.matter = .no :=
  missing_iff _ _
example : tests check_37f9f0266aea_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
