import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第四条（节选）　科技、财政、工商、海关、公安、质量技术监督、新闻出版等有关部门应当按照各自职责做好专利保护工作。
职责分工事项
-/
def check_5798946539f6_4 : Rule := ⟨.allocated, "科技、财政、工商、海关、公安、质量技术监督、新闻出版等有关部门", "做好专利保护工作"⟩
theorem rule_5798946539f6_4 (x : Record) :
    assess check_5798946539f6_4 x = .missing ↔
      x.inScope check_5798946539f6_4.office check_5798946539f6_4.matter = .yes ∧
      allocation check_5798946539f6_4 x = .yes ∧ x.performed check_5798946539f6_4.office check_5798946539f6_4.matter = .no :=
  missing_iff _ _
example : tests check_5798946539f6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_2774f6746c99_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_2774f6746c99_5 (x : Record) :
    assess check_2774f6746c99_5 x = .missing ↔
      x.inScope check_2774f6746c99_5.office check_2774f6746c99_5.matter = .yes ∧
      allocation check_2774f6746c99_5 x = .yes ∧ x.performed check_2774f6746c99_5.office check_2774f6746c99_5.matter = .no :=
  missing_iff _ _
example : tests check_2774f6746c99_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第六十七条（节选）　县级以上人民政府发展改革、财政、农业农村、审计等部门按照各自职责对农业农村投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等实施监督。
职责分工事项
-/
def check_2774f6746c99_67 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、农业农村、审计等部门", "对农业农村投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等实施监督"⟩
theorem rule_2774f6746c99_67 (x : Record) :
    assess check_2774f6746c99_67 x = .missing ↔
      x.inScope check_2774f6746c99_67.office check_2774f6746c99_67.matter = .yes ∧
      allocation check_2774f6746c99_67 x = .yes ∧ x.performed check_2774f6746c99_67.office check_2774f6746c99_67.matter = .no :=
  missing_iff _ _
example : tests check_2774f6746c99_67 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十八条（节选）　省人大人事委员会负责省人大各专门委员会及省人大常委会工作机构、省高级人民法院、省人民检察院和其他机关、组织办理代表建议、批评和意见的督促、检查工作。
直接负责事项
-/
def check_9ec88050963a_18 : Rule := ⟨.direct, "省人大人事委员会", "省人大各专门委员会及省人大常委会工作机构、省高级人民法院、省人民检察院和其他机关、组织办理代表建议、批评和意见的督促、检查工作"⟩
theorem rule_9ec88050963a_18 (x : Record) :
    assess check_9ec88050963a_18 x = .missing ↔
      x.inScope check_9ec88050963a_18.office check_9ec88050963a_18.matter = .yes ∧
      allocation check_9ec88050963a_18 x = .yes ∧ x.performed check_9ec88050963a_18.office check_9ec88050963a_18.matter = .no :=
  missing_iff _ _
example : tests check_9ec88050963a_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三条（节选）　各级发展改革、财政、市场监督管理、教育、卫生健康、住房和城乡建设、民族、残联等有关部门应当在各自的职责范围内做好体育发展工作。
职责分工事项
-/
def check_bb38994544c2_3 : Rule := ⟨.allocated, "各级发展改革、财政、市场监督管理、教育、卫生健康、住房和城乡建设、民族、残联等有关部门", "做好体育发展工作"⟩
theorem rule_bb38994544c2_3 (x : Record) :
    assess check_bb38994544c2_3 x = .missing ↔
      x.inScope check_bb38994544c2_3.office check_bb38994544c2_3.matter = .yes ∧
      allocation check_bb38994544c2_3 x = .yes ∧ x.performed check_bb38994544c2_3.office check_bb38994544c2_3.matter = .no :=
  missing_iff _ _
example : tests check_bb38994544c2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第八条（节选）　各级体育行政部门负责当地实施全民健身计划领导机构的日常工作。
直接负责事项
-/
def check_bb38994544c2_8 : Rule := ⟨.direct, "各级体育行政部门", "当地实施全民健身计划领导机构的日常工作"⟩
theorem rule_bb38994544c2_8 (x : Record) :
    assess check_bb38994544c2_8 x = .missing ↔
      x.inScope check_bb38994544c2_8.office check_bb38994544c2_8.matter = .yes ∧
      allocation check_bb38994544c2_8 x = .yes ∧ x.performed check_bb38994544c2_8.office check_bb38994544c2_8.matter = .no :=
  missing_iff _ _
example : tests check_bb38994544c2_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第五条（节选）　县级以上人民政府的其他职能部门应当按照各自的职责，协同做好体育经营活动的管理工作。
职责分工事项
-/
def check_cb96892ab8e8_5 : Rule := ⟨.allocated, "县级以上人民政府的其他职能部门", "协同做好体育经营活动的管理工作"⟩
theorem rule_cb96892ab8e8_5 (x : Record) :
    assess check_cb96892ab8e8_5 x = .missing ↔
      x.inScope check_cb96892ab8e8_5.office check_cb96892ab8e8_5.matter = .yes ∧
      allocation check_cb96892ab8e8_5 x = .yes ∧ x.performed check_cb96892ab8e8_5.office check_cb96892ab8e8_5.matter = .no :=
  missing_iff _ _
example : tests check_cb96892ab8e8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二十九条（节选）　省和设区的市级政务数据主管部门负责统筹管理本级政务部门非公共数据的采购。
直接负责事项
-/
def check_c60da1b0126d_29 : Rule := ⟨.direct, "省和设区的市级政务数据主管部门", "统筹管理本级政务部门非公共数据的采购"⟩
theorem rule_c60da1b0126d_29 (x : Record) :
    assess check_c60da1b0126d_29 x = .missing ↔
      x.inScope check_c60da1b0126d_29.office check_c60da1b0126d_29.matter = .yes ∧
      allocation check_c60da1b0126d_29 x = .yes ∧ x.performed check_c60da1b0126d_29.office check_c60da1b0126d_29.matter = .no :=
  missing_iff _ _
example : tests check_c60da1b0126d_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十二条（节选）　县级以上政务数据主管部门负责指导、监督公共数据安全管理工作。
直接负责事项
-/
def check_c60da1b0126d_62 : Rule := ⟨.direct, "县级以上政务数据主管部门", "指导、监督公共数据安全管理工作"⟩
theorem rule_c60da1b0126d_62 (x : Record) :
    assess check_c60da1b0126d_62 x = .missing ↔
      x.inScope check_c60da1b0126d_62.office check_c60da1b0126d_62.matter = .yes ∧
      allocation check_c60da1b0126d_62 x = .yes ∧ x.performed check_c60da1b0126d_62.office check_c60da1b0126d_62.matter = .no :=
  missing_iff _ _
