import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第二十七条（节选）　省人民政府专利行政主管部门负责全省范围内有重大影响的专利案件。
直接负责事项
-/
def check_917fbf72c0e2_27 : Rule := ⟨.direct, "省人民政府专利行政主管部门", "全省范围内有重大影响的专利案件"⟩
theorem rule_917fbf72c0e2_27 (x : Record) :
    assess check_917fbf72c0e2_27 x = .missing ↔
      x.inScope check_917fbf72c0e2_27.office check_917fbf72c0e2_27.matter = .yes ∧
      allocation check_917fbf72c0e2_27 x = .yes ∧ x.performed check_917fbf72c0e2_27.office check_917fbf72c0e2_27.matter = .no :=
  missing_iff _ _
example : tests check_917fbf72c0e2_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第五条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_bcead7c4429f_5 : Rule := ⟨.direct, "县级以上人民政府中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_bcead7c4429f_5 (x : Record) :
    assess check_bcead7c4429f_5 x = .missing ↔
      x.inScope check_bcead7c4429f_5.office check_bcead7c4429f_5.matter = .yes ∧
      allocation check_bcead7c4429f_5 x = .yes ∧ x.performed check_bcead7c4429f_5.office check_bcead7c4429f_5.matter = .no :=
  missing_iff _ _
example : tests check_bcead7c4429f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第三条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_49e682f66b74_3 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_49e682f66b74_3 (x : Record) :
    assess check_49e682f66b74_3 x = .missing ↔
      x.inScope check_49e682f66b74_3.office check_49e682f66b74_3.matter = .yes ∧
      allocation check_49e682f66b74_3 x = .yes ∧ x.performed check_49e682f66b74_3.office check_49e682f66b74_3.matter = .no :=
  missing_iff _ _
example : tests check_49e682f66b74_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十一条（节选）　代表资格审查委员会负责对补选的本届乡镇人民代表大会代表和当选的下届乡镇人民代表大会代表的代表资格进行审查。
直接负责事项
-/
def check_adb3eff7335a_41 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届乡镇人民代表大会代表和当选的下届乡镇人民代表大会代表的代表资格进行审查"⟩
theorem rule_adb3eff7335a_41 (x : Record) :
    assess check_adb3eff7335a_41 x = .missing ↔
      x.inScope check_adb3eff7335a_41.office check_adb3eff7335a_41.matter = .yes ∧
      allocation check_adb3eff7335a_41 x = .yes ∧ x.performed check_adb3eff7335a_41.office check_adb3eff7335a_41.matter = .no :=
  missing_iff _ _
example : tests check_adb3eff7335a_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第六条（节选）　省人民政府文物主管部门、忻州市人民政府文物主管部门、五台县人民政府文物主管部门、繁峙县人民政府文物主管部门负责五台山文化景观保护的监督管理工作；
直接负责事项
-/
def check_92055c2e7f47_6 : Rule := ⟨.direct, "省人民政府文物主管部门、忻州市人民政府文物主管部门、五台县人民政府文物主管部门、繁峙县人民政府文物主管部门", "五台山文化景观保护的监督管理工作"⟩
theorem rule_92055c2e7f47_6 (x : Record) :
    assess check_92055c2e7f47_6 x = .missing ↔
      x.inScope check_92055c2e7f47_6.office check_92055c2e7f47_6.matter = .yes ∧
      allocation check_92055c2e7f47_6 x = .yes ∧ x.performed check_92055c2e7f47_6.office check_92055c2e7f47_6.matter = .no :=
  missing_iff _ _
example : tests check_92055c2e7f47_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第四条（节选）　县级以上人民政府人力资源社会保障行政部门负责本行政区域内人力资源市场的监督管理工作。
直接负责事项
-/
def check_39fb2ca919f5_4 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障行政部门", "本行政区域内人力资源市场的监督管理工作"⟩
theorem rule_39fb2ca919f5_4 (x : Record) :
    assess check_39fb2ca919f5_4 x = .missing ↔
      x.inScope check_39fb2ca919f5_4.office check_39fb2ca919f5_4.matter = .yes ∧
      allocation check_39fb2ca919f5_4 x = .yes ∧ x.performed check_39fb2ca919f5_4.office check_39fb2ca919f5_4.matter = .no :=
  missing_iff _ _
example : tests check_39fb2ca919f5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第五条（节选）　县级以上人民政府人事行政部门负责本行政区域人才市场的综合管理工作。
直接负责事项
-/
def check_e0cc60f4ad96_5 : Rule := ⟨.direct, "县级以上人民政府人事行政部门", "本行政区域人才市场的综合管理工作"⟩
theorem rule_e0cc60f4ad96_5 (x : Record) :
    assess check_e0cc60f4ad96_5 x = .missing ↔
      x.inScope check_e0cc60f4ad96_5.office check_e0cc60f4ad96_5.matter = .yes ∧
      allocation check_e0cc60f4ad96_5 x = .yes ∧ x.performed check_e0cc60f4ad96_5.office check_e0cc60f4ad96_5.matter = .no :=
  missing_iff _ _
example : tests check_e0cc60f4ad96_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第二十二条（节选）　省人民政府推进企业投资项目承诺制主管部门负责全省企业投资项目承诺制的综合协调、指导服务、考核评估等工作。
直接负责事项
-/
def check_b55ef44ffe1b_22 : Rule := ⟨.direct, "省人民政府推进企业投资项目承诺制主管部门", "全省企业投资项目承诺制的综合协调、指导服务、考核评估等工作"⟩
theorem rule_b55ef44ffe1b_22 (x : Record) :
    assess check_b55ef44ffe1b_22 x = .missing ↔
      x.inScope check_b55ef44ffe1b_22.office check_b55ef44ffe1b_22.matter = .yes ∧
      allocation check_b55ef44ffe1b_22 x = .yes ∧ x.performed check_b55ef44ffe1b_22.office check_b55ef44ffe1b_22.matter = .no :=
  missing_iff _ _
example : tests check_b55ef44ffe1b_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四条（节选）　县级以上人民政府及其有关部门负责对企业民主管理工作实施监督。
直接负责事项
-/
def check_eae9ad3893a9_4 : Rule := ⟨.direct, "县级以上人民政府及其有关部门", "对企业民主管理工作实施监督"⟩
theorem rule_eae9ad3893a9_4 (x : Record) :
    assess check_eae9ad3893a9_4 x = .missing ↔
      x.inScope check_eae9ad3893a9_4.office check_eae9ad3893a9_4.matter = .yes ∧
      allocation check_eae9ad3893a9_4 x = .yes ∧ x.performed check_eae9ad3893a9_4.office check_eae9ad3893a9_4.matter = .no :=
  missing_iff _ _
example : tests check_eae9ad3893a9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第十七条（节选）　县级以上劳动行政部门负责集体合同的审核管理工作。
直接负责事项
-/
def check_ba35a0ef2261_17 : Rule := ⟨.direct, "县级以上劳动行政部门", "集体合同的审核管理工作"⟩
theorem rule_ba35a0ef2261_17 (x : Record) :
    assess check_ba35a0ef2261_17 x = .missing ↔
      x.inScope check_ba35a0ef2261_17.office check_ba35a0ef2261_17.matter = .yes ∧
      allocation check_ba35a0ef2261_17 x = .yes ∧ x.performed check_ba35a0ef2261_17.office check_ba35a0ef2261_17.matter = .no :=
  missing_iff _ _
example : tests check_ba35a0ef2261_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内传统村落保护发展的指导、监督、管理工作。
直接负责事项
-/
def check_21c924dc56f4_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内传统村落保护发展的指导、监督、管理工作"⟩
theorem rule_21c924dc56f4_5 (x : Record) :
    assess check_21c924dc56f4_5 x = .missing ↔
      x.inScope check_21c924dc56f4_5.office check_21c924dc56f4_5.matter = .yes ∧
      allocation check_21c924dc56f4_5 x = .yes ∧ x.performed check_21c924dc56f4_5.office check_21c924dc56f4_5.matter = .no :=
  missing_iff _ _
example : tests check_21c924dc56f4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责做好体育发展相关工作。
职责分工事项
-/
def check_87760d182a8a_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好体育发展相关工作"⟩
theorem rule_87760d182a8a_5 (x : Record) :
    assess check_87760d182a8a_5 x = .missing ↔
      x.inScope check_87760d182a8a_5.office check_87760d182a8a_5.matter = .yes ∧
      allocation check_87760d182a8a_5 x = .yes ∧ x.performed check_87760d182a8a_5.office check_87760d182a8a_5.matter = .no :=
  missing_iff _ _
example : tests check_87760d182a8a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第五条（节选）　其他有关部门在各自职责范围内做好体育设施的监督管理工作。
职责分工事项
-/
def check_abbdf6758f1d_5 : Rule := ⟨.allocated, "其他有关部门", "做好体育设施的监督管理工作"⟩
theorem rule_abbdf6758f1d_5 (x : Record) :
    assess check_abbdf6758f1d_5 x = .missing ↔
      x.inScope check_abbdf6758f1d_5.office check_abbdf6758f1d_5.matter = .yes ∧
      allocation check_abbdf6758f1d_5 x = .yes ∧ x.performed check_abbdf6758f1d_5.office check_abbdf6758f1d_5.matter = .no :=
  missing_iff _ _
example : tests check_abbdf6758f1d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门负责指导监督全省城市供热工作。
直接负责事项
-/
def check_e238e6cd1021_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "指导监督全省城市供热工作"⟩
theorem rule_e238e6cd1021_5 (x : Record) :
    assess check_e238e6cd1021_5 x = .missing ↔
      x.inScope check_e238e6cd1021_5.office check_e238e6cd1021_5.matter = .yes ∧
      allocation check_e238e6cd1021_5 x = .yes ∧ x.performed check_e238e6cd1021_5.office check_e238e6cd1021_5.matter = .no :=
  missing_iff _ _
example : tests check_e238e6cd1021_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第四条（节选）　县级以上人民政府卫生健康主管部门负责指导、协调、推进县域医疗卫生一体化工作。
直接负责事项
-/
def check_1f56b77b9fd0_4 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "指导、协调、推进县域医疗卫生一体化工作"⟩
theorem rule_1f56b77b9fd0_4 (x : Record) :
    assess check_1f56b77b9fd0_4 x = .missing ↔
      x.inScope check_1f56b77b9fd0_4.office check_1f56b77b9fd0_4.matter = .yes ∧
      allocation check_1f56b77b9fd0_4 x = .yes ∧ x.performed check_1f56b77b9fd0_4.office check_1f56b77b9fd0_4.matter = .no :=
  missing_iff _ _
example : tests check_1f56b77b9fd0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第三条（节选）　县级以上新闻出版主管部门负责本行政区域全民阅读促进工作。
直接负责事项
-/
def check_62cb0aeb1fbb_3 : Rule := ⟨.direct, "县级以上新闻出版主管部门", "本行政区域全民阅读促进工作"⟩
theorem rule_62cb0aeb1fbb_3 (x : Record) :
    assess check_62cb0aeb1fbb_3 x = .missing ↔
      x.inScope check_62cb0aeb1fbb_3.office check_62cb0aeb1fbb_3.matter = .yes ∧
      allocation check_62cb0aeb1fbb_3 x = .yes ∧ x.performed check_62cb0aeb1fbb_3.office check_62cb0aeb1fbb_3.matter = .no :=
  missing_iff _ _
example : tests check_62cb0aeb1fbb_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第五条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_64d1420e8d2b_5 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_64d1420e8d2b_5 (x : Record) :
    assess check_64d1420e8d2b_5 x = .missing ↔
      x.inScope check_64d1420e8d2b_5.office check_64d1420e8d2b_5.matter = .yes ∧
      allocation check_64d1420e8d2b_5 x = .yes ∧ x.performed check_64d1420e8d2b_5.office check_64d1420e8d2b_5.matter = .no :=
  missing_iff _ _
example : tests check_64d1420e8d2b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第五条（节选）　广播电视、体育、文物、新闻出版、电影等有关部门按照各自职责，负责公共文化服务相关工作。
职责分工事项
-/
def check_e37694a748cb_5 : Rule := ⟨.allocated, "广播电视、体育、文物、新闻出版、电影等有关部门", "负责公共文化服务相关工作"⟩
theorem rule_e37694a748cb_5 (x : Record) :
    assess check_e37694a748cb_5 x = .missing ↔
      x.inScope check_e37694a748cb_5.office check_e37694a748cb_5.matter = .yes ∧
      allocation check_e37694a748cb_5 x = .yes ∧ x.performed check_e37694a748cb_5.office check_e37694a748cb_5.matter = .no :=
  missing_iff _ _
example : tests check_e37694a748cb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四条（节选）　省人民政府交通运输主管部门负责全省公路工作。
直接负责事项
-/
def check_42190a381f1e_4 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "全省公路工作"⟩
theorem rule_42190a381f1e_4 (x : Record) :
    assess check_42190a381f1e_4 x = .missing ↔
      x.inScope check_42190a381f1e_4.office check_42190a381f1e_4.matter = .yes ∧
      allocation check_42190a381f1e_4 x = .yes ∧ x.performed check_42190a381f1e_4.office check_42190a381f1e_4.matter = .no :=
  missing_iff _ _
example : tests check_42190a381f1e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第四条（节选）　县级以上人民政府主管农业机械化工作的部门负责本行政区域的农业机械化工作。
直接负责事项
-/
def check_b56e1dea9421_4 : Rule := ⟨.direct, "县级以上人民政府主管农业机械化工作的部门", "本行政区域的农业机械化工作"⟩
theorem rule_b56e1dea9421_4 (x : Record) :
    assess check_b56e1dea9421_4 x = .missing ↔
      x.inScope check_b56e1dea9421_4.office check_b56e1dea9421_4.matter = .yes ∧
      allocation check_b56e1dea9421_4 x = .yes ∧ x.performed check_b56e1dea9421_4.office check_b56e1dea9421_4.matter = .no :=
  missing_iff _ _
example : tests check_b56e1dea9421_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责源于种植业、畜牧业和渔业等的农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理工作。
直接负责事项
-/
def check_9d0126ff3feb_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "源于种植业、畜牧业和渔业等的农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理工作"⟩
theorem rule_9d0126ff3feb_5 (x : Record) :
    assess check_9d0126ff3feb_5 x = .missing ↔
      x.inScope check_9d0126ff3feb_5.office check_9d0126ff3feb_5.matter = .yes ∧
      allocation check_9d0126ff3feb_5 x = .yes ∧ x.performed check_9d0126ff3feb_5.office check_9d0126ff3feb_5.matter = .no :=
  missing_iff _ _
example : tests check_9d0126ff3feb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农民专业合作社的指导、扶持、服务等工作。
直接负责事项
-/
def check_ea300d78147b_4 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农民专业合作社的指导、扶持、服务等工作"⟩
theorem rule_ea300d78147b_4 (x : Record) :
    assess check_ea300d78147b_4 x = .missing ↔
      x.inScope check_ea300d78147b_4.office check_ea300d78147b_4.matter = .yes ∧
      allocation check_ea300d78147b_4 x = .yes ∧ x.performed check_ea300d78147b_4.office check_ea300d78147b_4.matter = .no :=
  missing_iff _ _
example : tests check_ea300d78147b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第五条（节选）　县级以上人民政府工业和信息化主管部门负责本行政区域内制造业高质量发展的组织、协调、促进等工作。
直接负责事项
-/
def check_f217ee8a4972_5 : Rule := ⟨.direct, "县级以上人民政府工业和信息化主管部门", "本行政区域内制造业高质量发展的组织、协调、促进等工作"⟩
theorem rule_f217ee8a4972_5 (x : Record) :
    assess check_f217ee8a4972_5 x = .missing ↔
      x.inScope check_f217ee8a4972_5.office check_f217ee8a4972_5.matter = .yes ∧
      allocation check_f217ee8a4972_5 x = .yes ∧ x.performed check_f217ee8a4972_5.office check_f217ee8a4972_5.matter = .no :=
  missing_iff _ _
example : tests check_f217ee8a4972_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第三条（节选）　县级以上人民政府人力资源和社会保障部门负责本行政区域劳动合同制度实施的监督管理。
直接负责事项
-/
def check_7eb5d47f2ead_3 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障部门", "本行政区域劳动合同制度实施的监督管理"⟩
theorem rule_7eb5d47f2ead_3 (x : Record) :
    assess check_7eb5d47f2ead_3 x = .missing ↔
      x.inScope check_7eb5d47f2ead_3.office check_7eb5d47f2ead_3.matter = .yes ∧
      allocation check_7eb5d47f2ead_3 x = .yes ∧ x.performed check_7eb5d47f2ead_3.office check_7eb5d47f2ead_3.matter = .no :=
  missing_iff _ _
example : tests check_7eb5d47f2ead_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第五条（节选）　县级以上人民政府其他相关部门按照各自职责，共同做好历史文化名城、名镇、名村、街区和历史建筑的保护与管理工作。
职责分工事项
-/
def check_19d203796cb7_5 : Rule := ⟨.allocated, "县级以上人民政府其他相关部门", "共同做好历史文化名城、名镇、名村、街区和历史建筑的保护与管理工作"⟩
theorem rule_19d203796cb7_5 (x : Record) :
    assess check_19d203796cb7_5 x = .missing ↔
      x.inScope check_19d203796cb7_5.office check_19d203796cb7_5.matter = .yes ∧
      allocation check_19d203796cb7_5 x = .yes ∧ x.performed check_19d203796cb7_5.office check_19d203796cb7_5.matter = .no :=
  missing_iff _ _
example : tests check_19d203796cb7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责对不正当竞争行为的查处工作；
直接负责事项
-/
def check_a8b22c7b0bf9_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "对不正当竞争行为的查处工作"⟩
theorem rule_a8b22c7b0bf9_5 (x : Record) :
    assess check_a8b22c7b0bf9_5 x = .missing ↔
      x.inScope check_a8b22c7b0bf9_5.office check_a8b22c7b0bf9_5.matter = .yes ∧
      allocation check_a8b22c7b0bf9_5 x = .yes ∧ x.performed check_a8b22c7b0bf9_5.office check_a8b22c7b0bf9_5.matter = .no :=
  missing_iff _ _