example : tests check_c60da1b0126d_62 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第六条（节选）　县级以上人民政府有关部门按照各自职责，做好推广、发展散装水泥、预拌混凝土和预拌砂浆的相关工作。
职责分工事项
-/
def check_7511d632e827_6 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好推广、发展散装水泥、预拌混凝土和预拌砂浆的相关工作"⟩
theorem rule_7511d632e827_6 (x : Record) :
    assess check_7511d632e827_6 x = .missing ↔
      x.inScope check_7511d632e827_6.office check_7511d632e827_6.matter = .yes ∧
      allocation check_7511d632e827_6 x = .yes ∧ x.performed check_7511d632e827_6.office check_7511d632e827_6.matter = .no :=
  missing_iff _ _
example : tests check_7511d632e827_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第四条（节选）　市（行署）、县（市、区）审计机关负责指导和监督管辖范围内的内部审计工作。
直接负责事项
-/
def check_b8a8b0246b34_4 : Rule := ⟨.direct, "市（行署）、县（市、区）审计机关", "指导和监督管辖范围内的内部审计工作"⟩
theorem rule_b8a8b0246b34_4 (x : Record) :
    assess check_b8a8b0246b34_4 x = .missing ↔
      x.inScope check_b8a8b0246b34_4.office check_b8a8b0246b34_4.matter = .yes ∧
      allocation check_b8a8b0246b34_4 x = .yes ∧ x.performed check_b8a8b0246b34_4.office check_b8a8b0246b34_4.matter = .no :=
  missing_iff _ _
example : tests check_b8a8b0246b34_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第五条（节选）　县级以上气象主管机构负责本行政区域农产品气候品质评价的协调服务和监督管理。
直接负责事项
-/
def check_d1fd2b37119a_5 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域农产品气候品质评价的协调服务和监督管理"⟩
theorem rule_d1fd2b37119a_5 (x : Record) :
    assess check_d1fd2b37119a_5 x = .missing ↔
      x.inScope check_d1fd2b37119a_5.office check_d1fd2b37119a_5.matter = .yes ∧
      allocation check_d1fd2b37119a_5 x = .yes ∧ x.performed check_d1fd2b37119a_5.office check_d1fd2b37119a_5.matter = .no :=
  missing_iff _ _
example : tests check_d1fd2b37119a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三十一条（节选）　农村公路管理机构负责县道、乡道、村道的路政管理工作。
直接负责事项
-/
def check_9f51e910a6a9_31 : Rule := ⟨.direct, "农村公路管理机构", "县道、乡道、村道的路政管理工作"⟩
theorem rule_9f51e910a6a9_31 (x : Record) :
    assess check_9f51e910a6a9_31 x = .missing ↔
      x.inScope check_9f51e910a6a9_31.office check_9f51e910a6a9_31.matter = .yes ∧
      allocation check_9f51e910a6a9_31 x = .yes ∧ x.performed check_9f51e910a6a9_31.office check_9f51e910a6a9_31.matter = .no :=
  missing_iff _ _
example : tests check_9f51e910a6a9_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第五条（节选）　县级以上人民政府扶贫开发主管部门负责管理和监督本行政区域的农村扶贫开发工作。
直接负责事项
-/
def check_3fe91283670b_5 : Rule := ⟨.direct, "县级以上人民政府扶贫开发主管部门", "管理和监督本行政区域的农村扶贫开发工作"⟩
theorem rule_3fe91283670b_5 (x : Record) :
    assess check_3fe91283670b_5 x = .missing ↔
      x.inScope check_3fe91283670b_5.office check_3fe91283670b_5.matter = .yes ∧
      allocation check_3fe91283670b_5 x = .yes ∧ x.performed check_3fe91283670b_5.office check_3fe91283670b_5.matter = .no :=
  missing_iff _ _
example : tests check_3fe91283670b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十条（节选）　各级农村经济服务机构负责对监事的指导和培训。
直接负责事项
-/
def check_dfdb2f762c2a_20 : Rule := ⟨.direct, "各级农村经济服务机构", "对监事的指导和培训"⟩
theorem rule_dfdb2f762c2a_20 (x : Record) :
    assess check_dfdb2f762c2a_20 x = .missing ↔
      x.inScope check_dfdb2f762c2a_20.office check_dfdb2f762c2a_20.matter = .yes ∧
      allocation check_dfdb2f762c2a_20 x = .yes ∧ x.performed check_dfdb2f762c2a_20.office check_dfdb2f762c2a_20.matter = .no :=
  missing_iff _ _
example : tests check_dfdb2f762c2a_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十条（节选）　县以上水行政主管部门负责本行政区域内农田水利规划的组织实施。
直接负责事项
-/
def check_342de8a767b8_10 : Rule := ⟨.direct, "县以上水行政主管部门", "本行政区域内农田水利规划的组织实施"⟩
theorem rule_342de8a767b8_10 (x : Record) :
    assess check_342de8a767b8_10 x = .missing ↔
      x.inScope check_342de8a767b8_10.office check_342de8a767b8_10.matter = .yes ∧
      allocation check_342de8a767b8_10 x = .yes ∧ x.performed check_342de8a767b8_10.office check_342de8a767b8_10.matter = .no :=
  missing_iff _ _
example : tests check_342de8a767b8_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第三条（节选）　县级以上人民政府人力资源和社会保障行政部门负责本行政区域内劳动保障监察工作。
直接负责事项
-/
def check_87247e0a3ac6_3 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障行政部门", "本行政区域内劳动保障监察工作"⟩
theorem rule_87247e0a3ac6_3 (x : Record) :
    assess check_87247e0a3ac6_3 x = .missing ↔
      x.inScope check_87247e0a3ac6_3.office check_87247e0a3ac6_3.matter = .yes ∧
      allocation check_87247e0a3ac6_3 x = .yes ∧ x.performed check_87247e0a3ac6_3.office check_87247e0a3ac6_3.matter = .no :=
  missing_iff _ _
example : tests check_87247e0a3ac6_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第五条（节选）　各级财政、物价、工商、税务、民政、公安等部门应当按照各自职责协同做好劳动力市场管理工作。
职责分工事项
-/
def check_84da2867285b_5 : Rule := ⟨.allocated, "各级财政、物价、工商、税务、民政、公安等部门", "协同做好劳动力市场管理工作"⟩
theorem rule_84da2867285b_5 (x : Record) :
    assess check_84da2867285b_5 x = .missing ↔
      x.inScope check_84da2867285b_5.office check_84da2867285b_5.matter = .yes ∧
      allocation check_84da2867285b_5 x = .yes ∧ x.performed check_84da2867285b_5.office check_84da2867285b_5.matter = .no :=
  missing_iff _ _