example : tests check_a8b22c7b0bf9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第四条（节选）　设区的市、县（市、区）人民政府负责本行政区域的房屋征收与补偿工作。
直接负责事项
-/
def check_26b4a3b2de48_4 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府", "本行政区域的房屋征收与补偿工作"⟩
theorem rule_26b4a3b2de48_4 (x : Record) :
    assess check_26b4a3b2de48_4 x = .missing ↔
      x.inScope check_26b4a3b2de48_4.office check_26b4a3b2de48_4.matter = .yes ∧
      allocation check_26b4a3b2de48_4 x = .yes ∧ x.performed check_26b4a3b2de48_4.office check_26b4a3b2de48_4.matter = .no :=
  missing_iff _ _
example : tests check_26b4a3b2de48_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第四条（节选）　县级以上人民政府发展和改革、财政、国土资源、环境保护、交通运输、水利、农业、林业等部门按照各自的职责，做好土地整治的相关工作。
职责分工事项
-/
def check_eda67111f45a_4 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、国土资源、环境保护、交通运输、水利、农业、林业等部门", "做好土地整治的相关工作"⟩
theorem rule_eda67111f45a_4 (x : Record) :
    assess check_eda67111f45a_4 x = .missing ↔
      x.inScope check_eda67111f45a_4.office check_eda67111f45a_4.matter = .yes ∧
      allocation check_eda67111f45a_4 x = .yes ∧ x.performed check_eda67111f45a_4.office check_eda67111f45a_4.matter = .no :=
  missing_iff _ _
example : tests check_eda67111f45a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十六条（节选）　县级以上人民政府国土资源主管部门和其他主管部门根据各自的职责，负责监督检查项目工程进度和投资计划的执行。
职责分工事项
-/
def check_eda67111f45a_26 : Rule := ⟨.allocated, "县级以上人民政府国土资源主管部门和其他主管部门", "负责监督检查项目工程进度和投资计划的执行"⟩
theorem rule_eda67111f45a_26 (x : Record) :
    assess check_eda67111f45a_26 x = .missing ↔
      x.inScope check_eda67111f45a_26.office check_eda67111f45a_26.matter = .yes ∧
      allocation check_eda67111f45a_26 x = .yes ∧ x.performed check_eda67111f45a_26.office check_eda67111f45a_26.matter = .no :=
  missing_iff _ _
example : tests check_eda67111f45a_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第五条（节选）　县级以上人民政府地方病防治主管部门负责本行政区域内地方病防治工作的监督管理。
直接负责事项
-/
def check_cc6f32264b6f_5 : Rule := ⟨.direct, "县级以上人民政府地方病防治主管部门", "本行政区域内地方病防治工作的监督管理"⟩
theorem rule_cc6f32264b6f_5 (x : Record) :
    assess check_cc6f32264b6f_5 x = .missing ↔
      x.inScope check_cc6f32264b6f_5.office check_cc6f32264b6f_5.matter = .yes ∧
      allocation check_cc6f32264b6f_5 x = .yes ∧ x.performed check_cc6f32264b6f_5.office check_cc6f32264b6f_5.matter = .no :=
  missing_iff _ _
example : tests check_cc6f32264b6f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十七条（节选）　省人民代表大会常务委员会法制工作委员会负责编制立法规划和拟订年度立法计划。
直接负责事项
-/
def check_5801dd930fe3_17 : Rule := ⟨.direct, "省人民代表大会常务委员会法制工作委员会", "编制立法规划和拟订年度立法计划"⟩
theorem rule_5801dd930fe3_17 (x : Record) :
    assess check_5801dd930fe3_17 x = .missing ↔
      x.inScope check_5801dd930fe3_17.office check_5801dd930fe3_17.matter = .yes ∧
      allocation check_5801dd930fe3_17 x = .yes ∧ x.performed check_5801dd930fe3_17.office check_5801dd930fe3_17.matter = .no :=
  missing_iff _ _
example : tests check_5801dd930fe3_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第四条（节选）　县级以上人民政府国土资源主管部门负责本行政区域内地质灾害防治的组织协调和指导监督工作。
直接负责事项
-/
def check_97375abc40cf_4 : Rule := ⟨.direct, "县级以上人民政府国土资源主管部门", "本行政区域内地质灾害防治的组织协调和指导监督工作"⟩
theorem rule_97375abc40cf_4 (x : Record) :
    assess check_97375abc40cf_4 x = .missing ↔
      x.inScope check_97375abc40cf_4.office check_97375abc40cf_4.matter = .yes ∧
      allocation check_97375abc40cf_4 x = .yes ∧ x.performed check_97375abc40cf_4.office check_97375abc40cf_4.matter = .no :=
  missing_iff _ _
example : tests check_97375abc40cf_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第五条（节选）　设区的市、县（市、区）人民政府市容环境卫生主管部门负责本行政区域内城市垃圾的管理工作。
直接负责事项
-/
def check_87fdbc05e6f0_5 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府市容环境卫生主管部门", "本行政区域内城市垃圾的管理工作"⟩
theorem rule_87fdbc05e6f0_5 (x : Record) :
    assess check_87fdbc05e6f0_5 x = .missing ↔
      x.inScope check_87fdbc05e6f0_5.office check_87fdbc05e6f0_5.matter = .yes ∧
      allocation check_87fdbc05e6f0_5 x = .yes ∧ x.performed check_87fdbc05e6f0_5.office check_87fdbc05e6f0_5.matter = .no :=
  missing_iff _ _
example : tests check_87fdbc05e6f0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四条（节选）　省人民政府住房和城乡建设主管部门负责全省城乡环境综合治理工作。
直接负责事项
-/
def check_6a364033d690_4 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "全省城乡环境综合治理工作"⟩
theorem rule_6a364033d690_4 (x : Record) :
    assess check_6a364033d690_4 x = .missing ↔
      x.inScope check_6a364033d690_4.office check_6a364033d690_4.matter = .yes ∧
      allocation check_6a364033d690_4 x = .yes ∧ x.performed check_6a364033d690_4.office check_6a364033d690_4.matter = .no :=
  missing_iff _ _
example : tests check_6a364033d690_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门负责指导和监督全省城市更新工作。
直接负责事项
-/
def check_4f5332f62436_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "指导和监督全省城市更新工作"⟩
theorem rule_4f5332f62436_5 (x : Record) :
    assess check_4f5332f62436_5 x = .missing ↔
      x.inScope check_4f5332f62436_5.office check_4f5332f62436_5.matter = .yes ∧
      allocation check_4f5332f62436_5 x = .yes ∧ x.performed check_4f5332f62436_5.office check_4f5332f62436_5.matter = .no :=
  missing_iff _ _
example : tests check_4f5332f62436_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第五条（节选）　省人民政府工业和信息化主管部门负责全省大数据发展应用的统筹推进、指导协调和监督管理工作；
直接负责事项
-/
def check_353f3def5c6e_5 : Rule := ⟨.direct, "省人民政府工业和信息化主管部门", "全省大数据发展应用的统筹推进、指导协调和监督管理工作"⟩
theorem rule_353f3def5c6e_5 (x : Record) :
    assess check_353f3def5c6e_5 x = .missing ↔
      x.inScope check_353f3def5c6e_5.office check_353f3def5c6e_5.matter = .yes ∧
      allocation check_353f3def5c6e_5 x = .yes ∧ x.performed check_353f3def5c6e_5.office check_353f3def5c6e_5.matter = .no :=
  missing_iff _ _
example : tests check_353f3def5c6e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十六条（节选）　省、设区的市人民政府生态环境主管部门负责组织对重点排污单位开展监督性监测。
直接负责事项
-/
def check_224eedd27f0b_16 : Rule := ⟨.direct, "省、设区的市人民政府生态环境主管部门", "组织对重点排污单位开展监督性监测"⟩
theorem rule_224eedd27f0b_16 (x : Record) :
    assess check_224eedd27f0b_16 x = .missing ↔
      x.inScope check_224eedd27f0b_16.office check_224eedd27f0b_16.matter = .yes ∧
      allocation check_224eedd27f0b_16 x = .yes ∧ x.performed check_224eedd27f0b_16.office check_224eedd27f0b_16.matter = .no :=
  missing_iff _ _
example : tests check_224eedd27f0b_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责本行政区域内学校安全管理工作的统筹协调、指导和监督。
直接负责事项
-/
def check_e27fb7a7b4a1_5 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "本行政区域内学校安全管理工作的统筹协调、指导和监督"⟩
theorem rule_e27fb7a7b4a1_5 (x : Record) :
    assess check_e27fb7a7b4a1_5 x = .missing ↔
      x.inScope check_e27fb7a7b4a1_5.office check_e27fb7a7b4a1_5.matter = .yes ∧
      allocation check_e27fb7a7b4a1_5 x = .yes ∧ x.performed check_e27fb7a7b4a1_5.office check_e27fb7a7b4a1_5.matter = .no :=
  missing_iff _ _