example : tests check_84da2867285b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二十二条（节选）　人力资源和社会保障行政部门负责对职业中介机构进行业务指导和专职工作人员培训。
直接负责事项
-/
def check_84da2867285b_22 : Rule := ⟨.direct, "人力资源和社会保障行政部门", "对职业中介机构进行业务指导和专职工作人员培训"⟩
theorem rule_84da2867285b_22 (x : Record) :
    assess check_84da2867285b_22 x = .missing ↔
      x.inScope check_84da2867285b_22.office check_84da2867285b_22.matter = .yes ∧
      allocation check_84da2867285b_22 x = .yes ∧ x.performed check_84da2867285b_22.office check_84da2867285b_22.matter = .no :=
  missing_iff _ _
example : tests check_84da2867285b_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第五条（节选）　县级以上人民政府医疗保障行政部门负责本行政区域的医疗保障基金监督管理工作。
直接负责事项
-/
def check_afcbd31cdcbd_5 : Rule := ⟨.direct, "县级以上人民政府医疗保障行政部门", "本行政区域的医疗保障基金监督管理工作"⟩
theorem rule_afcbd31cdcbd_5 (x : Record) :
    assess check_afcbd31cdcbd_5 x = .missing ↔
      x.inScope check_afcbd31cdcbd_5.office check_afcbd31cdcbd_5.matter = .yes ∧
      allocation check_afcbd31cdcbd_5 x = .yes ∧ x.performed check_afcbd31cdcbd_5.office check_afcbd31cdcbd_5.matter = .no :=
  missing_iff _ _
example : tests check_afcbd31cdcbd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第四条（节选）　县级以上文物主管部门负责本行政区域内文物保护单位和不可移动文物中的建（构）筑物保护管理的具体工作。
直接负责事项
-/
def check_6a7768162515_4 : Rule := ⟨.direct, "县级以上文物主管部门", "本行政区域内文物保护单位和不可移动文物中的建（构）筑物保护管理的具体工作"⟩
theorem rule_6a7768162515_4 (x : Record) :
    assess check_6a7768162515_4 x = .missing ↔
      x.inScope check_6a7768162515_4.office check_6a7768162515_4.matter = .yes ∧
      allocation check_6a7768162515_4 x = .yes ∧ x.performed check_6a7768162515_4.office check_6a7768162515_4.matter = .no :=
  missing_iff _ _
example : tests check_6a7768162515_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第五条（节选）　市（行署）、县（市）电力行政管理部门负责本行政区域内的反窃电监督管理工作。
直接负责事项
-/
def check_ad98c66443ab_5 : Rule := ⟨.direct, "市（行署）、县（市）电力行政管理部门", "本行政区域内的反窃电监督管理工作"⟩
theorem rule_ad98c66443ab_5 (x : Record) :
    assess check_ad98c66443ab_5 x = .missing ↔
      x.inScope check_ad98c66443ab_5.office check_ad98c66443ab_5.matter = .yes ∧
      allocation check_ad98c66443ab_5 x = .yes ∧ x.performed check_ad98c66443ab_5.office check_ad98c66443ab_5.matter = .no :=
  missing_iff _ _
example : tests check_ad98c66443ab_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第六条（节选）　省司法行政部门负责本省行政区域内司法鉴定监督管理工作。
直接负责事项
-/
def check_a7757cac9279_6 : Rule := ⟨.direct, "省司法行政部门", "本省行政区域内司法鉴定监督管理工作"⟩
theorem rule_a7757cac9279_6 (x : Record) :
    assess check_a7757cac9279_6 x = .missing ↔
      x.inScope check_a7757cac9279_6.office check_a7757cac9279_6.matter = .yes ∧
      allocation check_a7757cac9279_6 x = .yes ∧ x.performed check_a7757cac9279_6.office check_a7757cac9279_6.matter = .no :=
  missing_iff _ _
example : tests check_a7757cac9279_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十条（节选）　备案审查工作机构负责对审查要求、审查建议进行接收、登记。
直接负责事项
-/
def check_f488c3c61add_20 : Rule := ⟨.direct, "备案审查工作机构", "对审查要求、审查建议进行接收、登记"⟩
theorem rule_f488c3c61add_20 (x : Record) :
    assess check_f488c3c61add_20 x = .missing ↔
      x.inScope check_f488c3c61add_20.office check_f488c3c61add_20.matter = .yes ∧
      allocation check_f488c3c61add_20 x = .yes ∧ x.performed check_f488c3c61add_20.office check_f488c3c61add_20.matter = .no :=
  missing_iff _ _
example : tests check_f488c3c61add_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第四条（节选）　各级工商行政管理部门和其他有关行政主管部门在各自的职责范围内，负责对格式条款进行监督。
职责分工事项
-/
def check_89e90b813dbc_4 : Rule := ⟨.allocated, "各级工商行政管理部门和其他有关行政主管部门", "负责对格式条款进行监督"⟩
theorem rule_89e90b813dbc_4 (x : Record) :
    assess check_89e90b813dbc_4 x = .missing ↔
      x.inScope check_89e90b813dbc_4.office check_89e90b813dbc_4.matter = .yes ∧
      allocation check_89e90b813dbc_4 x = .yes ∧ x.performed check_89e90b813dbc_4.office check_89e90b813dbc_4.matter = .no :=
  missing_iff _ _
example : tests check_89e90b813dbc_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第六条（节选）　县级以上人民政府发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、邮政、海关等有关部门在各自职责范围内负责固体废物污染防治的监督管理工作。
职责分工事项
-/
def check_9e85cf7fb87a_6 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、邮政、海关等有关部门", "负责固体废物污染防治的监督管理工作"⟩
theorem rule_9e85cf7fb87a_6 (x : Record) :
    assess check_9e85cf7fb87a_6 x = .missing ↔
      x.inScope check_9e85cf7fb87a_6.office check_9e85cf7fb87a_6.matter = .yes ∧
      allocation check_9e85cf7fb87a_6 x = .yes ∧ x.performed check_9e85cf7fb87a_6.office check_9e85cf7fb87a_6.matter = .no :=
  missing_iff _ _
example : tests check_9e85cf7fb87a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四条（节选）　市（地）、县（市）人民政府（行署）自然资源主管部门负责本行政区域内土地的管理和监督工作。
直接负责事项
-/
def check_c35184502caf_4 : Rule := ⟨.direct, "市（地）、县（市）人民政府（行署）自然资源主管部门", "本行政区域内土地的管理和监督工作"⟩
theorem rule_c35184502caf_4 (x : Record) :
    assess check_c35184502caf_4 x = .missing ↔
      x.inScope check_c35184502caf_4.office check_c35184502caf_4.matter = .yes ∧
      allocation check_c35184502caf_4 x = .yes ∧ x.performed check_c35184502caf_4.office check_c35184502caf_4.matter = .no :=
  missing_iff _ _
example : tests check_c35184502caf_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十五条（节选）　省人民政府农业农村主管部门负责全省农村宅基地改革和管理有关工作。
直接负责事项
-/
def check_c35184502caf_45 : Rule := ⟨.direct, "省人民政府农业农村主管部门", "全省农村宅基地改革和管理有关工作"⟩
theorem rule_c35184502caf_45 (x : Record) :
    assess check_c35184502caf_45 x = .missing ↔
      x.inScope check_c35184502caf_45.office check_c35184502caf_45.matter = .yes ∧
      allocation check_c35184502caf_45 x = .yes ∧ x.performed check_c35184502caf_45.office check_c35184502caf_45.matter = .no :=
  missing_iff _ _
example : tests check_c35184502caf_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第五条（节选）　县级以上其他有关行政主管部门按照各自职责，负责有关燃气管理工作。
职责分工事项
-/
def check_0a5e361c8c30_5 : Rule := ⟨.allocated, "县级以上其他有关行政主管部门", "负责有关燃气管理工作"⟩
theorem rule_0a5e361c8c30_5 (x : Record) :
    assess check_0a5e361c8c30_5 x = .missing ↔
      x.inScope check_0a5e361c8c30_5.office check_0a5e361c8c30_5.matter = .yes ∧
      allocation check_0a5e361c8c30_5 x = .yes ∧ x.performed check_0a5e361c8c30_5.office check_0a5e361c8c30_5.matter = .no :=
  missing_iff _ _
example : tests check_0a5e361c8c30_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第五条（节选）　县级以上人民政府的发展和改革、规划、建设等有关部门在各自的职责范围内负责有关的人民防空工作。
职责分工事项
-/
def check_93bd5f27463b_5 : Rule := ⟨.allocated, "县级以上人民政府的发展和改革、规划、建设等有关部门", "负责有关的人民防空工作"⟩
theorem rule_93bd5f27463b_5 (x : Record) :
    assess check_93bd5f27463b_5 x = .missing ↔
      x.inScope check_93bd5f27463b_5.office check_93bd5f27463b_5.matter = .yes ∧
      allocation check_93bd5f27463b_5 x = .yes ∧ x.performed check_93bd5f27463b_5.office check_93bd5f27463b_5.matter = .no :=
  missing_iff _ _
example : tests check_93bd5f27463b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第四条（节选）　各级人民政府侨务部门负责本办法的组织实施。
直接负责事项
-/
def check_4a7fc570db0b_4 : Rule := ⟨.direct, "各级人民政府侨务部门", "本办法的组织实施"⟩
theorem rule_4a7fc570db0b_4 (x : Record) :
    assess check_4a7fc570db0b_4 x = .missing ↔
      x.inScope check_4a7fc570db0b_4.office check_4a7fc570db0b_4.matter = .yes ∧
      allocation check_4a7fc570db0b_4 x = .yes ∧ x.performed check_4a7fc570db0b_4.office check_4a7fc570db0b_4.matter = .no :=
  missing_iff _ _
example : tests check_4a7fc570db0b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二条（节选）　省气象主管机构负责全省的气象工作。
直接负责事项
-/
def check_7e0b5c96dda3_2 : Rule := ⟨.direct, "省气象主管机构", "全省的气象工作"⟩
theorem rule_7e0b5c96dda3_2 (x : Record) :
    assess check_7e0b5c96dda3_2 x = .missing ↔
      x.inScope check_7e0b5c96dda3_2.office check_7e0b5c96dda3_2.matter = .yes ∧
      allocation check_7e0b5c96dda3_2 x = .yes ∧ x.performed check_7e0b5c96dda3_2.office check_7e0b5c96dda3_2.matter = .no :=
  missing_iff _ _
example : tests check_7e0b5c96dda3_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第六条（节选）　省种子管理部门负责对发生损毁的种质资源库、种质资源保护区、种质资源保护地的种质资源进行抢救和修复。
直接负责事项
-/
def check_9c206fe880b5_6 : Rule := ⟨.direct, "省种子管理部门", "对发生损毁的种质资源库、种质资源保护区、种质资源保护地的种质资源进行抢救和修复"⟩
theorem rule_9c206fe880b5_6 (x : Record) :
    assess check_9c206fe880b5_6 x = .missing ↔
      x.inScope check_9c206fe880b5_6.office check_9c206fe880b5_6.matter = .yes ∧
      allocation check_9c206fe880b5_6 x = .yes ∧ x.performed check_9c206fe880b5_6.office check_9c206fe880b5_6.matter = .no :=
  missing_iff _ _
example : tests check_9c206fe880b5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十九条（节选）　中直和省直其他有关部门负责管理本行业的防洪工程设施。
直接负责事项
-/
def check_d2e42380659c_19 : Rule := ⟨.direct, "中直和省直其他有关部门", "管理本行业的防洪工程设施"⟩
theorem rule_d2e42380659c_19 (x : Record) :
    assess check_d2e42380659c_19 x = .missing ↔
      x.inScope check_d2e42380659c_19.office check_d2e42380659c_19.matter = .yes ∧
      allocation check_d2e42380659c_19 x = .yes ∧ x.performed check_d2e42380659c_19.office check_d2e42380659c_19.matter = .no :=
  missing_iff _ _
example : tests check_d2e42380659c_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内居家和社区养老服务的指导、管理和监督工作。
直接负责事项
-/
def check_fce799a30c2e_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内居家和社区养老服务的指导、管理和监督工作"⟩
theorem rule_fce799a30c2e_5 (x : Record) :
    assess check_fce799a30c2e_5 x = .missing ↔
      x.inScope check_fce799a30c2e_5.office check_fce799a30c2e_5.matter = .yes ∧
      allocation check_fce799a30c2e_5 x = .yes ∧ x.performed check_fce799a30c2e_5.office check_fce799a30c2e_5.matter = .no :=
  missing_iff _ _
example : tests check_fce799a30c2e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十二条（节选）　企业、事业单位的工会委员会负责职工代表大会的日常工作。
直接负责事项
-/
def check_d15cef4cd80c_12 : Rule := ⟨.direct, "企业、事业单位的工会委员会", "职工代表大会的日常工作"⟩
theorem rule_d15cef4cd80c_12 (x : Record) :
    assess check_d15cef4cd80c_12 x = .missing ↔
      x.inScope check_d15cef4cd80c_12.office check_d15cef4cd80c_12.matter = .yes ∧
      allocation check_d15cef4cd80c_12 x = .yes ∧ x.performed check_d15cef4cd80c_12.office check_d15cef4cd80c_12.matter = .no :=
  missing_iff _ _
example : tests check_d15cef4cd80c_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第四条（节选）　县级以上人民政府住房和城乡建设行政主管部门负责本行政区域内建筑市场活动的监督管理。
直接负责事项
-/
def check_ad3088d52116_4 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设行政主管部门", "本行政区域内建筑市场活动的监督管理"⟩
theorem rule_ad3088d52116_4 (x : Record) :
    assess check_ad3088d52116_4 x = .missing ↔
      x.inScope check_ad3088d52116_4.office check_ad3088d52116_4.matter = .yes ∧
      allocation check_ad3088d52116_4 x = .yes ∧ x.performed check_ad3088d52116_4.office check_ad3088d52116_4.matter = .no :=
  missing_iff _ _