example : tests check_e27fb7a7b4a1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第十三条（节选）　县级以上人民政府城市管理部门负责学校周边环境卫生和占道经营、乱堆物料等违法行为的监督检查。
直接负责事项
-/
def check_e27fb7a7b4a1_13 : Rule := ⟨.direct, "县级以上人民政府城市管理部门", "学校周边环境卫生和占道经营、乱堆物料等违法行为的监督检查"⟩
theorem rule_e27fb7a7b4a1_13 (x : Record) :
    assess check_e27fb7a7b4a1_13 x = .missing ↔
      x.inScope check_e27fb7a7b4a1_13.office check_e27fb7a7b4a1_13.matter = .yes ∧
      allocation check_e27fb7a7b4a1_13 x = .yes ∧ x.performed check_e27fb7a7b4a1_13.office check_e27fb7a7b4a1_13.matter = .no :=
  missing_iff _ _
example : tests check_e27fb7a7b4a1_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第五条（节选）　县级以上人民政府应急管理部门负责本行政区域内安全生产的综合监督管理。
直接负责事项
-/
def check_d5ea0dcba52e_5 : Rule := ⟨.direct, "县级以上人民政府应急管理部门", "本行政区域内安全生产的综合监督管理"⟩
theorem rule_d5ea0dcba52e_5 (x : Record) :
    assess check_d5ea0dcba52e_5 x = .missing ↔
      x.inScope check_d5ea0dcba52e_5.office check_d5ea0dcba52e_5.matter = .yes ∧
      allocation check_d5ea0dcba52e_5 x = .yes ∧ x.performed check_d5ea0dcba52e_5.office check_d5ea0dcba52e_5.matter = .no :=
  missing_iff _ _
example : tests check_d5ea0dcba52e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第五条（节选）　设区的市人民政府负责本行政区域内义务教育的实施、管理工作。
直接负责事项
-/
def check_2a9cad52974b_5 : Rule := ⟨.direct, "设区的市人民政府", "本行政区域内义务教育的实施、管理工作"⟩
theorem rule_2a9cad52974b_5 (x : Record) :
    assess check_2a9cad52974b_5 x = .missing ↔
      x.inScope check_2a9cad52974b_5.office check_2a9cad52974b_5.matter = .yes ∧
      allocation check_2a9cad52974b_5 x = .yes ∧ x.performed check_2a9cad52974b_5.office check_2a9cad52974b_5.matter = .no :=
  missing_iff _ _
example : tests check_2a9cad52974b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第四条（节选）　县级以上人民政府发展改革、教育、科技、财政、人力资源和社会保障、市场监督管理等有关部门按照各自职责，做好农业技术推广的相关工作。
职责分工事项
-/
def check_fee73ff7866d_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、科技、财政、人力资源和社会保障、市场监督管理等有关部门", "做好农业技术推广的相关工作"⟩
theorem rule_fee73ff7866d_4 (x : Record) :
    assess check_fee73ff7866d_4 x = .missing ↔
      x.inScope check_fee73ff7866d_4.office check_fee73ff7866d_4.matter = .yes ∧
      allocation check_fee73ff7866d_4 x = .yes ∧ x.performed check_fee73ff7866d_4.office check_fee73ff7866d_4.matter = .no :=
  missing_iff _ _
example : tests check_fee73ff7866d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第四条（节选）　县级人民政府不动产登记机构负责本行政区域内农村土地承包经营权和土地经营权的登记；
直接负责事项
-/
def check_75338733373c_4 : Rule := ⟨.direct, "县级人民政府不动产登记机构", "本行政区域内农村土地承包经营权和土地经营权的登记"⟩
theorem rule_75338733373c_4 (x : Record) :
    assess check_75338733373c_4 x = .missing ↔
      x.inScope check_75338733373c_4.office check_75338733373c_4.matter = .yes ∧
      allocation check_75338733373c_4 x = .yes ∧ x.performed check_75338733373c_4.office check_75338733373c_4.matter = .no :=
  missing_iff _ _
example : tests check_75338733373c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责，负责土地管理的相关工作。
职责分工事项
-/
def check_d2a70db78af1_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责土地管理的相关工作"⟩
theorem rule_d2a70db78af1_4 (x : Record) :
    assess check_d2a70db78af1_4 x = .missing ↔
      x.inScope check_d2a70db78af1_4.office check_d2a70db78af1_4.matter = .yes ∧
      allocation check_d2a70db78af1_4 x = .yes ∧ x.performed check_d2a70db78af1_4.office check_d2a70db78af1_4.matter = .no :=
  missing_iff _ _
example : tests check_d2a70db78af1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十五条（节选）　各级民政部门负责指导居民委员会的工作。
直接负责事项
-/
def check_01a905e14c02_25 : Rule := ⟨.direct, "各级民政部门", "指导居民委员会的工作"⟩
theorem rule_01a905e14c02_25 (x : Record) :
    assess check_01a905e14c02_25 x = .missing ↔
      x.inScope check_01a905e14c02_25.office check_01a905e14c02_25.matter = .yes ∧
      allocation check_01a905e14c02_25 x = .yes ∧ x.performed check_01a905e14c02_25.office check_01a905e14c02_25.matter = .no :=
  missing_iff _ _
example : tests check_01a905e14c02_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第七条（节选）　县级以上人民政府其他行政部门按照各自的职责范围，负责有关的科普工作。
职责分工事项
-/
def check_af2c12cd3728_7 : Rule := ⟨.allocated, "县级以上人民政府其他行政部门", "负责有关的科普工作"⟩
theorem rule_af2c12cd3728_7 (x : Record) :
    assess check_af2c12cd3728_7 x = .missing ↔
      x.inScope check_af2c12cd3728_7.office check_af2c12cd3728_7.matter = .yes ∧
      allocation check_af2c12cd3728_7 x = .yes ∧ x.performed check_af2c12cd3728_7.office check_af2c12cd3728_7.matter = .no :=
  missing_iff _ _
example : tests check_af2c12cd3728_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自职责范围内，做好职业教育相关的区域战略规划、重大项目安排、经费投入、行业企业办学、人力资源开发等工作。
职责分工事项
-/
def check_aece02b685da_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好职业教育相关的区域战略规划、重大项目安排、经费投入、行业企业办学、人力资源开发等工作"⟩
theorem rule_aece02b685da_5 (x : Record) :
    assess check_aece02b685da_5 x = .missing ↔
      x.inScope check_aece02b685da_5.office check_aece02b685da_5.matter = .yes ∧
      allocation check_aece02b685da_5 x = .yes ∧ x.performed check_aece02b685da_5.office check_aece02b685da_5.matter = .no :=
  missing_iff _ _
example : tests check_aece02b685da_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第六条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域的道路交通安全管理工作。
直接负责事项
-/
def check_4729a5747ba5_6 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域的道路交通安全管理工作"⟩
theorem rule_4729a5747ba5_6 (x : Record) :
    assess check_4729a5747ba5_6 x = .missing ↔
      x.inScope check_4729a5747ba5_6.office check_4729a5747ba5_6.matter = .yes ∧
      allocation check_4729a5747ba5_6 x = .yes ∧ x.performed check_4729a5747ba5_6.office check_4729a5747ba5_6.matter = .no :=
  missing_iff _ _
example : tests check_4729a5747ba5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第六条（节选）　省人民政府其他有关部门应当在各自职责范围内，做好高等教育的相关工作。
职责分工事项
-/
def check_ebe976809862_6 : Rule := ⟨.allocated, "省人民政府其他有关部门", "做好高等教育的相关工作"⟩
theorem rule_ebe976809862_6 (x : Record) :
    assess check_ebe976809862_6 x = .missing ↔
      x.inScope check_ebe976809862_6.office check_ebe976809862_6.matter = .yes ∧
      allocation check_ebe976809862_6 x = .yes ∧ x.performed check_ebe976809862_6.office check_ebe976809862_6.matter = .no :=
  missing_iff _ _
example : tests check_ebe976809862_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第七条（节选）　县级以上人民政府教育行政部门负责本行政区域内幼儿园、中小学、中等职业学校的家庭教育指导管理工作。
直接负责事项
-/
def check_0ca0daf1bf8e_7 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "本行政区域内幼儿园、中小学、中等职业学校的家庭教育指导管理工作"⟩
theorem rule_0ca0daf1bf8e_7 (x : Record) :
    assess check_0ca0daf1bf8e_7 x = .missing ↔
      x.inScope check_0ca0daf1bf8e_7.office check_0ca0daf1bf8e_7.matter = .yes ∧
      allocation check_0ca0daf1bf8e_7 x = .yes ∧ x.performed check_0ca0daf1bf8e_7.office check_0ca0daf1bf8e_7.matter = .no :=
  missing_iff _ _
example : tests check_0ca0daf1bf8e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责小杂粮保护促进的统筹协调、支持引导和监督管理等工作。
直接负责事项
-/
def check_8ff6659734f8_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "小杂粮保护促进的统筹协调、支持引导和监督管理等工作"⟩
theorem rule_8ff6659734f8_5 (x : Record) :
    assess check_8ff6659734f8_5 x = .missing ↔
      x.inScope check_8ff6659734f8_5.office check_8ff6659734f8_5.matter = .yes ∧
      allocation check_8ff6659734f8_5 x = .yes ∧ x.performed check_8ff6659734f8_5.office check_8ff6659734f8_5.matter = .no :=
  missing_iff _ _