example : tests check_ad3088d52116_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第六条（节选）　市（行署）、县（市）人民政府的建设行政主管部门负责本行政区域内勘察、设计的监督管理。
直接负责事项
-/
def check_c2c080fa5a85_6 : Rule := ⟨.direct, "市（行署）、县（市）人民政府的建设行政主管部门", "本行政区域内勘察、设计的监督管理"⟩
theorem rule_c2c080fa5a85_6 (x : Record) :
    assess check_c2c080fa5a85_6 x = .missing ↔
      x.inScope check_c2c080fa5a85_6.office check_c2c080fa5a85_6.matter = .yes ∧
      allocation check_c2c080fa5a85_6 x = .yes ∧ x.performed check_c2c080fa5a85_6.office check_c2c080fa5a85_6.matter = .no :=
  missing_iff _ _
example : tests check_c2c080fa5a85_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第六条（节选）　县级以上志愿服务主管部门负责本行政区域内志愿服务工作。
直接负责事项
-/
def check_73d48fc7b4ed_6 : Rule := ⟨.direct, "县级以上志愿服务主管部门", "本行政区域内志愿服务工作"⟩
theorem rule_73d48fc7b4ed_6 (x : Record) :
    assess check_73d48fc7b4ed_6 x = .missing ↔
      x.inScope check_73d48fc7b4ed_6.office check_73d48fc7b4ed_6.matter = .yes ∧
      allocation check_73d48fc7b4ed_6 x = .yes ∧ x.performed check_73d48fc7b4ed_6.office check_73d48fc7b4ed_6.matter = .no :=
  missing_iff _ _
example : tests check_73d48fc7b4ed_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第四条（节选）　植物园管理机构负责具体管理工作。
直接负责事项
-/
def check_8ee4c4ac4371_4 : Rule := ⟨.direct, "植物园管理机构", "具体管理工作"⟩
theorem rule_8ee4c4ac4371_4 (x : Record) :
    assess check_8ee4c4ac4371_4 x = .missing ↔
      x.inScope check_8ee4c4ac4371_4.office check_8ee4c4ac4371_4.matter = .yes ∧
      allocation check_8ee4c4ac4371_4 x = .yes ∧ x.performed check_8ee4c4ac4371_4.office check_8ee4c4ac4371_4.matter = .no :=
  missing_iff _ _
example : tests check_8ee4c4ac4371_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第四条（节选）　县级以上人民政府残疾人工作委员会负责组织、协调、指导、督促有关部门做好残疾人事业的工作。
直接负责事项
-/
def check_0c10d98d54c1_4 : Rule := ⟨.direct, "县级以上人民政府残疾人工作委员会", "组织、协调、指导、督促有关部门做好残疾人事业的工作"⟩
theorem rule_0c10d98d54c1_4 (x : Record) :
    assess check_0c10d98d54c1_4 x = .missing ↔
      x.inScope check_0c10d98d54c1_4.office check_0c10d98d54c1_4.matter = .yes ∧
      allocation check_0c10d98d54c1_4 x = .yes ∧ x.performed check_0c10d98d54c1_4.office check_0c10d98d54c1_4.matter = .no :=
  missing_iff _ _
example : tests check_0c10d98d54c1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四十四条（节选）　各级妇幼保健机构负责管辖范围内母婴保健工作监测、评估和业务指导。
直接负责事项
-/
def check_2faecfb8e650_44 : Rule := ⟨.direct, "各级妇幼保健机构", "管辖范围内母婴保健工作监测、评估和业务指导"⟩
theorem rule_2faecfb8e650_44 (x : Record) :
    assess check_2faecfb8e650_44 x = .missing ↔
      x.inScope check_2faecfb8e650_44.office check_2faecfb8e650_44.matter = .yes ∧
      allocation check_2faecfb8e650_44 x = .yes ∧ x.performed check_2faecfb8e650_44.office check_2faecfb8e650_44.matter = .no :=
  missing_iff _ _
example : tests check_2faecfb8e650_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第六条（节选）　省人力资源和社会保障部门负责实施以职业技能为主的职业资格培训、职业技能培训的民办学校的服务、监督和管理。
直接负责事项
-/
def check_22f965fc617c_6 : Rule := ⟨.direct, "省人力资源和社会保障部门", "实施以职业技能为主的职业资格培训、职业技能培训的民办学校的服务、监督和管理"⟩
theorem rule_22f965fc617c_6 (x : Record) :
    assess check_22f965fc617c_6 x = .missing ↔
      x.inScope check_22f965fc617c_6.office check_22f965fc617c_6.matter = .yes ∧
      allocation check_22f965fc617c_6 x = .yes ∧ x.performed check_22f965fc617c_6.office check_22f965fc617c_6.matter = .no :=
  missing_iff _ _
example : tests check_22f965fc617c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二十八条（节选）　县级以上人才服务机构负责管理民办学校教职工的人事档案。
直接负责事项
-/
def check_22f965fc617c_28 : Rule := ⟨.direct, "县级以上人才服务机构", "管理民办学校教职工的人事档案"⟩
theorem rule_22f965fc617c_28 (x : Record) :
    assess check_22f965fc617c_28 x = .missing ↔
      x.inScope check_22f965fc617c_28.office check_22f965fc617c_28.matter = .yes ∧
      allocation check_22f965fc617c_28 x = .yes ∧ x.performed check_22f965fc617c_28.office check_22f965fc617c_28.matter = .no :=
  missing_iff _ _
example : tests check_22f965fc617c_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五条（节选）　县级以上人民政府发展改革部门负责统筹、协调、指导、督促本行政区域内的促进民营经济发展工作。
直接负责事项
-/
def check_ed5cd00fb3b2_5 : Rule := ⟨.direct, "县级以上人民政府发展改革部门", "统筹、协调、指导、督促本行政区域内的促进民营经济发展工作"⟩
theorem rule_ed5cd00fb3b2_5 (x : Record) :
    assess check_ed5cd00fb3b2_5 x = .missing ↔
      x.inScope check_ed5cd00fb3b2_5.office check_ed5cd00fb3b2_5.matter = .yes ∧
      allocation check_ed5cd00fb3b2_5 x = .yes ∧ x.performed check_ed5cd00fb3b2_5.office check_ed5cd00fb3b2_5.matter = .no :=
  missing_iff _ _