example : tests check_8ff6659734f8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第十条（节选）　省人民政府农业农村主管部门负责组织开展全省小杂粮种质资源普查、收集、整理、登记、保存、交流和利用等保护促进工作。
直接负责事项
-/
def check_8ff6659734f8_10 : Rule := ⟨.direct, "省人民政府农业农村主管部门", "组织开展全省小杂粮种质资源普查、收集、整理、登记、保存、交流和利用等保护促进工作"⟩
theorem rule_8ff6659734f8_10 (x : Record) :
    assess check_8ff6659734f8_10 x = .missing ↔
      x.inScope check_8ff6659734f8_10.office check_8ff6659734f8_10.matter = .yes ∧
      allocation check_8ff6659734f8_10 x = .yes ∧ x.performed check_8ff6659734f8_10.office check_8ff6659734f8_10.matter = .no :=
  missing_iff _ _
example : tests check_8ff6659734f8_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第五条（节选）　县人民政府负责平遥古城保护工作；
直接负责事项
-/
def check_5b7b12dccc7e_5 : Rule := ⟨.direct, "县人民政府", "平遥古城保护工作"⟩
theorem rule_5b7b12dccc7e_5 (x : Record) :
    assess check_5b7b12dccc7e_5 x = .missing ↔
      x.inScope check_5b7b12dccc7e_5.office check_5b7b12dccc7e_5.matter = .yes ∧
      allocation check_5b7b12dccc7e_5 x = .yes ∧ x.performed check_5b7b12dccc7e_5.office check_5b7b12dccc7e_5.matter = .no :=
  missing_iff _ _
example : tests check_5b7b12dccc7e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第三条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内建筑市场的监督管理。
直接负责事项
-/
def check_b7b396a2af4b_3 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内建筑市场的监督管理"⟩
theorem rule_b7b396a2af4b_3 (x : Record) :
    assess check_b7b396a2af4b_3 x = .missing ↔
      x.inScope check_b7b396a2af4b_3.office check_b7b396a2af4b_3.matter = .yes ∧
      allocation check_b7b396a2af4b_3 x = .yes ∧ x.performed check_b7b396a2af4b_3.office check_b7b396a2af4b_3.matter = .no :=
  missing_iff _ _
example : tests check_b7b396a2af4b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第三条（节选）　县级以上人民政府建设行政主管部门负责对本行政区内的建设工程勘察、设计活动实施统一监督管理。
直接负责事项
-/
def check_b38087747f40_3 : Rule := ⟨.direct, "县级以上人民政府建设行政主管部门", "对本行政区内的建设工程勘察、设计活动实施统一监督管理"⟩
theorem rule_b38087747f40_3 (x : Record) :
    assess check_b38087747f40_3 x = .missing ↔
      x.inScope check_b38087747f40_3.office check_b38087747f40_3.matter = .yes ∧
      allocation check_b38087747f40_3 x = .yes ∧ x.performed check_b38087747f40_3.office check_b38087747f40_3.matter = .no :=
  missing_iff _ _
example : tests check_b38087747f40_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第五条（节选）　地震工作主管部门负责建设工程抗震设防要求和地震安全性评价的监督管理。
直接负责事项
-/
def check_638e27c35494_5 : Rule := ⟨.direct, "地震工作主管部门", "建设工程抗震设防要求和地震安全性评价的监督管理"⟩
theorem rule_638e27c35494_5 (x : Record) :
    assess check_638e27c35494_5 x = .missing ↔
      x.inScope check_638e27c35494_5.office check_638e27c35494_5.matter = .yes ∧
      allocation check_638e27c35494_5 x = .yes ∧ x.performed check_638e27c35494_5.office check_638e27c35494_5.matter = .no :=
  missing_iff _ _
example : tests check_638e27c35494_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第五条（节选）　省人民政府开发区主管部门负责全省开发区的统筹布局、综合协调、指导服务、考核评价等工作。
直接负责事项
-/
def check_ce976d69f611_5 : Rule := ⟨.direct, "省人民政府开发区主管部门", "全省开发区的统筹布局、综合协调、指导服务、考核评价等工作"⟩
theorem rule_ce976d69f611_5 (x : Record) :
    assess check_ce976d69f611_5 x = .missing ↔
      x.inScope check_ce976d69f611_5.office check_ce976d69f611_5.matter = .yes ∧
      allocation check_ce976d69f611_5 x = .yes ∧ x.performed check_ce976d69f611_5.office check_ce976d69f611_5.matter = .no :=
  missing_iff _ _
example : tests check_ce976d69f611_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第四条（节选）　县级以上人民政府民政部门负责本行政区域内志愿服务行政管理工作。
直接负责事项
-/
def check_ff656b7e3f30_4 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内志愿服务行政管理工作"⟩
theorem rule_ff656b7e3f30_4 (x : Record) :
    assess check_ff656b7e3f30_4 x = .missing ↔
      x.inScope check_ff656b7e3f30_4.office check_ff656b7e3f30_4.matter = .yes ∧
      allocation check_ff656b7e3f30_4 x = .yes ∧ x.performed check_ff656b7e3f30_4.office check_ff656b7e3f30_4.matter = .no :=
  missing_iff _ _
example : tests check_ff656b7e3f30_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第五条（节选）　县级以上人民政府防汛抗旱指挥机构的其他成员单位和有关部门在各自职责范围内，依法做好有关旱灾预防和抗旱减灾工作。
职责分工事项
-/
def check_8f1c61244536_5 : Rule := ⟨.allocated, "县级以上人民政府防汛抗旱指挥机构的其他成员单位和有关部门", "依法做好有关旱灾预防和抗旱减灾工作"⟩
theorem rule_8f1c61244536_5 (x : Record) :
    assess check_8f1c61244536_5 x = .missing ↔
      x.inScope check_8f1c61244536_5.office check_8f1c61244536_5.matter = .yes ∧
      allocation check_8f1c61244536_5 x = .yes ∧ x.performed check_8f1c61244536_5.office check_8f1c61244536_5.matter = .no :=
  missing_iff _ _
example : tests check_8f1c61244536_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第四条（节选）　省人民政府工业和信息化部门负责数字产业化发展、工业数字化转型等工作。
直接负责事项
-/
def check_a5742c337488_4 : Rule := ⟨.direct, "省人民政府工业和信息化部门", "数字产业化发展、工业数字化转型等工作"⟩
theorem rule_a5742c337488_4 (x : Record) :
    assess check_a5742c337488_4 x = .missing ↔
      x.inScope check_a5742c337488_4.office check_a5742c337488_4.matter = .yes ∧
      allocation check_a5742c337488_4 x = .yes ∧ x.performed check_a5742c337488_4.office check_a5742c337488_4.matter = .no :=
  missing_iff _ _
example : tests check_a5742c337488_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责沟域地区水资源保护、水土保持等监督管理工作。
直接负责事项
-/
def check_7fc4d16f0a1f_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "沟域地区水资源保护、水土保持等监督管理工作"⟩
theorem rule_7fc4d16f0a1f_5 (x : Record) :
    assess check_7fc4d16f0a1f_5 x = .missing ↔
      x.inScope check_7fc4d16f0a1f_5.office check_7fc4d16f0a1f_5.matter = .yes ∧
      allocation check_7fc4d16f0a1f_5 x = .yes ∧ x.performed check_7fc4d16f0a1f_5.office check_7fc4d16f0a1f_5.matter = .no :=
  missing_iff _ _
example : tests check_7fc4d16f0a1f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第四条（节选）　省无线电管理机构负责本省无线电监督管理工作。
直接负责事项
-/
def check_86d81edf253f_4 : Rule := ⟨.direct, "省无线电管理机构", "本省无线电监督管理工作"⟩
theorem rule_86d81edf253f_4 (x : Record) :
    assess check_86d81edf253f_4 x = .missing ↔
      x.inScope check_86d81edf253f_4.office check_86d81edf253f_4.matter = .yes ∧
      allocation check_86d81edf253f_4 x = .yes ∧ x.performed check_86d81edf253f_4.office check_86d81edf253f_4.matter = .no :=
  missing_iff _ _
example : tests check_86d81edf253f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第四十条（节选）　县级以上人民政府发展和改革、财政、自然资源、住房和城乡建设、审计等部门依照各自职责，对机关运行保障工作进行监督。
职责分工事项
-/
def check_4f43aa8b1966_40 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、自然资源、住房和城乡建设、审计等部门", "对机关运行保障工作进行监督"⟩
theorem rule_4f43aa8b1966_40 (x : Record) :
    assess check_4f43aa8b1966_40 x = .missing ↔
      x.inScope check_4f43aa8b1966_40.office check_4f43aa8b1966_40.matter = .yes ∧
      allocation check_4f43aa8b1966_40 x = .yes ∧ x.performed check_4f43aa8b1966_40.office check_4f43aa8b1966_40.matter = .no :=
  missing_iff _ _
example : tests check_4f43aa8b1966_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第三条（节选）　县级以上林业和草原主管部门所属的林木种子管理机构负责林木种子管理的具体工作。
直接负责事项
-/
def check_a376b6d26471_3 : Rule := ⟨.direct, "县级以上林业和草原主管部门所属的林木种子管理机构", "林木种子管理的具体工作"⟩
theorem rule_a376b6d26471_3 (x : Record) :
    assess check_a376b6d26471_3 x = .missing ↔
      x.inScope check_a376b6d26471_3.office check_a376b6d26471_3.matter = .yes ∧
      allocation check_a376b6d26471_3 x = .yes ∧ x.performed check_a376b6d26471_3.office check_a376b6d26471_3.matter = .no :=
  missing_iff _ _
example : tests check_a376b6d26471_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第五条（节选）　县级以上人民政府林业主管部门所属森林公园管理机构负责本行政区域所属森林公园的业务指导和监督管理的具体工作。
直接负责事项
-/
def check_11f5a6be7026_5 : Rule := ⟨.direct, "县级以上人民政府林业主管部门所属森林公园管理机构", "本行政区域所属森林公园的业务指导和监督管理的具体工作"⟩
theorem rule_11f5a6be7026_5 (x : Record) :
    assess check_11f5a6be7026_5 x = .missing ↔
      x.inScope check_11f5a6be7026_5.office check_11f5a6be7026_5.matter = .yes ∧
      allocation check_11f5a6be7026_5 x = .yes ∧ x.performed check_11f5a6be7026_5.office check_11f5a6be7026_5.matter = .no :=
  missing_iff _ _
example : tests check_11f5a6be7026_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第四条（节选）　县级以上气象主管部门负责编制地方气象事业项目计划并组织实施。
直接负责事项
-/
def check_01531b6967f5_4 : Rule := ⟨.direct, "县级以上气象主管部门", "编制地方气象事业项目计划并组织实施"⟩
theorem rule_01531b6967f5_4 (x : Record) :
    assess check_01531b6967f5_4 x = .missing ↔
      x.inScope check_01531b6967f5_4.office check_01531b6967f5_4.matter = .yes ∧
      allocation check_01531b6967f5_4 x = .yes ∧ x.performed check_01531b6967f5_4.office check_01531b6967f5_4.matter = .no :=
  missing_iff _ _
example : tests check_01531b6967f5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第三条（节选）　城市建设部门负责城区供、排水工程的规划和安排。
直接负责事项
-/
def check_3de1d05ccfc0_3 : Rule := ⟨.direct, "城市建设部门", "城区供、排水工程的规划和安排"⟩
theorem rule_3de1d05ccfc0_3 (x : Record) :
    assess check_3de1d05ccfc0_3 x = .missing ↔
      x.inScope check_3de1d05ccfc0_3.office check_3de1d05ccfc0_3.matter = .yes ∧
      allocation check_3de1d05ccfc0_3 x = .yes ∧ x.performed check_3de1d05ccfc0_3.office check_3de1d05ccfc0_3.matter = .no :=
  missing_iff _ _
example : tests check_3de1d05ccfc0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第七条（节选）　管理委员会负责协调处理本辖区内的水工程规划、配水方案等重大问题。
直接负责事项
-/
def check_3de1d05ccfc0_7 : Rule := ⟨.direct, "管理委员会", "协调处理本辖区内的水工程规划、配水方案等重大问题"⟩
theorem rule_3de1d05ccfc0_7 (x : Record) :
    assess check_3de1d05ccfc0_7 x = .missing ↔
      x.inScope check_3de1d05ccfc0_7.office check_3de1d05ccfc0_7.matter = .yes ∧
      allocation check_3de1d05ccfc0_7 x = .yes ∧ x.performed check_3de1d05ccfc0_7.office check_3de1d05ccfc0_7.matter = .no :=
  missing_iff _ _
example : tests check_3de1d05ccfc0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五条（节选）　发展和改革、工业和信息化、财政、自然资源、住房和城乡建设、交通运输、水行政、农业农村、商务、卫生健康、应急管理等部门在各自职责范围内，做好水污染防治工作。
职责分工事项
-/
def check_13905b1b4cad_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、财政、自然资源、住房和城乡建设、交通运输、水行政、农业农村、商务、卫生健康、应急管理等部门", "做好水污染防治工作"⟩
theorem rule_13905b1b4cad_5 (x : Record) :
    assess check_13905b1b4cad_5 x = .missing ↔
      x.inScope check_13905b1b4cad_5.office check_13905b1b4cad_5.matter = .yes ∧
      allocation check_13905b1b4cad_5 x = .yes ∧ x.performed check_13905b1b4cad_5.office check_13905b1b4cad_5.matter = .no :=
  missing_iff _ _
example : tests check_13905b1b4cad_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三条（节选）　省人民政府水行政主管部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_1afa8a0a96d5_3 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_1afa8a0a96d5_3 (x : Record) :
    assess check_1afa8a0a96d5_3 x = .missing ↔
      x.inScope check_1afa8a0a96d5_3.office check_1afa8a0a96d5_3.matter = .yes ∧
      allocation check_1afa8a0a96d5_3 x = .yes ∧ x.performed check_1afa8a0a96d5_3.office check_1afa8a0a96d5_3.matter = .no :=
  missing_iff _ _
example : tests check_1afa8a0a96d5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第六条（节选）　省人民政府林业主管部门负责全省永久性生态公益林保护的规划、管理、监督工作。
直接负责事项
-/
def check_52ff6c746df4_6 : Rule := ⟨.direct, "省人民政府林业主管部门", "全省永久性生态公益林保护的规划、管理、监督工作"⟩
theorem rule_52ff6c746df4_6 (x : Record) :
    assess check_52ff6c746df4_6 x = .missing ↔
      x.inScope check_52ff6c746df4_6.office check_52ff6c746df4_6.matter = .yes ∧
      allocation check_52ff6c746df4_6 x = .yes ∧ x.performed check_52ff6c746df4_6.office check_52ff6c746df4_6.matter = .no :=
  missing_iff _ _
example : tests check_52ff6c746df4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第五条（节选）　省人民政府发展和改革、财政、国土资源、建设、农业、林业、价格等行政主管部门在各自的职责范围内，负责汾河中上游流域水资源管理和水环境保护的相关工作。
职责分工事项
-/
def check_e47aae4d68ce_5 : Rule := ⟨.allocated, "省人民政府发展和改革、财政、国土资源、建设、农业、林业、价格等行政主管部门", "负责汾河中上游流域水资源管理和水环境保护的相关工作"⟩
theorem rule_e47aae4d68ce_5 (x : Record) :
    assess check_e47aae4d68ce_5 x = .missing ↔
      x.inScope check_e47aae4d68ce_5.office check_e47aae4d68ce_5.matter = .yes ∧
      allocation check_e47aae4d68ce_5 x = .yes ∧ x.performed check_e47aae4d68ce_5.office check_e47aae4d68ce_5.matter = .no :=
  missing_iff _ _
example : tests check_e47aae4d68ce_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第三条（节选）　省人民政府环境保护行政主管部门负责汾河流域水污染防治工作的统一监督管理。
直接负责事项
-/
def check_65a5093646bd_3 : Rule := ⟨.direct, "省人民政府环境保护行政主管部门", "汾河流域水污染防治工作的统一监督管理"⟩
theorem rule_65a5093646bd_3 (x : Record) :
    assess check_65a5093646bd_3 x = .missing ↔
      x.inScope check_65a5093646bd_3.office check_65a5093646bd_3.matter = .yes ∧
      allocation check_65a5093646bd_3 x = .yes ∧ x.performed check_65a5093646bd_3.office check_65a5093646bd_3.matter = .no :=
  missing_iff _ _
example : tests check_65a5093646bd_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内河道的统一管理和监督工作。
直接负责事项
-/
def check_5fd285067b00_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内河道的统一管理和监督工作"⟩
theorem rule_5fd285067b00_5 (x : Record) :
    assess check_5fd285067b00_5 x = .missing ↔
      x.inScope check_5fd285067b00_5.office check_5fd285067b00_5.matter = .yes ∧
      allocation check_5fd285067b00_5 x = .yes ∧ x.performed check_5fd285067b00_5.office check_5fd285067b00_5.matter = .no :=
  missing_iff _ _
example : tests check_5fd285067b00_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省泉域水资源保护的统一指导与统筹协调。
直接负责事项
-/
def check_24e5e4512db4_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省泉域水资源保护的统一指导与统筹协调"⟩
theorem rule_24e5e4512db4_5 (x : Record) :
    assess check_24e5e4512db4_5 x = .missing ↔
      x.inScope check_24e5e4512db4_5.office check_24e5e4512db4_5.matter = .yes ∧
      allocation check_24e5e4512db4_5 x = .yes ∧ x.performed check_24e5e4512db4_5.office check_24e5e4512db4_5.matter = .no :=
  missing_iff _ _
example : tests check_24e5e4512db4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第十七条（节选）　省人民政府水行政主管部门负责全省泉域水资源的统一配置。
直接负责事项
-/
def check_24e5e4512db4_17 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省泉域水资源的统一配置"⟩
theorem rule_24e5e4512db4_17 (x : Record) :
    assess check_24e5e4512db4_17 x = .missing ↔
      x.inScope check_24e5e4512db4_17.office check_24e5e4512db4_17.matter = .yes ∧
      allocation check_24e5e4512db4_17 x = .yes ∧ x.performed check_24e5e4512db4_17.office check_24e5e4512db4_17.matter = .no :=
  missing_iff _ _