example : tests check_ed5cd00fb3b2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第四条（节选）　市（地）、县（市）气象主管机构负责本行政区域的气候资源探测和保护工作。
直接负责事项
-/
def check_3fdf289c8f88_4 : Rule := ⟨.direct, "市（地）、县（市）气象主管机构", "本行政区域的气候资源探测和保护工作"⟩
theorem rule_3fdf289c8f88_4 (x : Record) :
    assess check_3fdf289c8f88_4 x = .missing ↔
      x.inScope check_3fdf289c8f88_4.office check_3fdf289c8f88_4.matter = .yes ∧
      allocation check_3fdf289c8f88_4 x = .yes ∧ x.performed check_3fdf289c8f88_4.office check_3fdf289c8f88_4.matter = .no :=
  missing_iff _ _
example : tests check_3fdf289c8f88_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第四条（节选）　市（地）、县（市、区）气象主管机构负责本行政区域气象信息服务活动的监督管理工作。
直接负责事项
-/
def check_c50aadf5543a_4 : Rule := ⟨.direct, "市（地）、县（市、区）气象主管机构", "本行政区域气象信息服务活动的监督管理工作"⟩
theorem rule_c50aadf5543a_4 (x : Record) :
    assess check_c50aadf5543a_4 x = .missing ↔
      x.inScope check_c50aadf5543a_4.office check_c50aadf5543a_4.matter = .yes ∧
      allocation check_c50aadf5543a_4 x = .yes ∧ x.performed check_c50aadf5543a_4.office check_c50aadf5543a_4.matter = .no :=
  missing_iff _ _
example : tests check_c50aadf5543a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三条（节选）　行政公署和市、县（区）人民政府水行政主管部门负责本行政区域内水利工程的管理工作。
直接负责事项
-/
def check_8db6c6f9919e_3 : Rule := ⟨.direct, "行政公署和市、县（区）人民政府水行政主管部门", "本行政区域内水利工程的管理工作"⟩
theorem rule_8db6c6f9919e_3 (x : Record) :
    assess check_8db6c6f9919e_3 x = .missing ↔
      x.inScope check_8db6c6f9919e_3.office check_8db6c6f9919e_3.matter = .yes ∧
      allocation check_8db6c6f9919e_3 x = .yes ∧ x.performed check_8db6c6f9919e_3.office check_8db6c6f9919e_3.matter = .no :=
  missing_iff _ _
example : tests check_8db6c6f9919e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第五条（节选）　县级以上发展和改革、国土资源、财政、林业、农业、畜牧兽医、环境保护、住房和城乡建设、交通运输等有关部门按照各自职责，做好水土流失预防和治理相关工作。
职责分工事项
-/
def check_6a7349b3b443_5 : Rule := ⟨.allocated, "县级以上发展和改革、国土资源、财政、林业、农业、畜牧兽医、环境保护、住房和城乡建设、交通运输等有关部门", "做好水土流失预防和治理相关工作"⟩
theorem rule_6a7349b3b443_5 (x : Record) :
    assess check_6a7349b3b443_5 x = .missing ↔
      x.inScope check_6a7349b3b443_5.office check_6a7349b3b443_5.matter = .yes ∧
      allocation check_6a7349b3b443_5 x = .yes ∧ x.performed check_6a7349b3b443_5.office check_6a7349b3b443_5.matter = .no :=
  missing_iff _ _
example : tests check_6a7349b3b443_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自职责，做好河道管理的相关工作。
职责分工事项
-/
def check_e30c4a30459d_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好河道管理的相关工作"⟩
theorem rule_e30c4a30459d_5 (x : Record) :
    assess check_e30c4a30459d_5 x = .missing ↔
      x.inScope check_e30c4a30459d_5.office check_e30c4a30459d_5.matter = .yes ∧
      allocation check_e30c4a30459d_5 x = .yes ∧ x.performed check_e30c4a30459d_5.office check_e30c4a30459d_5.matter = .no :=
  missing_iff _ _
example : tests check_e30c4a30459d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第五条（节选）　县级以上人民政府发展改革、民政、财政、人力资源和社会保障、教育等有关部门依照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_f3f7af0b30d0_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、民政、财政、人力资源和社会保障、教育等有关部门", "为法律援助工作提供支持和保障"⟩
theorem rule_f3f7af0b30d0_5 (x : Record) :
    assess check_f3f7af0b30d0_5 x = .missing ↔
      x.inScope check_f3f7af0b30d0_5.office check_f3f7af0b30d0_5.matter = .yes ∧
      allocation check_f3f7af0b30d0_5 x = .yes ∧ x.performed check_f3f7af0b30d0_5.office check_f3f7af0b30d0_5.matter = .no :=
  missing_iff _ _
example : tests check_f3f7af0b30d0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第四条（节选）　省人民政府测绘地理信息主管部门负责全省测绘地理信息工作的统一监督管理。
直接负责事项
-/
def check_e6885318f8d5_4 : Rule := ⟨.direct, "省人民政府测绘地理信息主管部门", "全省测绘地理信息工作的统一监督管理"⟩
theorem rule_e6885318f8d5_4 (x : Record) :
    assess check_e6885318f8d5_4 x = .missing ↔
      x.inScope check_e6885318f8d5_4.office check_e6885318f8d5_4.matter = .yes ∧
      allocation check_e6885318f8d5_4 x = .yes ∧ x.performed check_e6885318f8d5_4.office check_e6885318f8d5_4.matter = .no :=
  missing_iff _ _
example : tests check_e6885318f8d5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第四条（节选）　各级市场监督管理、农业农村、卫生健康、商务、公安、海关等部门应当按照各自职责对清真食品的生产、经营实施监督和管理。
职责分工事项
-/
def check_08b29f66ad82_4 : Rule := ⟨.allocated, "各级市场监督管理、农业农村、卫生健康、商务、公安、海关等部门", "对清真食品的生产、经营实施监督和管理"⟩
theorem rule_08b29f66ad82_4 (x : Record) :
    assess check_08b29f66ad82_4 x = .missing ↔
      x.inScope check_08b29f66ad82_4.office check_08b29f66ad82_4.matter = .yes ∧
      allocation check_08b29f66ad82_4 x = .yes ∧ x.performed check_08b29f66ad82_4.office check_08b29f66ad82_4.matter = .no :=
  missing_iff _ _
example : tests check_08b29f66ad82_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十九条（节选）　各级爱国卫生运动委员会负责组织对本辖区的爱国卫生工作进行监督检查。
直接负责事项
-/
def check_7ef417de5629_19 : Rule := ⟨.direct, "各级爱国卫生运动委员会", "组织对本辖区的爱国卫生工作进行监督检查"⟩
theorem rule_7ef417de5629_19 (x : Record) :
    assess check_7ef417de5629_19 x = .missing ↔
      x.inScope check_7ef417de5629_19.office check_7ef417de5629_19.matter = .yes ∧
      allocation check_7ef417de5629_19 x = .yes ∧ x.performed check_7ef417de5629_19.office check_7ef417de5629_19.matter = .no :=
  missing_iff _ _
example : tests check_7ef417de5629_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第四条（节选）　省电信管理机构负责全省电信设施建设与保护的组织协调和监督管理工作。
直接负责事项
-/
def check_dd381af9db56_4 : Rule := ⟨.direct, "省电信管理机构", "全省电信设施建设与保护的组织协调和监督管理工作"⟩
theorem rule_dd381af9db56_4 (x : Record) :
    assess check_dd381af9db56_4 x = .missing ↔
      x.inScope check_dd381af9db56_4.office check_dd381af9db56_4.matter = .yes ∧
      allocation check_dd381af9db56_4 x = .yes ∧ x.performed check_dd381af9db56_4.office check_dd381af9db56_4.matter = .no :=
  missing_iff _ _
example : tests check_dd381af9db56_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第六条（节选）　工业和信息化、市场监督管理等部门按照各自职责，依法对电动车及其充电器、蓄电池等零部件的生产、销售、维修进行监督管理。
职责分工事项
-/
def check_687c4032369b_6 : Rule := ⟨.allocated, "工业和信息化、市场监督管理等部门", "依法对电动车及其充电器、蓄电池等零部件的生产、销售、维修进行监督管理"⟩
theorem rule_687c4032369b_6 (x : Record) :
    assess check_687c4032369b_6 x = .missing ↔
      x.inScope check_687c4032369b_6.office check_687c4032369b_6.matter = .yes ∧
      allocation check_687c4032369b_6 x = .yes ∧ x.performed check_687c4032369b_6.office check_687c4032369b_6.matter = .no :=
  missing_iff _ _
example : tests check_687c4032369b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第四条（节选）　县级以上人民政府负责特种设备安全监督管理的部门对本行政区域内电梯安全实施监督管理。
直接负责事项
-/
def check_d706d33accc0_4 : Rule := ⟨.direct, "县级以上人民政府", "特种设备安全监督管理的部门对本行政区域内电梯安全实施监督管理"⟩
theorem rule_d706d33accc0_4 (x : Record) :
    assess check_d706d33accc0_4 x = .missing ↔
      x.inScope check_d706d33accc0_4.office check_d706d33accc0_4.matter = .yes ∧
      allocation check_d706d33accc0_4 x = .yes ∧ x.performed check_d706d33accc0_4.office check_d706d33accc0_4.matter = .no :=
  missing_iff _ _
example : tests check_d706d33accc0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第六条（节选）　县级以上人民政府知识产权主管部门负责统筹协调本行政区域内知识产权保护工作。
直接负责事项
-/
def check_7035628d2f11_6 : Rule := ⟨.direct, "县级以上人民政府知识产权主管部门", "统筹协调本行政区域内知识产权保护工作"⟩
theorem rule_7035628d2f11_6 (x : Record) :
    assess check_7035628d2f11_6 x = .missing ↔
      x.inScope check_7035628d2f11_6.office check_7035628d2f11_6.matter = .yes ∧
      allocation check_7035628d2f11_6 x = .yes ∧ x.performed check_7035628d2f11_6.office check_7035628d2f11_6.matter = .no :=
  missing_iff _ _
example : tests check_7035628d2f11_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自职责协助同级地质矿产主管部门进行矿产资源勘查、开采的监督管理工作。
职责分工事项
-/
def check_0ec45ceee83f_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "协助同级地质矿产主管部门进行矿产资源勘查、开采的监督管理工作"⟩
theorem rule_0ec45ceee83f_5 (x : Record) :
    assess check_0ec45ceee83f_5 x = .missing ↔
      x.inScope check_0ec45ceee83f_5.office check_0ec45ceee83f_5.matter = .yes ∧
      allocation check_0ec45ceee83f_5 x = .yes ∧ x.performed check_0ec45ceee83f_5.office check_0ec45ceee83f_5.matter = .no :=
  missing_iff _ _
example : tests check_0ec45ceee83f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十条（节选）　省人民政府地质矿产主管部门负责全省矿产资源勘查登记工作。
直接负责事项
-/
def check_0ec45ceee83f_10 : Rule := ⟨.direct, "省人民政府地质矿产主管部门", "全省矿产资源勘查登记工作"⟩
theorem rule_0ec45ceee83f_10 (x : Record) :
    assess check_0ec45ceee83f_10 x = .missing ↔
      x.inScope check_0ec45ceee83f_10.office check_0ec45ceee83f_10.matter = .yes ∧
      allocation check_0ec45ceee83f_10 x = .yes ∧ x.performed check_0ec45ceee83f_10.office check_0ec45ceee83f_10.matter = .no :=
  missing_iff _ _
example : tests check_0ec45ceee83f_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十六条（节选）　省人民政府地质矿产主管部门负责全省矿产储量表的编制、汇总和通报。
直接负责事项
-/
def check_0ec45ceee83f_36 : Rule := ⟨.direct, "省人民政府地质矿产主管部门", "全省矿产储量表的编制、汇总和通报"⟩
theorem rule_0ec45ceee83f_36 (x : Record) :
    assess check_0ec45ceee83f_36 x = .missing ↔
      x.inScope check_0ec45ceee83f_36.office check_0ec45ceee83f_36.matter = .yes ∧
      allocation check_0ec45ceee83f_36 x = .yes ∧ x.performed check_0ec45ceee83f_36.office check_0ec45ceee83f_36.matter = .no :=
  missing_iff _ _
example : tests check_0ec45ceee83f_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第五条（节选）　市、县级人民政府科学技术行政部门负责本行政区域的科学技术进步工作。
直接负责事项
-/
def check_93e5f2919bfa_5 : Rule := ⟨.direct, "市、县级人民政府科学技术行政部门", "本行政区域的科学技术进步工作"⟩
theorem rule_93e5f2919bfa_5 (x : Record) :
    assess check_93e5f2919bfa_5 x = .missing ↔
      x.inScope check_93e5f2919bfa_5.office check_93e5f2919bfa_5.matter = .yes ∧
      allocation check_93e5f2919bfa_5 x = .yes ∧ x.performed check_93e5f2919bfa_5.office check_93e5f2919bfa_5.matter = .no :=
  missing_iff _ _
example : tests check_93e5f2919bfa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第四十八条（节选）　县级以上人民政府负责本行政区域粮食安全监督管理。
直接负责事项
-/
def check_7a7488f3677f_48 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域粮食安全监督管理"⟩
theorem rule_7a7488f3677f_48 (x : Record) :
    assess check_7a7488f3677f_48 x = .missing ↔
      x.inScope check_7a7488f3677f_48.office check_7a7488f3677f_48.matter = .yes ∧
      allocation check_7a7488f3677f_48 x = .yes ∧ x.performed check_7a7488f3677f_48.office check_7a7488f3677f_48.matter = .no :=
  missing_iff _ _