example : tests check_24e5e4512db4_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第四条（节选）　县级以上人民政府司法行政部门负责指导、监督本行政区域的法律援助工作。
直接负责事项
-/
def check_5b0efa5aada2_4 : Rule := ⟨.direct, "县级以上人民政府司法行政部门", "指导、监督本行政区域的法律援助工作"⟩
theorem rule_5b0efa5aada2_4 (x : Record) :
    assess check_5b0efa5aada2_4 x = .missing ↔
      x.inScope check_5b0efa5aada2_4.office check_5b0efa5aada2_4.matter = .yes ∧
      allocation check_5b0efa5aada2_4 x = .yes ∧ x.performed check_5b0efa5aada2_4.office check_5b0efa5aada2_4.matter = .no :=
  missing_iff _ _
example : tests check_5b0efa5aada2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第八条（节选）　设区的市国家安全机关负责本行政区域内涉及国家安全事项建设项目的许可。
直接负责事项
-/
def check_7d93b769f2d4_8 : Rule := ⟨.direct, "设区的市国家安全机关", "本行政区域内涉及国家安全事项建设项目的许可"⟩
theorem rule_7d93b769f2d4_8 (x : Record) :
    assess check_7d93b769f2d4_8 x = .missing ↔
      x.inScope check_7d93b769f2d4_8.office check_7d93b769f2d4_8.matter = .yes ∧
      allocation check_7d93b769f2d4_8 x = .yes ∧ x.performed check_7d93b769f2d4_8.office check_7d93b769f2d4_8.matter = .no :=
  missing_iff _ _
example : tests check_7d93b769f2d4_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第五条（节选）　县级以上人民政府民族事务行政主管部门负责本行政区域内清真食品的监督管理工作。
直接负责事项
-/
def check_81b35950058a_5 : Rule := ⟨.direct, "县级以上人民政府民族事务行政主管部门", "本行政区域内清真食品的监督管理工作"⟩
theorem rule_81b35950058a_5 (x : Record) :
    assess check_81b35950058a_5 x = .missing ↔
      x.inScope check_81b35950058a_5.office check_81b35950058a_5.matter = .yes ∧
      allocation check_81b35950058a_5 x = .yes ∧ x.performed check_81b35950058a_5.office check_81b35950058a_5.matter = .no :=
  missing_iff _ _
example : tests check_81b35950058a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第五条（节选）　县级以上人民政府能源主管部门负责组织、协调、指导煤炭清洁高效利用促进工作。
直接负责事项
-/
def check_0606e41092f9_5 : Rule := ⟨.direct, "县级以上人民政府能源主管部门", "组织、协调、指导煤炭清洁高效利用促进工作"⟩
theorem rule_0606e41092f9_5 (x : Record) :
    assess check_0606e41092f9_5 x = .missing ↔
      x.inScope check_0606e41092f9_5.office check_0606e41092f9_5.matter = .yes ∧
      allocation check_0606e41092f9_5 x = .yes ∧ x.performed check_0606e41092f9_5.office check_0606e41092f9_5.matter = .no :=
  missing_iff _ _
example : tests check_0606e41092f9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第四条（节选）　县级以上人民政府发展改革、自然资源、市场监督管理、消防救援等有关部门按照各自职责，做好与物业管理有关的监督管理工作。
职责分工事项
-/
def check_17b1f4937134_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、自然资源、市场监督管理、消防救援等有关部门", "做好与物业管理有关的监督管理工作"⟩
theorem rule_17b1f4937134_4 (x : Record) :
    assess check_17b1f4937134_4 x = .missing ↔
      x.inScope check_17b1f4937134_4.office check_17b1f4937134_4.matter = .yes ∧
      allocation check_17b1f4937134_4 x = .yes ∧ x.performed check_17b1f4937134_4.office check_17b1f4937134_4.matter = .no :=
  missing_iff _ _
example : tests check_17b1f4937134_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自职责范围内对生态环境保护工作实施监督管理。
职责分工事项
-/
def check_56943767deaf_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "对生态环境保护工作实施监督管理"⟩
theorem rule_56943767deaf_5 (x : Record) :
    assess check_56943767deaf_5 x = .missing ↔
      x.inScope check_56943767deaf_5.office check_56943767deaf_5.matter = .yes ∧
      allocation check_56943767deaf_5 x = .yes ∧ x.performed check_56943767deaf_5.office check_56943767deaf_5.matter = .no :=
  missing_iff _ _
example : tests check_56943767deaf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第二十条（节选）　省人民政府生态环境主管部门负责建立统一的排污权交易平台并保障运行。
直接负责事项
-/
def check_56943767deaf_20 : Rule := ⟨.direct, "省人民政府生态环境主管部门", "建立统一的排污权交易平台并保障运行"⟩
theorem rule_56943767deaf_20 (x : Record) :
    assess check_56943767deaf_20 x = .missing ↔
      x.inScope check_56943767deaf_20.office check_56943767deaf_20.matter = .yes ∧
      allocation check_56943767deaf_20 x = .yes ∧ x.performed check_56943767deaf_20.office check_56943767deaf_20.matter = .no :=
  missing_iff _ _
example : tests check_56943767deaf_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第五条（节选）　县级以上人民政府发展和改革、公安、国土资源、住房与城乡建设等行政主管部门和能源监管机构按照各自职责，做好电力设施保护的相关工作。
职责分工事项
-/
def check_4992678c1e0e_5 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、公安、国土资源、住房与城乡建设等行政主管部门和能源监管机构", "做好电力设施保护的相关工作"⟩
theorem rule_4992678c1e0e_5 (x : Record) :
    assess check_4992678c1e0e_5 x = .missing ↔
      x.inScope check_4992678c1e0e_5.office check_4992678c1e0e_5.matter = .yes ∧
      allocation check_4992678c1e0e_5 x = .yes ∧ x.performed check_4992678c1e0e_5.office check_4992678c1e0e_5.matter = .no :=
  missing_iff _ _
example : tests check_4992678c1e0e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内畜禽屠宰活动的监督管理。
直接负责事项
-/
def check_0bf1c96b9d2f_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内畜禽屠宰活动的监督管理"⟩
theorem rule_0bf1c96b9d2f_5 (x : Record) :
    assess check_0bf1c96b9d2f_5 x = .missing ↔
      x.inScope check_0bf1c96b9d2f_5.office check_0bf1c96b9d2f_5.matter = .yes ∧
      allocation check_0bf1c96b9d2f_5 x = .yes ∧ x.performed check_0bf1c96b9d2f_5.office check_0bf1c96b9d2f_5.matter = .no :=
  missing_iff _ _
example : tests check_0bf1c96b9d2f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门负责专利、商标、地理标志、商业秘密、集成电路布图设计的知识产权保护及相关工作。
直接负责事项
-/
def check_89a4654f3225_4 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "专利、商标、地理标志、商业秘密、集成电路布图设计的知识产权保护及相关工作"⟩
theorem rule_89a4654f3225_4 (x : Record) :
    assess check_89a4654f3225_4 x = .missing ↔
      x.inScope check_89a4654f3225_4.office check_89a4654f3225_4.matter = .yes ∧
      allocation check_89a4654f3225_4 x = .yes ∧ x.performed check_89a4654f3225_4.office check_89a4654f3225_4.matter = .no :=
  missing_iff _ _
example : tests check_89a4654f3225_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第六条（节选）　省、地（市）、县（市、区）地质矿产主管部门负责本行政区域内矿产资源勘查、开采的监督管理。
直接负责事项
-/
def check_d758c040305c_6 : Rule := ⟨.direct, "省、地（市）、县（市、区）地质矿产主管部门", "本行政区域内矿产资源勘查、开采的监督管理"⟩
theorem rule_d758c040305c_6 (x : Record) :
    assess check_d758c040305c_6 x = .missing ↔
      x.inScope check_d758c040305c_6.office check_d758c040305c_6.matter = .yes ∧
      allocation check_d758c040305c_6 x = .yes ∧ x.performed check_d758c040305c_6.office check_d758c040305c_6.matter = .no :=
  missing_iff _ _
example : tests check_d758c040305c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内社区居家养老服务的指导、管理和监督工作。
直接负责事项
-/
def check_c63211af4537_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内社区居家养老服务的指导、管理和监督工作"⟩
theorem rule_c63211af4537_5 (x : Record) :
    assess check_c63211af4537_5 x = .missing ↔
      x.inScope check_c63211af4537_5.office check_c63211af4537_5.matter = .yes ∧
      allocation check_c63211af4537_5 x = .yes ∧ x.performed check_c63211af4537_5.office check_c63211af4537_5.matter = .no :=
  missing_iff _ _
example : tests check_c63211af4537_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内禁牧、轮牧、休牧的监督管理工作。
直接负责事项
-/
def check_7b8bf3112d48_5 : Rule := ⟨.direct, "县级以上人民政府林业草原主管部门", "本行政区域内禁牧、轮牧、休牧的监督管理工作"⟩
theorem rule_7b8bf3112d48_5 (x : Record) :
    assess check_7b8bf3112d48_5 x = .missing ↔
      x.inScope check_7b8bf3112d48_5.office check_7b8bf3112d48_5.matter = .yes ∧
      allocation check_7b8bf3112d48_5 x = .yes ∧ x.performed check_7b8bf3112d48_5.office check_7b8bf3112d48_5.matter = .no :=
  missing_iff _ _
example : tests check_7b8bf3112d48_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第五条（节选）　县级以上人民政府科学技术行政主管部门负责本行政区域内科技创新促进工作。
直接负责事项
-/
def check_e0be0ffad8fe_5 : Rule := ⟨.direct, "县级以上人民政府科学技术行政主管部门", "本行政区域内科技创新促进工作"⟩
theorem rule_e0be0ffad8fe_5 (x : Record) :
    assess check_e0be0ffad8fe_5 x = .missing ↔
      x.inScope check_e0be0ffad8fe_5.office check_e0be0ffad8fe_5.matter = .yes ∧
      allocation check_e0be0ffad8fe_5 x = .yes ∧ x.performed check_e0be0ffad8fe_5.office check_e0be0ffad8fe_5.matter = .no :=
  missing_iff _ _
example : tests check_e0be0ffad8fe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第五条（节选）　县级以上人民政府发展改革主管部门负责统筹推进粮食仓储物流基础设施建设等工作。
直接负责事项
-/
def check_1921ee1cca1e_5 : Rule := ⟨.direct, "县级以上人民政府发展改革主管部门", "统筹推进粮食仓储物流基础设施建设等工作"⟩
theorem rule_1921ee1cca1e_5 (x : Record) :
    assess check_1921ee1cca1e_5 x = .missing ↔
      x.inScope check_1921ee1cca1e_5.office check_1921ee1cca1e_5.matter = .yes ∧
      allocation check_1921ee1cca1e_5 x = .yes ∧ x.performed check_1921ee1cca1e_5.office check_1921ee1cca1e_5.matter = .no :=
  missing_iff _ _
example : tests check_1921ee1cca1e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第七条（节选）　县级以上人民政府文物、退役军人事务行政主管部门按照各自职责，负责红色文化遗址的保护利用工作。
职责分工事项
-/
def check_22c37e5f6dd7_7 : Rule := ⟨.allocated, "县级以上人民政府文物、退役军人事务行政主管部门", "负责红色文化遗址的保护利用工作"⟩
theorem rule_22c37e5f6dd7_7 (x : Record) :
    assess check_22c37e5f6dd7_7 x = .missing ↔
      x.inScope check_22c37e5f6dd7_7.office check_22c37e5f6dd7_7.matter = .yes ∧
      allocation check_22c37e5f6dd7_7 x = .yes ∧ x.performed check_22c37e5f6dd7_7.office check_22c37e5f6dd7_7.matter = .no :=
  missing_iff _ _
example : tests check_22c37e5f6dd7_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第五条（节选）　其他有关部门按照各自职责，做好支持经济林发展的相关工作。
职责分工事项
-/
def check_9ec36233b1da_5 : Rule := ⟨.allocated, "其他有关部门", "做好支持经济林发展的相关工作"⟩
theorem rule_9ec36233b1da_5 (x : Record) :
    assess check_9ec36233b1da_5 x = .missing ↔
      x.inScope check_9ec36233b1da_5.office check_9ec36233b1da_5.matter = .yes ∧
      allocation check_9ec36233b1da_5 x = .yes ∧ x.performed check_9ec36233b1da_5.office check_9ec36233b1da_5.matter = .no :=
  missing_iff _ _
example : tests check_9ec36233b1da_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府统计机构负责依法查处本行政区域内的统计违法行为。
直接负责事项
-/
def check_53e5fc70fc1e_25 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府统计机构", "依法查处本行政区域内的统计违法行为"⟩
theorem rule_53e5fc70fc1e_25 (x : Record) :
    assess check_53e5fc70fc1e_25 x = .missing ↔
      x.inScope check_53e5fc70fc1e_25.office check_53e5fc70fc1e_25.matter = .yes ∧
      allocation check_53e5fc70fc1e_25 x = .yes ∧ x.performed check_53e5fc70fc1e_25.office check_53e5fc70fc1e_25.matter = .no :=
  missing_iff _ _
example : tests check_53e5fc70fc1e_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第四条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内绿色建筑活动的指导和监督管理。
直接负责事项
-/
def check_604cbc00275b_4 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内绿色建筑活动的指导和监督管理"⟩
theorem rule_604cbc00275b_4 (x : Record) :
    assess check_604cbc00275b_4 x = .missing ↔
      x.inScope check_604cbc00275b_4.office check_604cbc00275b_4.matter = .yes ∧
      allocation check_604cbc00275b_4 x = .yes ∧ x.performed check_604cbc00275b_4.office check_604cbc00275b_4.matter = .no :=
  missing_iff _ _
example : tests check_604cbc00275b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第六条（节选）　县级以上人民政府财政部门负责辅警经费保障工作。
直接负责事项
-/
def check_ffd170fc038b_6 : Rule := ⟨.direct, "县级以上人民政府财政部门", "辅警经费保障工作"⟩
theorem rule_ffd170fc038b_6 (x : Record) :
    assess check_ffd170fc038b_6 x = .missing ↔
      x.inScope check_ffd170fc038b_6.office check_ffd170fc038b_6.matter = .yes ∧
      allocation check_ffd170fc038b_6 x = .yes ∧ x.performed check_ffd170fc038b_6.office check_ffd170fc038b_6.matter = .no :=
  missing_iff _ _
example : tests check_ffd170fc038b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第五条（节选）　省通信管理部门及其所属管理机构负责全省通信设施的规划、建设与保护的监督管理和组织协调工作。
直接负责事项
-/
def check_c877cf91a0ca_5 : Rule := ⟨.direct, "省通信管理部门及其所属管理机构", "全省通信设施的规划、建设与保护的监督管理和组织协调工作"⟩
theorem rule_c877cf91a0ca_5 (x : Record) :
    assess check_c877cf91a0ca_5 x = .missing ↔
      x.inScope check_c877cf91a0ca_5.office check_c877cf91a0ca_5.matter = .yes ∧
      allocation check_c877cf91a0ca_5 x = .yes ∧ x.performed check_c877cf91a0ca_5.office check_c877cf91a0ca_5.matter = .no :=
  missing_iff _ _
example : tests check_c877cf91a0ca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第四条（节选）　省邮政管理机构负责本省行政区域内邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_0a109722ec7b_4 : Rule := ⟨.direct, "省邮政管理机构", "本省行政区域内邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_0a109722ec7b_4 (x : Record) :
    assess check_0a109722ec7b_4 x = .missing ↔
      x.inScope check_0a109722ec7b_4.office check_0a109722ec7b_4.matter = .yes ∧
      allocation check_0a109722ec7b_4 x = .yes ∧ x.performed check_0a109722ec7b_4.office check_0a109722ec7b_4.matter = .no :=
  missing_iff _ _
example : tests check_0a109722ec7b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第四条（节选）　县级以上人民政府的地震工作主管部门负责管理本行政区域内的防震减灾工作。
直接负责事项
-/
def check_b45f786b6136_4 : Rule := ⟨.direct, "县级以上人民政府的地震工作主管部门", "管理本行政区域内的防震减灾工作"⟩
theorem rule_b45f786b6136_4 (x : Record) :
    assess check_b45f786b6136_4 x = .missing ↔
      x.inScope check_b45f786b6136_4.office check_b45f786b6136_4.matter = .yes ∧
      allocation check_b45f786b6136_4 x = .yes ∧ x.performed check_b45f786b6136_4.office check_b45f786b6136_4.matter = .no :=
  missing_iff _ _
example : tests check_b45f786b6136_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第五条（节选）　同级检察机关负责日常工作。
直接负责事项
-/
def check_cbf45a24c78a_5 : Rule := ⟨.direct, "同级检察机关", "日常工作"⟩
theorem rule_cbf45a24c78a_5 (x : Record) :
    assess check_cbf45a24c78a_5 x = .missing ↔
      x.inScope check_cbf45a24c78a_5.office check_cbf45a24c78a_5.matter = .yes ∧
      allocation check_cbf45a24c78a_5 x = .yes ∧ x.performed check_cbf45a24c78a_5.office check_cbf45a24c78a_5.matter = .no :=
  missing_iff _ _
example : tests check_cbf45a24c78a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第七条（节选）　县级以上人民政府市场监督管理部门负责本行政区域的食品小作坊、小经营店和小摊点的食品安全监督管理工作。
直接负责事项
-/
def check_e87f9fb5337d_7 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "本行政区域的食品小作坊、小经营店和小摊点的食品安全监督管理工作"⟩
theorem rule_e87f9fb5337d_7 (x : Record) :
    assess check_e87f9fb5337d_7 x = .missing ↔
      x.inScope check_e87f9fb5337d_7.office check_e87f9fb5337d_7.matter = .yes ∧
      allocation check_e87f9fb5337d_7 x = .yes ∧ x.performed check_e87f9fb5337d_7.office check_e87f9fb5337d_7.matter = .no :=
  missing_iff _ _
example : tests check_e87f9fb5337d_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