example : tests check_7a7488f3677f_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第六条（节选）　县级以上财政、生态环境、林业和草原、水行政等行政主管部门按照各自职责，负责耕地保护、建设、利用的相关工作。
职责分工事项
-/
def check_cb770fcd9e39_6 : Rule := ⟨.allocated, "县级以上财政、生态环境、林业和草原、水行政等行政主管部门", "负责耕地保护、建设、利用的相关工作"⟩
theorem rule_cb770fcd9e39_6 (x : Record) :
    assess check_cb770fcd9e39_6 x = .missing ↔
      x.inScope check_cb770fcd9e39_6.office check_cb770fcd9e39_6.matter = .yes ∧
      allocation check_cb770fcd9e39_6 x = .yes ∧ x.performed check_cb770fcd9e39_6.office check_cb770fcd9e39_6.matter = .no :=
  missing_iff _ _
example : tests check_cb770fcd9e39_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第五条（节选）　市、县级水行政主管部门负责本行政区域内节约用水监督管理工作。
直接负责事项
-/
def check_98188cfec13d_5 : Rule := ⟨.direct, "市、县级水行政主管部门", "本行政区域内节约用水监督管理工作"⟩
theorem rule_98188cfec13d_5 (x : Record) :
    assess check_98188cfec13d_5 x = .missing ↔
      x.inScope check_98188cfec13d_5.office check_98188cfec13d_5.matter = .yes ∧
      allocation check_98188cfec13d_5 x = .yes ∧ x.performed check_98188cfec13d_5.office check_98188cfec13d_5.matter = .no :=
  missing_iff _ _
example : tests check_98188cfec13d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第七条（节选）　县级以上司法行政部门负责本行政区域调解工作的组织、协调、指导、监督。
直接负责事项
-/
def check_018ffe94b876_7 : Rule := ⟨.direct, "县级以上司法行政部门", "本行政区域调解工作的组织、协调、指导、监督"⟩
theorem rule_018ffe94b876_7 (x : Record) :
    assess check_018ffe94b876_7 x = .missing ↔
      x.inScope check_018ffe94b876_7.office check_018ffe94b876_7.matter = .yes ∧
      allocation check_018ffe94b876_7 x = .yes ∧ x.performed check_018ffe94b876_7.office check_018ffe94b876_7.matter = .no :=
  missing_iff _ _
example : tests check_018ffe94b876_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十一条（节选）　安全生产监督管理部门负责指导、协调和监督道路交通安全管理工作。
直接负责事项
-/
def check_d3f68cd1e21b_11 : Rule := ⟨.direct, "安全生产监督管理部门", "指导、协调和监督道路交通安全管理工作"⟩
theorem rule_d3f68cd1e21b_11 (x : Record) :
    assess check_d3f68cd1e21b_11 x = .missing ↔
      x.inScope check_d3f68cd1e21b_11.office check_d3f68cd1e21b_11.matter = .yes ∧
      allocation check_d3f68cd1e21b_11 x = .yes ∧ x.performed check_d3f68cd1e21b_11.office check_d3f68cd1e21b_11.matter = .no :=
  missing_iff _ _
example : tests check_d3f68cd1e21b_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三条（节选）　省邮政管理机构负责本省辖区内邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_1189bf0ba1b8_3 : Rule := ⟨.direct, "省邮政管理机构", "本省辖区内邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_1189bf0ba1b8_3 (x : Record) :
    assess check_1189bf0ba1b8_3 x = .missing ↔
      x.inScope check_1189bf0ba1b8_3.office check_1189bf0ba1b8_3.matter = .yes ∧
      allocation check_1189bf0ba1b8_3 x = .yes ∧ x.performed check_1189bf0ba1b8_3.office check_1189bf0ba1b8_3.matter = .no :=
  missing_iff _ _
example : tests check_1189bf0ba1b8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第四十条（节选）　县级以上人民政府的财政、审计等部门应当根据各自职责，加强对支持革命老区振兴发展的财政资金使用情况的监督。
职责分工事项
-/
def check_1c689c164d0a_40 : Rule := ⟨.allocated, "县级以上人民政府的财政、审计等部门", "加强对支持革命老区振兴发展的财政资金使用情况的监督"⟩
theorem rule_1c689c164d0a_40 (x : Record) :
    assess check_1c689c164d0a_40 x = .missing ↔
      x.inScope check_1c689c164d0a_40.office check_1c689c164d0a_40.matter = .yes ∧
      allocation check_1c689c164d0a_40 x = .yes ∧ x.performed check_1c689c164d0a_40.office check_1c689c164d0a_40.matter = .no :=
  missing_iff _ _
example : tests check_1c689c164d0a_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十九条（节选）　县级以上人民政府市场监督管理部门负责食用农产品进入批发、零售市场或者生产加工企业后的质量安全监督管理。
直接负责事项
-/
def check_0060519ef94d_59 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "食用农产品进入批发、零售市场或者生产加工企业后的质量安全监督管理"⟩
theorem rule_0060519ef94d_59 (x : Record) :
    assess check_0060519ef94d_59 x = .missing ↔
      x.inScope check_0060519ef94d_59.office check_0060519ef94d_59.matter = .yes ∧
      allocation check_0060519ef94d_59 x = .yes ∧ x.performed check_0060519ef94d_59.office check_0060519ef94d_59.matter = .no :=
  missing_iff _ _
example : tests check_0060519ef94d_59 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六条（节选）　县级以上人民政府生态环境主管部门负责对黑土地污染防治工作实施统一监督管理。
直接负责事项
-/
def check_66727f392d76_6 : Rule := ⟨.direct, "县级以上人民政府生态环境主管部门", "对黑土地污染防治工作实施统一监督管理"⟩
theorem rule_66727f392d76_6 (x : Record) :
    assess check_66727f392d76_6 x = .missing ↔
      x.inScope check_66727f392d76_6.office check_66727f392d76_6.matter = .yes ∧
      allocation check_66727f392d76_6 x = .yes ∧ x.performed check_66727f392d76_6.office check_66727f392d76_6.matter = .no :=
  missing_iff _ _
example : tests check_66727f392d76_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第三十五条（节选）　县级以上人民政府负责黑土地治理修复工作的组织实施和监督管理；
直接负责事项
-/
def check_66727f392d76_35 : Rule := ⟨.direct, "县级以上人民政府", "黑土地治理修复工作的组织实施和监督管理"⟩
theorem rule_66727f392d76_35 (x : Record) :
    assess check_66727f392d76_35 x = .missing ↔
      x.inScope check_66727f392d76_35.office check_66727f392d76_35.matter = .yes ∧
      allocation check_66727f392d76_35 x = .yes ∧ x.performed check_66727f392d76_35.office check_66727f392d76_35.matter = .no :=
  missing_iff _ _
example : tests check_66727f392d76_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
