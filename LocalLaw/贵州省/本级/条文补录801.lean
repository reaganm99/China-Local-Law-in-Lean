import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第五条（节选）　省人民政府中医药主管部门负责全省的中医药管理工作。
直接负责事项
-/
def check_4702428dd60a_5 : Rule := ⟨.direct, "省人民政府中医药主管部门", "全省的中医药管理工作"⟩
theorem rule_4702428dd60a_5 (x : Record) :
    assess check_4702428dd60a_5 x = .missing ↔
      x.inScope check_4702428dd60a_5.office check_4702428dd60a_5.matter = .yes ∧
      allocation check_4702428dd60a_5 x = .yes ∧ x.performed check_4702428dd60a_5.office check_4702428dd60a_5.matter = .no :=
  missing_iff _ _
example : tests check_4702428dd60a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第三条（节选）　县级以上人民政府有关部门在各自职责范围内负责中小企业促进工作。
职责分工事项
-/
def check_65b7053ef4fc_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责中小企业促进工作"⟩
theorem rule_65b7053ef4fc_3 (x : Record) :
    assess check_65b7053ef4fc_3 x = .missing ↔
      x.inScope check_65b7053ef4fc_3.office check_65b7053ef4fc_3.matter = .yes ∧
      allocation check_65b7053ef4fc_3 x = .yes ∧ x.performed check_65b7053ef4fc_3.office check_65b7053ef4fc_3.matter = .no :=
  missing_iff _ _
example : tests check_65b7053ef4fc_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第五条（节选）　其他有关部门在各自的职责范围内负责义务教育实施中的相关工作。
职责分工事项
-/
def check_a3325c4dc336_5 : Rule := ⟨.allocated, "其他有关部门", "负责义务教育实施中的相关工作"⟩
theorem rule_a3325c4dc336_5 (x : Record) :
    assess check_a3325c4dc336_5 x = .missing ↔
      x.inScope check_a3325c4dc336_5.office check_a3325c4dc336_5.matter = .yes ∧
      allocation check_a3325c4dc336_5 x = .yes ∧ x.performed check_a3325c4dc336_5.office check_a3325c4dc336_5.matter = .no :=
  missing_iff _ _
example : tests check_a3325c4dc336_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_3d4c7a530326_6 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_3d4c7a530326_6 (x : Record) :
    assess check_3d4c7a530326_6 x = .missing ↔
      x.inScope check_3d4c7a530326_6.office check_3d4c7a530326_6.matter = .yes ∧
      allocation check_3d4c7a530326_6 x = .yes ∧ x.performed check_3d4c7a530326_6.office check_3d4c7a530326_6.matter = .no :=
  missing_iff _ _
example : tests check_3d4c7a530326_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第五条（节选）　县级以上人民政府其他相关部门按照各自职责，共同做好交通建设工程质量安全监督的相关工作。
职责分工事项
-/
def check_847767d81c15_5 : Rule := ⟨.allocated, "县级以上人民政府其他相关部门", "共同做好交通建设工程质量安全监督的相关工作"⟩
theorem rule_847767d81c15_5 (x : Record) :
    assess check_847767d81c15_5 x = .missing ↔
      x.inScope check_847767d81c15_5.office check_847767d81c15_5.matter = .yes ∧
      allocation check_847767d81c15_5 x = .yes ∧ x.performed check_847767d81c15_5.office check_847767d81c15_5.matter = .no :=
  missing_iff _ _
example : tests check_847767d81c15_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第五十三条（节选）　省交通建设工程质量监督机构负责全省高速公路、国道、省道和重点水运建设工程的质量安全监督工作；
直接负责事项
-/
def check_847767d81c15_53 : Rule := ⟨.direct, "省交通建设工程质量监督机构", "全省高速公路、国道、省道和重点水运建设工程的质量安全监督工作"⟩
theorem rule_847767d81c15_53 (x : Record) :
    assess check_847767d81c15_53 x = .missing ↔
      x.inScope check_847767d81c15_53.office check_847767d81c15_53.matter = .yes ∧
      allocation check_847767d81c15_53 x = .yes ∧ x.performed check_847767d81c15_53.office check_847767d81c15_53.matter = .no :=
  missing_iff _ _
example : tests check_847767d81c15_53 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第三条（节选）　省交通运输综合行政执法机构负责职责范围内的交通运输综合行政执法工作。
直接负责事项
-/
def check_b9bc408a4d77_3 : Rule := ⟨.direct, "省交通运输综合行政执法机构", "职责范围内的交通运输综合行政执法工作"⟩
theorem rule_b9bc408a4d77_3 (x : Record) :
    assess check_b9bc408a4d77_3 x = .missing ↔
      x.inScope check_b9bc408a4d77_3.office check_b9bc408a4d77_3.matter = .yes ∧
      allocation check_b9bc408a4d77_3 x = .yes ∧ x.performed check_b9bc408a4d77_3.office check_b9bc408a4d77_3.matter = .no :=
  missing_iff _ _
example : tests check_b9bc408a4d77_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第七条（节选）　行业、企业主管部门负责本行业、本部门内的产品质量监督工作。
直接负责事项
-/
def check_aa7ebbb6ff91_7 : Rule := ⟨.direct, "行业、企业主管部门", "本行业、本部门内的产品质量监督工作"⟩
theorem rule_aa7ebbb6ff91_7 (x : Record) :
    assess check_aa7ebbb6ff91_7 x = .missing ↔
      x.inScope check_aa7ebbb6ff91_7.office check_aa7ebbb6ff91_7.matter = .yes ∧
      allocation check_aa7ebbb6ff91_7 x = .yes ∧ x.performed check_aa7ebbb6ff91_7.office check_aa7ebbb6ff91_7.matter = .no :=
  missing_iff _ _
example : tests check_aa7ebbb6ff91_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障行政部门负责本行政区域内人力资源市场的监督管理工作。
直接负责事项
-/
def check_2b19ec6605ac_6 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障行政部门", "本行政区域内人力资源市场的监督管理工作"⟩
theorem rule_2b19ec6605ac_6 (x : Record) :
    assess check_2b19ec6605ac_6 x = .missing ↔
      x.inScope check_2b19ec6605ac_6.office check_2b19ec6605ac_6.matter = .yes ∧
      allocation check_2b19ec6605ac_6 x = .yes ∧ x.performed check_2b19ec6605ac_6.office check_2b19ec6605ac_6.matter = .no :=
  missing_iff _ _
example : tests check_2b19ec6605ac_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第七条（节选）　县级以上气象主管机构负责本行政区域内人工影响天气工作的组织实施和指导管理。
直接负责事项
-/
def check_ee558237ce8d_7 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内人工影响天气工作的组织实施和指导管理"⟩
theorem rule_ee558237ce8d_7 (x : Record) :
    assess check_ee558237ce8d_7 x = .missing ↔
      x.inScope check_ee558237ce8d_7.office check_ee558237ce8d_7.matter = .yes ∧
      allocation check_ee558237ce8d_7 x = .yes ∧ x.performed check_ee558237ce8d_7.office check_ee558237ce8d_7.matter = .no :=
  missing_iff _ _
example : tests check_ee558237ce8d_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十八条（节选）　省人民代表大会议案审查委员会负责议案的审查,并提出处理意见的报告。
直接负责事项
-/
def check_50fde4d989b9_18 : Rule := ⟨.direct, "省人民代表大会议案审查委员会", "议案的审查,并提出处理意见的报告"⟩
theorem rule_50fde4d989b9_18 (x : Record) :
    assess check_50fde4d989b9_18 x = .missing ↔
      x.inScope check_50fde4d989b9_18.office check_50fde4d989b9_18.matter = .yes ∧
      allocation check_50fde4d989b9_18 x = .yes ∧ x.performed check_50fde4d989b9_18.office check_50fde4d989b9_18.matter = .no :=
  missing_iff _ _
example : tests check_50fde4d989b9_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第七条（节选）　县级以上人民政府司法行政部门负责指导本行政区域内的人民调解工作。
直接负责事项
-/
def check_b073536c1d8f_7 : Rule := ⟨.direct, "县级以上人民政府司法行政部门", "指导本行政区域内的人民调解工作"⟩
theorem rule_b073536c1d8f_7 (x : Record) :
    assess check_b073536c1d8f_7 x = .missing ↔
      x.inScope check_b073536c1d8f_7.office check_b073536c1d8f_7.matter = .yes ∧
      allocation check_b073536c1d8f_7 x = .yes ∧ x.performed check_b073536c1d8f_7.office check_b073536c1d8f_7.matter = .no :=
  missing_iff _ _
example : tests check_b073536c1d8f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第三条（节选）　县级以上人民政府价格主管部门负责本行政区域内的价格工作。
直接负责事项
-/
def check_8eee5ecba6a4_3 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内的价格工作"⟩
theorem rule_8eee5ecba6a4_3 (x : Record) :
    assess check_8eee5ecba6a4_3 x = .missing ↔
      x.inScope check_8eee5ecba6a4_3.office check_8eee5ecba6a4_3.matter = .yes ∧
      allocation check_8eee5ecba6a4_3 x = .yes ∧ x.performed check_8eee5ecba6a4_3.office check_8eee5ecba6a4_3.matter = .no :=
  missing_iff _ _
example : tests check_8eee5ecba6a4_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第七条（节选）　县级以上人民政府人力资源和社会保障行政部门负责指导、协调和监督工资集体协商工作。
直接负责事项
-/
def check_4b1ba96c0783_7 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障行政部门", "指导、协调和监督工资集体协商工作"⟩
theorem rule_4b1ba96c0783_7 (x : Record) :
    assess check_4b1ba96c0783_7 x = .missing ↔
      x.inScope check_4b1ba96c0783_7.office check_4b1ba96c0783_7.matter = .yes ∧
      allocation check_4b1ba96c0783_7 x = .yes ∧ x.performed check_4b1ba96c0783_7.office check_4b1ba96c0783_7.matter = .no :=
  missing_iff _ _
example : tests check_4b1ba96c0783_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第七条（节选）　县级以上人民政府劳动和社会保障行政部门负责集体合同的审查、管理和监督检查。
直接负责事项
-/
def check_6b718a41a3f5_7 : Rule := ⟨.direct, "县级以上人民政府劳动和社会保障行政部门", "集体合同的审查、管理和监督检查"⟩
theorem rule_6b718a41a3f5_7 (x : Record) :
    assess check_6b718a41a3f5_7 x = .missing ↔
      x.inScope check_6b718a41a3f5_7.office check_6b718a41a3f5_7.matter = .yes ∧
      allocation check_6b718a41a3f5_7 x = .yes ∧ x.performed check_6b718a41a3f5_7.office check_6b718a41a3f5_7.matter = .no :=
  missing_iff _ _
example : tests check_6b718a41a3f5_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第六条（节选）　省人民政府民族工作主管部门及其他有关部门负责落实优秀民族文化传承发展促进工作协调机制的决策。
直接负责事项
-/
def check_e4d9db9a20ae_6 : Rule := ⟨.direct, "省人民政府民族工作主管部门及其他有关部门", "落实优秀民族文化传承发展促进工作协调机制的决策"⟩
theorem rule_e4d9db9a20ae_6 (x : Record) :
    assess check_e4d9db9a20ae_6 x = .missing ↔
      x.inScope check_e4d9db9a20ae_6.office check_e4d9db9a20ae_6.matter = .yes ∧
      allocation check_e4d9db9a20ae_6 x = .yes ∧ x.performed check_e4d9db9a20ae_6.office check_e4d9db9a20ae_6.matter = .no :=
  missing_iff _ _
example : tests check_e4d9db9a20ae_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四条（节选）　县级以上人民政府住房和城乡建设行政主管部门负责传统村落保护和发展工作。
直接负责事项
-/
def check_bc7c48a1e45f_4 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设行政主管部门", "传统村落保护和发展工作"⟩
theorem rule_bc7c48a1e45f_4 (x : Record) :
    assess check_bc7c48a1e45f_4 x = .missing ↔
      x.inScope check_bc7c48a1e45f_4.office check_bc7c48a1e45f_4.matter = .yes ∧
      allocation check_bc7c48a1e45f_4 x = .yes ∧ x.performed check_bc7c48a1e45f_4.office check_bc7c48a1e45f_4.matter = .no :=
  missing_iff _ _
example : tests check_bc7c48a1e45f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第四条（节选）　卫生健康部门负责将运动健身纳入健康教育、疾病预防、健康管理等工作。
直接负责事项
-/
def check_c455b91e5b79_4 : Rule := ⟨.direct, "卫生健康部门", "将运动健身纳入健康教育、疾病预防、健康管理等工作"⟩
theorem rule_c455b91e5b79_4 (x : Record) :
    assess check_c455b91e5b79_4 x = .missing ↔
      x.inScope check_c455b91e5b79_4.office check_c455b91e5b79_4.matter = .yes ∧
      allocation check_c455b91e5b79_4 x = .yes ∧ x.performed check_c455b91e5b79_4.office check_c455b91e5b79_4.matter = .no :=
  missing_iff _ _
example : tests check_c455b91e5b79_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第五条（节选）　县级以上人民政府民族宗教事务部门负责本行政区域内民族团结进步的具体工作。
直接负责事项
-/
def check_35fdb7b54d77_5 : Rule := ⟨.direct, "县级以上人民政府民族宗教事务部门", "本行政区域内民族团结进步的具体工作"⟩
theorem rule_35fdb7b54d77_5 (x : Record) :
    assess check_35fdb7b54d77_5 x = .missing ↔
      x.inScope check_35fdb7b54d77_5.office check_35fdb7b54d77_5.matter = .yes ∧
      allocation check_35fdb7b54d77_5 x = .yes ∧ x.performed check_35fdb7b54d77_5.office check_35fdb7b54d77_5.matter = .no :=
  missing_iff _ _
example : tests check_35fdb7b54d77_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第五条（节选）　县级以上人民政府科学技术主管部门负责促进科技成果转化工作。
直接负责事项
-/
def check_cbe903034ad2_5 : Rule := ⟨.direct, "县级以上人民政府科学技术主管部门", "促进科技成果转化工作"⟩
theorem rule_cbe903034ad2_5 (x : Record) :
    assess check_cbe903034ad2_5 x = .missing ↔
      x.inScope check_cbe903034ad2_5.office check_cbe903034ad2_5.matter = .yes ∧
      allocation check_cbe903034ad2_5 x = .yes ∧ x.performed check_cbe903034ad2_5.office check_cbe903034ad2_5.matter = .no :=
  missing_iff _ _
example : tests check_cbe903034ad2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第四条（节选）　省人民政府卫生行政部门负责全省保健用品卫生监督管理、保健用品卫生许可证的审批工作。
直接负责事项
-/
def check_a61d605622df_4 : Rule := ⟨.direct, "省人民政府卫生行政部门", "全省保健用品卫生监督管理、保健用品卫生许可证的审批工作"⟩
theorem rule_a61d605622df_4 (x : Record) :
    assess check_a61d605622df_4 x = .missing ↔
      x.inScope check_a61d605622df_4.office check_a61d605622df_4.matter = .yes ∧
      allocation check_a61d605622df_4 x = .yes ∧ x.performed check_a61d605622df_4.office check_a61d605622df_4.matter = .no :=
  missing_iff _ _
example : tests check_a61d605622df_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第五条（节选）　县级以上人民政府信息化行政主管部门负责本行政区域内信息化发展的统一规划、组织协调和监督管理工作。
直接负责事项
-/
def check_ad01ba2e01b0_5 : Rule := ⟨.direct, "县级以上人民政府信息化行政主管部门", "本行政区域内信息化发展的统一规划、组织协调和监督管理工作"⟩
theorem rule_ad01ba2e01b0_5 (x : Record) :
    assess check_ad01ba2e01b0_5 x = .missing ↔
      x.inScope check_ad01ba2e01b0_5.office check_ad01ba2e01b0_5.matter = .yes ∧
      allocation check_ad01ba2e01b0_5 x = .yes ∧ x.performed check_ad01ba2e01b0_5.office check_ad01ba2e01b0_5.matter = .no :=
  missing_iff _ _
example : tests check_ad01ba2e01b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第四条（节选）　县级以上人民政府负责统筹规划、指导协调全民阅读促进工作。
直接负责事项
-/
def check_7fc973665ef2_4 : Rule := ⟨.direct, "县级以上人民政府", "统筹规划、指导协调全民阅读促进工作"⟩
theorem rule_7fc973665ef2_4 (x : Record) :
    assess check_7fc973665ef2_4 x = .missing ↔
      x.inScope check_7fc973665ef2_4.office check_7fc973665ef2_4.matter = .yes ∧
      allocation check_7fc973665ef2_4 x = .yes ∧ x.performed check_7fc973665ef2_4.office check_7fc973665ef2_4.matter = .no :=
  missing_iff _ _
example : tests check_7fc973665ef2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第五条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_3b1abaed1961_5 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_3b1abaed1961_5 (x : Record) :
    assess check_3b1abaed1961_5 x = .missing ↔
      x.inScope check_3b1abaed1961_5.office check_3b1abaed1961_5.matter = .yes ∧
      allocation check_3b1abaed1961_5 x = .yes ∧ x.performed check_3b1abaed1961_5.office check_3b1abaed1961_5.matter = .no :=
  missing_iff _ _
example : tests check_3b1abaed1961_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第七条（节选）　县级以上人民政府公安机关负责本行政区域内辅警招聘、使用、管理和监督等工作。
直接负责事项
-/
def check_0eed7c43ff5b_7 : Rule := ⟨.direct, "县级以上人民政府公安机关", "本行政区域内辅警招聘、使用、管理和监督等工作"⟩
theorem rule_0eed7c43ff5b_7 (x : Record) :
    assess check_0eed7c43ff5b_7 x = .missing ↔
      x.inScope check_0eed7c43ff5b_7.office check_0eed7c43ff5b_7.matter = .yes ∧
      allocation check_0eed7c43ff5b_7 x = .yes ∧ x.performed check_0eed7c43ff5b_7.office check_0eed7c43ff5b_7.matter = .no :=
  missing_iff _ _
example : tests check_0eed7c43ff5b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十四条（节选）　公路超限运输管理实行政府负责、交通协调、部门协作、区域联动、责任倒查的工作机制。
直接负责事项
-/
def check_fe13ece2359a_34 : Rule := ⟨.direct, "公路超限运输管理实行政府", "、交通协调、部门协作、区域联动、责任倒查的工作机制"⟩
theorem rule_fe13ece2359a_34 (x : Record) :
    assess check_fe13ece2359a_34 x = .missing ↔
      x.inScope check_fe13ece2359a_34.office check_fe13ece2359a_34.matter = .yes ∧
      allocation check_fe13ece2359a_34 x = .yes ∧ x.performed check_fe13ece2359a_34.office check_fe13ece2359a_34.matter = .no :=
  missing_iff _ _
example : tests check_fe13ece2359a_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第四条（节选）　省人民政府民政部门和市州人民政府负责落实养老服务协调机制的决策。
直接负责事项
-/
def check_452161a4cf5b_4 : Rule := ⟨.direct, "省人民政府民政部门和市州人民政府", "落实养老服务协调机制的决策"⟩
theorem rule_452161a4cf5b_4 (x : Record) :
    assess check_452161a4cf5b_4 x = .missing ↔
      x.inScope check_452161a4cf5b_4.office check_452161a4cf5b_4.matter = .yes ∧
      allocation check_452161a4cf5b_4 x = .yes ∧ x.performed check_452161a4cf5b_4.office check_452161a4cf5b_4.matter = .no :=
  missing_iff _ _
example : tests check_452161a4cf5b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第六条（节选）　县级以上人民政府卫生健康部门负责推进本行政区域内的老年健康服务体系建设和医养结合工作。
直接负责事项
-/
def check_452161a4cf5b_6 : Rule := ⟨.direct, "县级以上人民政府卫生健康部门", "推进本行政区域内的老年健康服务体系建设和医养结合工作"⟩
theorem rule_452161a4cf5b_6 (x : Record) :
    assess check_452161a4cf5b_6 x = .missing ↔
      x.inScope check_452161a4cf5b_6.office check_452161a4cf5b_6.matter = .yes ∧
      allocation check_452161a4cf5b_6 x = .yes ∧ x.performed check_452161a4cf5b_6.office check_452161a4cf5b_6.matter = .no :=
  missing_iff _ _
example : tests check_452161a4cf5b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第五条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内农业机械管理工作。
直接负责事项
-/
def check_ab3ae86e2ad9_5 : Rule := ⟨.direct, "县级以上人民政府农业机械化主管部门", "本行政区域内农业机械管理工作"⟩
theorem rule_ab3ae86e2ad9_5 (x : Record) :
    assess check_ab3ae86e2ad9_5 x = .missing ↔
      x.inScope check_ab3ae86e2ad9_5.office check_ab3ae86e2ad9_5.matter = .yes ∧
      allocation check_ab3ae86e2ad9_5 x = .yes ∧ x.performed check_ab3ae86e2ad9_5.office check_ab3ae86e2ad9_5.matter = .no :=
  missing_iff _ _
example : tests check_ab3ae86e2ad9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十条（节选）　县级以上人民政府市场监管部门负责对农业机械产品质量进行监督。
直接负责事项
-/
def check_ab3ae86e2ad9_20 : Rule := ⟨.direct, "县级以上人民政府市场监管部门", "对农业机械产品质量进行监督"⟩
theorem rule_ab3ae86e2ad9_20 (x : Record) :
    assess check_ab3ae86e2ad9_20 x = .missing ↔
      x.inScope check_ab3ae86e2ad9_20.office check_ab3ae86e2ad9_20.matter = .yes ∧
      allocation check_ab3ae86e2ad9_20 x = .yes ∧ x.performed check_ab3ae86e2ad9_20.office check_ab3ae86e2ad9_20.matter = .no :=
  missing_iff _ _
example : tests check_ab3ae86e2ad9_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责农村供水的监督管理工作。
直接负责事项
-/
def check_3d1bfafba0a0_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "农村供水的监督管理工作"⟩
theorem rule_3d1bfafba0a0_5 (x : Record) :
    assess check_3d1bfafba0a0_5 x = .missing ↔
      x.inScope check_3d1bfafba0a0_5.office check_3d1bfafba0a0_5.matter = .yes ∧
      allocation check_3d1bfafba0a0_5 x = .yes ∧ x.performed check_3d1bfafba0a0_5.office check_3d1bfafba0a0_5.matter = .no :=
  missing_iff _ _
example : tests check_3d1bfafba0a0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第四条（节选）　县级以上人民政府农业行政部门负责对本行政区域内集体经济组织的集体资产管理工作的指导、监督和服务。
直接负责事项
-/
def check_32375b969118_4 : Rule := ⟨.direct, "县级以上人民政府农业行政部门", "对本行政区域内集体经济组织的集体资产管理工作的指导、监督和服务"⟩
theorem rule_32375b969118_4 (x : Record) :
    assess check_32375b969118_4 x = .missing ↔
      x.inScope check_32375b969118_4.office check_32375b969118_4.matter = .yes ∧
      allocation check_32375b969118_4 x = .yes ∧ x.performed check_32375b969118_4.office check_32375b969118_4.matter = .no :=
  missing_iff _ _
example : tests check_32375b969118_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十九条（节选）　相关行政主管部门应当按照各自职责，做好华侨投资兴业服务和保障工作。
职责分工事项
-/
def check_4e438a91b81e_19 : Rule := ⟨.allocated, "相关行政主管部门", "做好华侨投资兴业服务和保障工作"⟩
theorem rule_4e438a91b81e_19 (x : Record) :
    assess check_4e438a91b81e_19 x = .missing ↔
      x.inScope check_4e438a91b81e_19.office check_4e438a91b81e_19.matter = .yes ∧
      allocation check_4e438a91b81e_19 x = .yes ∧ x.performed check_4e438a91b81e_19.office check_4e438a91b81e_19.matter = .no :=
  missing_iff _ _
example : tests check_4e438a91b81e_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第六条（节选）　县级以上人民政府有关部门在各自职责范围内做好古树名木大树保护的相关工作。
职责分工事项
-/
def check_e79eae5b1b8a_6 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好古树名木大树保护的相关工作"⟩
theorem rule_e79eae5b1b8a_6 (x : Record) :
    assess check_e79eae5b1b8a_6 x = .missing ↔
      x.inScope check_e79eae5b1b8a_6.office check_e79eae5b1b8a_6.matter = .yes ∧
      allocation check_e79eae5b1b8a_6 x = .yes ∧ x.performed check_e79eae5b1b8a_6.office check_e79eae5b1b8a_6.matter = .no :=
  missing_iff _ _
example : tests check_e79eae5b1b8a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第六条（节选）　省人民政府司法行政部门负责全省司法鉴定人、司法鉴定机构的登记管理以及对司法鉴定活动的指导和监督；
直接负责事项
-/
def check_7c4598d5db53_6 : Rule := ⟨.direct, "省人民政府司法行政部门", "全省司法鉴定人、司法鉴定机构的登记管理以及对司法鉴定活动的指导和监督"⟩
theorem rule_7c4598d5db53_6 (x : Record) :
    assess check_7c4598d5db53_6 x = .missing ↔
      x.inScope check_7c4598d5db53_6.office check_7c4598d5db53_6.matter = .yes ∧
      allocation check_7c4598d5db53_6 x = .yes ∧ x.performed check_7c4598d5db53_6.office check_7c4598d5db53_6.matter = .no :=
  missing_iff _ _
example : tests check_7c4598d5db53_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第六条（节选）　公安、住房和城乡建设、交通运输、文化、铁路、民航等主管部门根据各自职责，对噪声污染防治实施监督管理。
职责分工事项
-/
def check_b581e6e7ef0b_6 : Rule := ⟨.allocated, "公安、住房和城乡建设、交通运输、文化、铁路、民航等主管部门", "对噪声污染防治实施监督管理"⟩
theorem rule_b581e6e7ef0b_6 (x : Record) :
    assess check_b581e6e7ef0b_6 x = .missing ↔
      x.inScope check_b581e6e7ef0b_6.office check_b581e6e7ef0b_6.matter = .yes ∧
      allocation check_b581e6e7ef0b_6 x = .yes ∧ x.performed check_b581e6e7ef0b_6.office check_b581e6e7ef0b_6.matter = .no :=
  missing_iff _ _
example : tests check_b581e6e7ef0b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第六条（节选）　省人民政府语言文字工作部门负责全省国家通用语言文字工作的管理和监督。
直接负责事项
-/
def check_16e2b46b2076_6 : Rule := ⟨.direct, "省人民政府语言文字工作部门", "全省国家通用语言文字工作的管理和监督"⟩
theorem rule_16e2b46b2076_6 (x : Record) :
    assess check_16e2b46b2076_6 x = .missing ↔
      x.inScope check_16e2b46b2076_6.office check_16e2b46b2076_6.matter = .yes ∧
      allocation check_16e2b46b2076_6 x = .yes ∧ x.performed check_16e2b46b2076_6.office check_16e2b46b2076_6.matter = .no :=
  missing_iff _ _
example : tests check_16e2b46b2076_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第六条（节选）　省人民政府林业主管部门负责全省国有林场的监督管理工作。
直接负责事项
-/
def check_d2f6205bd09d_6 : Rule := ⟨.direct, "省人民政府林业主管部门", "全省国有林场的监督管理工作"⟩
theorem rule_d2f6205bd09d_6 (x : Record) :
    assess check_d2f6205bd09d_6 x = .missing ↔
      x.inScope check_d2f6205bd09d_6.office check_d2f6205bd09d_6.matter = .yes ∧
      allocation check_d2f6205bd09d_6 x = .yes ∧ x.performed check_d2f6205bd09d_6.office check_d2f6205bd09d_6.matter = .no :=
  missing_iff _ _
example : tests check_d2f6205bd09d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第四条（节选）　县级以上人民政府国土资源行政主管部门负责本行政区域内土地整治的管理和监督检查工作。
直接负责事项
-/
def check_02ae5f3ccc9d_4 : Rule := ⟨.direct, "县级以上人民政府国土资源行政主管部门", "本行政区域内土地整治的管理和监督检查工作"⟩
theorem rule_02ae5f3ccc9d_4 (x : Record) :
    assess check_02ae5f3ccc9d_4 x = .missing ↔
      x.inScope check_02ae5f3ccc9d_4.office check_02ae5f3ccc9d_4.matter = .yes ∧
      allocation check_02ae5f3ccc9d_4 x = .yes ∧ x.performed check_02ae5f3ccc9d_4.office check_02ae5f3ccc9d_4.matter = .no :=
  missing_iff _ _
example : tests check_02ae5f3ccc9d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十一条（节选）　县级人民政府负责组织乡、镇人民政府及农业、水利、林业等部门进行土地整治项目的申报。
直接负责事项
-/
def check_02ae5f3ccc9d_11 : Rule := ⟨.direct, "县级人民政府", "组织乡、镇人民政府及农业、水利、林业等部门进行土地整治项目的申报"⟩
theorem rule_02ae5f3ccc9d_11 (x : Record) :
    assess check_02ae5f3ccc9d_11 x = .missing ↔
      x.inScope check_02ae5f3ccc9d_11.office check_02ae5f3ccc9d_11.matter = .yes ∧
      allocation check_02ae5f3ccc9d_11 x = .yes ∧ x.performed check_02ae5f3ccc9d_11.office check_02ae5f3ccc9d_11.matter = .no :=
  missing_iff _ _
example : tests check_02ae5f3ccc9d_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四条（节选）　县级以上人民政府发展改革、教育、工业和信息化、民政、生态环境、住房城乡建设、交通运输、水利、文化和旅游、能源、统计等部门按照各自职责做好土地管理的相关工作。
职责分工事项
-/
def check_8fb18be3bb51_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、工业和信息化、民政、生态环境、住房城乡建设、交通运输、水利、文化和旅游、能源、统计等部门", "做好土地管理的相关工作"⟩
theorem rule_8fb18be3bb51_4 (x : Record) :
    assess check_8fb18be3bb51_4 x = .missing ↔
      x.inScope check_8fb18be3bb51_4.office check_8fb18be3bb51_4.matter = .yes ∧
      allocation check_8fb18be3bb51_4 x = .yes ∧ x.performed check_8fb18be3bb51_4.office check_8fb18be3bb51_4.matter = .no :=
  missing_iff _ _
example : tests check_8fb18be3bb51_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第六条（节选）　县级以上人民政府国土资源行政主管部门负责本行政区域内地质环境的监督管理工作。
直接负责事项
-/
def check_fcf593e694bf_6 : Rule := ⟨.direct, "县级以上人民政府国土资源行政主管部门", "本行政区域内地质环境的监督管理工作"⟩
theorem rule_fcf593e694bf_6 (x : Record) :
    assess check_fcf593e694bf_6 x = .missing ↔
      x.inScope check_fcf593e694bf_6.office check_fcf593e694bf_6.matter = .yes ∧
      allocation check_fcf593e694bf_6 x = .yes ∧ x.performed check_fcf593e694bf_6.office check_fcf593e694bf_6.matter = .no :=
  missing_iff _ _
example : tests check_fcf593e694bf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十八条（节选）　县级以上人民政府国土资源行政主管部门负责本行政区域内古生物化石的保护和监督管理。
直接负责事项
-/
def check_fcf593e694bf_28 : Rule := ⟨.direct, "县级以上人民政府国土资源行政主管部门", "本行政区域内古生物化石的保护和监督管理"⟩
theorem rule_fcf593e694bf_28 (x : Record) :
    assess check_fcf593e694bf_28 x = .missing ↔
      x.inScope check_fcf593e694bf_28.office check_fcf593e694bf_28.matter = .yes ∧
      allocation check_fcf593e694bf_28 x = .yes ∧ x.performed check_fcf593e694bf_28.office check_fcf593e694bf_28.matter = .no :=
  missing_iff _ _
example : tests check_fcf593e694bf_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第四条（节选）　省人民政府交通运输主管部门负责指导、监督全省城市公共交通管理工作；
直接负责事项
-/
def check_92abd2f60118_4 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "指导、监督全省城市公共交通管理工作"⟩
theorem rule_92abd2f60118_4 (x : Record) :
    assess check_92abd2f60118_4 x = .missing ↔
      x.inScope check_92abd2f60118_4.office check_92abd2f60118_4.matter = .yes ∧
      allocation check_92abd2f60118_4 x = .yes ∧ x.performed check_92abd2f60118_4.office check_92abd2f60118_4.matter = .no :=
  missing_iff _ _
example : tests check_92abd2f60118_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四条（节选）　省人民政府住房和城乡建设行政主管部门负责全省房地产开发经营的监督管理工作。
直接负责事项
-/
def check_ccc6e08697fc_4 : Rule := ⟨.direct, "省人民政府住房和城乡建设行政主管部门", "全省房地产开发经营的监督管理工作"⟩
theorem rule_ccc6e08697fc_4 (x : Record) :
    assess check_ccc6e08697fc_4 x = .missing ↔
      x.inScope check_ccc6e08697fc_4.office check_ccc6e08697fc_4.matter = .yes ∧
      allocation check_ccc6e08697fc_4 x = .yes ∧ x.performed check_ccc6e08697fc_4.office check_ccc6e08697fc_4.matter = .no :=
  missing_iff _ _
example : tests check_ccc6e08697fc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责本省城镇燃气管理工作。
直接负责事项
-/
def check_fd9490a6d090_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "本省城镇燃气管理工作"⟩
theorem rule_fd9490a6d090_5 (x : Record) :
    assess check_fd9490a6d090_5 x = .missing ↔
      x.inScope check_fd9490a6d090_5.office check_fd9490a6d090_5.matter = .yes ∧
      allocation check_fd9490a6d090_5 x = .yes ∧ x.performed check_fd9490a6d090_5.office check_fd9490a6d090_5.matter = .no :=
  missing_iff _ _
example : tests check_fd9490a6d090_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第五条（节选）　乡、镇人民政府负责本行政区域内基本农田的保护、管理工作。
直接负责事项
-/
def check_a5f4787c5811_5 : Rule := ⟨.direct, "乡、镇人民政府", "本行政区域内基本农田的保护、管理工作"⟩
theorem rule_a5f4787c5811_5 (x : Record) :
    assess check_a5f4787c5811_5 x = .missing ↔
      x.inScope check_a5f4787c5811_5.office check_a5f4787c5811_5.matter = .yes ∧
      allocation check_a5f4787c5811_5 x = .yes ∧ x.performed check_a5f4787c5811_5.office check_a5f4787c5811_5.matter = .no :=
  missing_iff _ _
example : tests check_a5f4787c5811_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第五条（节选）　县级以上人民政府各职能部门按照各自职责协同同级生态环境主管部门实施具体监督管理工作。
职责分工事项
-/
def check_af61c35e1ea6_5 : Rule := ⟨.allocated, "县级以上人民政府各职能部门", "协同同级生态环境主管部门实施具体监督管理工作"⟩
theorem rule_af61c35e1ea6_5 (x : Record) :
    assess check_af61c35e1ea6_5 x = .missing ↔
      x.inScope check_af61c35e1ea6_5.office check_af61c35e1ea6_5.matter = .yes ∧
      allocation check_af61c35e1ea6_5 x = .yes ∧ x.performed check_af61c35e1ea6_5.office check_af61c35e1ea6_5.matter = .no :=
  missing_iff _ _
example : tests check_af61c35e1ea6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七条（节选）　县级以上扶贫开发部门负责本行政区域扶贫开发工作的规划、协调、管理、督促、检查和考核。
直接负责事项
-/
def check_fbfe4831ebdb_7 : Rule := ⟨.direct, "县级以上扶贫开发部门", "本行政区域扶贫开发工作的规划、协调、管理、督促、检查和考核"⟩
theorem rule_fbfe4831ebdb_7 (x : Record) :
    assess check_fbfe4831ebdb_7 x = .missing ↔
      x.inScope check_fbfe4831ebdb_7.office check_fbfe4831ebdb_7.matter = .yes ∧
      allocation check_fbfe4831ebdb_7 x = .yes ∧ x.performed check_fbfe4831ebdb_7.office check_fbfe4831ebdb_7.matter = .no :=
  missing_iff _ _
example : tests check_fbfe4831ebdb_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十四条（节选）　网信部门负责统筹协调网络数据安全和相关监督管理工作。
直接负责事项
-/
def check_825fbb2010b8_44 : Rule := ⟨.direct, "网信部门", "统筹协调网络数据安全和相关监督管理工作"⟩
theorem rule_825fbb2010b8_44 (x : Record) :
    assess check_825fbb2010b8_44 x = .missing ↔
      x.inScope check_825fbb2010b8_44.office check_825fbb2010b8_44.matter = .yes ∧
      allocation check_825fbb2010b8_44 x = .yes ∧ x.performed check_825fbb2010b8_44.office check_825fbb2010b8_44.matter = .no :=
  missing_iff _ _
example : tests check_825fbb2010b8_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五条（节选）　发展改革行政主管部门负责经济发展方式转变和能源结构调整等与大气污染防治有关的工作。
直接负责事项
-/
def check_af8aece8f9ad_5 : Rule := ⟨.direct, "发展改革行政主管部门", "经济发展方式转变和能源结构调整等与大气污染防治有关的工作"⟩
theorem rule_af8aece8f9ad_5 (x : Record) :
    assess check_af8aece8f9ad_5 x = .missing ↔
      x.inScope check_af8aece8f9ad_5.office check_af8aece8f9ad_5.matter = .yes ∧
      allocation check_af8aece8f9ad_5 x = .yes ∧ x.performed check_af8aece8f9ad_5.office check_af8aece8f9ad_5.matter = .no :=
  missing_iff _ _
example : tests check_af8aece8f9ad_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第五条（节选）　省公安机关负责全省技防工作的监督管理。
直接负责事项
-/
def check_5f40d56fd4fe_5 : Rule := ⟨.direct, "省公安机关", "全省技防工作的监督管理"⟩
theorem rule_5f40d56fd4fe_5 (x : Record) :
    assess check_5f40d56fd4fe_5 x = .missing ↔
      x.inScope check_5f40d56fd4fe_5.office check_5f40d56fd4fe_5.matter = .yes ∧
      allocation check_5f40d56fd4fe_5 x = .yes ∧ x.performed check_5f40d56fd4fe_5.office check_5f40d56fd4fe_5.matter = .no :=
  missing_iff _ _
example : tests check_5f40d56fd4fe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第八条（节选）　县级以上公安机关负责规划、指导本行政区域内报警网络的建设。
直接负责事项
-/
def check_5f40d56fd4fe_8 : Rule := ⟨.direct, "县级以上公安机关", "规划、指导本行政区域内报警网络的建设"⟩
theorem rule_5f40d56fd4fe_8 (x : Record) :
    assess check_5f40d56fd4fe_8 x = .missing ↔
      x.inScope check_5f40d56fd4fe_8.office check_5f40d56fd4fe_8.matter = .yes ∧
      allocation check_5f40d56fd4fe_8 x = .yes ∧ x.performed check_5f40d56fd4fe_8.office check_5f40d56fd4fe_8.matter = .no :=
  missing_iff _ _
example : tests check_5f40d56fd4fe_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第八条（节选）　其他有关部门在各自职责范围内，做好安全生产相关工作。
职责分工事项
-/
def check_440172a91365_8 : Rule := ⟨.allocated, "其他有关部门", "做好安全生产相关工作"⟩
theorem rule_440172a91365_8 (x : Record) :
    assess check_440172a91365_8 x = .missing ↔
      x.inScope check_440172a91365_8.office check_440172a91365_8.matter = .yes ∧
      allocation check_440172a91365_8 x = .yes ∧ x.performed check_440172a91365_8.office check_440172a91365_8.matter = .no :=
  missing_iff _ _
example : tests check_440172a91365_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自的职责，负责本行政区域内水资源开发、利用、节约和保护等有关工作。
职责分工事项
-/
def check_76fa98a93921_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责本行政区域内水资源开发、利用、节约和保护等有关工作"⟩
theorem rule_76fa98a93921_5 (x : Record) :
    assess check_76fa98a93921_5 x = .missing ↔
      x.inScope check_76fa98a93921_5.office check_76fa98a93921_5.matter = .yes ∧
      allocation check_76fa98a93921_5 x = .yes ∧ x.performed check_76fa98a93921_5.office check_76fa98a93921_5.matter = .no :=
  missing_iff _ _
example : tests check_76fa98a93921_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第三条（节选）　县级以上人民政府社会保险行政部门负责本行政区域内的工伤保险工作。
直接负责事项
-/
def check_7494040a8b7c_3 : Rule := ⟨.direct, "县级以上人民政府社会保险行政部门", "本行政区域内的工伤保险工作"⟩
theorem rule_7494040a8b7c_3 (x : Record) :
    assess check_7494040a8b7c_3 x = .missing ↔
      x.inScope check_7494040a8b7c_3.office check_7494040a8b7c_3.matter = .yes ∧
      allocation check_7494040a8b7c_3 x = .yes ∧ x.performed check_7494040a8b7c_3.office check_7494040a8b7c_3.matter = .no :=
  missing_iff _ _
example : tests check_7494040a8b7c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五条（节选）　省人民政府交通运输、水利等部门按照各自职责负责对全省专业建设工程的监督管理。
职责分工事项
-/
def check_314e16b7b217_5 : Rule := ⟨.allocated, "省人民政府交通运输、水利等部门", "负责对全省专业建设工程的监督管理"⟩
theorem rule_314e16b7b217_5 (x : Record) :
    assess check_314e16b7b217_5 x = .missing ↔
      x.inScope check_314e16b7b217_5.office check_314e16b7b217_5.matter = .yes ∧
      allocation check_314e16b7b217_5 x = .yes ∧ x.performed check_314e16b7b217_5.office check_314e16b7b217_5.matter = .no :=
  missing_iff _ _
example : tests check_314e16b7b217_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第五条（节选）　省人民政府主管开发区的行政部门负责综合协调、指导、服务和管理开发区工作。
直接负责事项
-/
def check_0a3fa4418af9_5 : Rule := ⟨.direct, "省人民政府主管开发区的行政部门", "综合协调、指导、服务和管理开发区工作"⟩
theorem rule_0a3fa4418af9_5 (x : Record) :
    assess check_0a3fa4418af9_5 x = .missing ↔
      x.inScope check_0a3fa4418af9_5.office check_0a3fa4418af9_5.matter = .yes ∧
      allocation check_0a3fa4418af9_5 x = .yes ∧ x.performed check_0a3fa4418af9_5.office check_0a3fa4418af9_5.matter = .no :=
  missing_iff _ _
example : tests check_0a3fa4418af9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第六条（节选）　县级以上人民政府大数据主管部门负责本行政区域内政府数据共享开放的统筹管理和政府数据的协调调度等工作。
直接负责事项
-/
def check_edf5d9e01731_6 : Rule := ⟨.direct, "县级以上人民政府大数据主管部门", "本行政区域内政府数据共享开放的统筹管理和政府数据的协调调度等工作"⟩
theorem rule_edf5d9e01731_6 (x : Record) :
    assess check_edf5d9e01731_6 x = .missing ↔
      x.inScope check_edf5d9e01731_6.office check_edf5d9e01731_6.matter = .yes ∧
      allocation check_edf5d9e01731_6 x = .yes ∧ x.performed check_edf5d9e01731_6.office check_edf5d9e01731_6.matter = .no :=
  missing_iff _ _
example : tests check_edf5d9e01731_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第八条（节选）　省人民政府大数据主管部门负责全省统一的政府数据共享平台、开放平台的建设和运行维护。
直接负责事项
-/
def check_edf5d9e01731_8 : Rule := ⟨.direct, "省人民政府大数据主管部门", "全省统一的政府数据共享平台、开放平台的建设和运行维护"⟩
theorem rule_edf5d9e01731_8 (x : Record) :
    assess check_edf5d9e01731_8 x = .missing ↔
      x.inScope check_edf5d9e01731_8.office check_edf5d9e01731_8.matter = .yes ∧
      allocation check_edf5d9e01731_8 x = .yes ∧ x.performed check_edf5d9e01731_8.office check_edf5d9e01731_8.matter = .no :=
  missing_iff _ _
example : tests check_edf5d9e01731_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第五条（节选）　市州和县级人民政府数据主管部门负责指导、协调、监督本行政区域内数据流通交易促进工作。
直接负责事项
-/
def check_10153274ecca_5 : Rule := ⟨.direct, "市州和县级人民政府数据主管部门", "指导、协调、监督本行政区域内数据流通交易促进工作"⟩
theorem rule_10153274ecca_5 (x : Record) :
    assess check_10153274ecca_5 x = .missing ↔
      x.inScope check_10153274ecca_5.office check_10153274ecca_5.matter = .yes ∧
      allocation check_10153274ecca_5 x = .yes ∧ x.performed check_10153274ecca_5.office check_10153274ecca_5.matter = .no :=
  missing_iff _ _
example : tests check_10153274ecca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十一条（节选）　财政、发展改革、数据主管等部门应当按照各自职责将数据资产质押贷款纳入信贷风险补偿资金支持范畴。
职责分工事项
-/
def check_10153274ecca_31 : Rule := ⟨.allocated, "财政、发展改革、数据主管等部门", "将数据资产质押贷款纳入信贷风险补偿资金支持范畴"⟩
theorem rule_10153274ecca_31 (x : Record) :
    assess check_10153274ecca_31 x = .missing ↔
      x.inScope check_10153274ecca_31.office check_10153274ecca_31.matter = .yes ∧
      allocation check_10153274ecca_31 x = .yes ∧ x.performed check_10153274ecca_31.office check_10153274ecca_31.matter = .no :=
  missing_iff _ _
example : tests check_10153274ecca_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_75e862d2e613_3 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_75e862d2e613_3 (x : Record) :
    assess check_75e862d2e613_3 x = .missing ↔
      x.inScope check_75e862d2e613_3.office check_75e862d2e613_3.matter = .yes ∧
      allocation check_75e862d2e613_3 x = .yes ∧ x.performed check_75e862d2e613_3.office check_75e862d2e613_3.matter = .no :=
  missing_iff _ _
example : tests check_75e862d2e613_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第四条（节选）　县级以上人民政府文物行政主管部门负责对本行政区域内的文物保护实施监督管理。
直接负责事项
-/
def check_75e862d2e613_4 : Rule := ⟨.direct, "县级以上人民政府文物行政主管部门", "对本行政区域内的文物保护实施监督管理"⟩
theorem rule_75e862d2e613_4 (x : Record) :
    assess check_75e862d2e613_4 x = .missing ↔
      x.inScope check_75e862d2e613_4.office check_75e862d2e613_4.matter = .yes ∧
      allocation check_75e862d2e613_4 x = .yes ∧ x.performed check_75e862d2e613_4.office check_75e862d2e613_4.matter = .no :=
  missing_iff _ _
example : tests check_75e862d2e613_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第六条（节选）　县级以上人民政府住房和城乡建设行政主管部门负责本行政区域内新型墙体材料的促进工作。
直接负责事项
-/
def check_4a6f1fae5f98_6 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设行政主管部门", "本行政区域内新型墙体材料的促进工作"⟩
theorem rule_4a6f1fae5f98_6 (x : Record) :
    assess check_4a6f1fae5f98_6 x = .missing ↔
      x.inScope check_4a6f1fae5f98_6.office check_4a6f1fae5f98_6.matter = .yes ∧
      allocation check_4a6f1fae5f98_6 x = .yes ∧ x.performed check_4a6f1fae5f98_6.office check_4a6f1fae5f98_6.matter = .no :=
  missing_iff _ _
example : tests check_4a6f1fae5f98_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第四条（节选）　农业农村主管部门负责村庄清洁行动工作的统筹协调、监督管理、检查考核。
直接负责事项
-/
def check_11dd5901e280_4 : Rule := ⟨.direct, "农业农村主管部门", "村庄清洁行动工作的统筹协调、监督管理、检查考核"⟩
theorem rule_11dd5901e280_4 (x : Record) :
    assess check_11dd5901e280_4 x = .missing ↔
      x.inScope check_11dd5901e280_4.office check_11dd5901e280_4.matter = .yes ∧
      allocation check_11dd5901e280_4 x = .yes ∧ x.performed check_11dd5901e280_4.office check_11dd5901e280_4.matter = .no :=
  missing_iff _ _
example : tests check_11dd5901e280_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十一条（节选）　县级以上人民政府林业主管部门负责管理林地承包经营合同。
直接负责事项
-/
def check_8c6fef6b2cdb_11 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "管理林地承包经营合同"⟩
theorem rule_8c6fef6b2cdb_11 (x : Record) :
    assess check_8c6fef6b2cdb_11 x = .missing ↔
      x.inScope check_8c6fef6b2cdb_11.office check_8c6fef6b2cdb_11.matter = .yes ∧
      allocation check_8c6fef6b2cdb_11 x = .yes ∧ x.performed check_8c6fef6b2cdb_11.office check_8c6fef6b2cdb_11.matter = .no :=
  missing_iff _ _
example : tests check_8c6fef6b2cdb_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十四条（节选）　县级以上档案主管部门负责建立本行政区域内重大活动和突发事件档案工作清单。
直接负责事项
-/
def check_97a7792f7b11_24 : Rule := ⟨.direct, "县级以上档案主管部门", "建立本行政区域内重大活动和突发事件档案工作清单"⟩
theorem rule_97a7792f7b11_24 (x : Record) :
    assess check_97a7792f7b11_24 x = .missing ↔
      x.inScope check_97a7792f7b11_24.office check_97a7792f7b11_24.matter = .yes ∧
      allocation check_97a7792f7b11_24 x = .yes ∧ x.performed check_97a7792f7b11_24.office check_97a7792f7b11_24.matter = .no :=
  missing_iff _ _
example : tests check_97a7792f7b11_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第五条（节选）　县级以上人民政府林业行政主管部门负责本行政区域内的森林公园管理工作。
直接负责事项
-/
def check_3449659e2555_5 : Rule := ⟨.direct, "县级以上人民政府林业行政主管部门", "本行政区域内的森林公园管理工作"⟩
theorem rule_3449659e2555_5 (x : Record) :
    assess check_3449659e2555_5 x = .missing ↔
      x.inScope check_3449659e2555_5.office check_3449659e2555_5.matter = .yes ∧
      allocation check_3449659e2555_5 x = .yes ∧ x.performed check_3449659e2555_5.office check_3449659e2555_5.matter = .no :=
  missing_iff _ _
example : tests check_3449659e2555_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第五条（节选）　省人民政府林业主管部门负责全省的森林、林木、林地流转监督管理工作。
直接负责事项
-/
def check_99079c04de67_5 : Rule := ⟨.direct, "省人民政府林业主管部门", "全省的森林、林木、林地流转监督管理工作"⟩
theorem rule_99079c04de67_5 (x : Record) :
    assess check_99079c04de67_5 x = .missing ↔
      x.inScope check_99079c04de67_5.office check_99079c04de67_5.matter = .yes ∧
      allocation check_99079c04de67_5 x = .yes ∧ x.performed check_99079c04de67_5.office check_99079c04de67_5.matter = .no :=
  missing_iff _ _
example : tests check_99079c04de67_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第五条（节选）　县级以上人民政府残疾人工作委员会负责组织、协调、指导、督促有关部门做好残疾人工作。
直接负责事项
-/
def check_0cb752a9e8f6_5 : Rule := ⟨.direct, "县级以上人民政府残疾人工作委员会", "组织、协调、指导、督促有关部门做好残疾人工作"⟩
theorem rule_0cb752a9e8f6_5 (x : Record) :
    assess check_0cb752a9e8f6_5 x = .missing ↔
      x.inScope check_0cb752a9e8f6_5.office check_0cb752a9e8f6_5.matter = .yes ∧
      allocation check_0cb752a9e8f6_5 x = .yes ∧ x.performed check_0cb752a9e8f6_5.office check_0cb752a9e8f6_5.matter = .no :=
  missing_iff _ _
example : tests check_0cb752a9e8f6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第四条（节选）　省人民政府民政部门负责全省的殡葬管理工作。
直接负责事项
-/
def check_d2ece5196b79_4 : Rule := ⟨.direct, "省人民政府民政部门", "全省的殡葬管理工作"⟩
theorem rule_d2ece5196b79_4 (x : Record) :
    assess check_d2ece5196b79_4 x = .missing ↔
      x.inScope check_d2ece5196b79_4.office check_d2ece5196b79_4.matter = .yes ∧
      allocation check_d2ece5196b79_4 x = .yes ∧ x.performed check_d2ece5196b79_4.office check_d2ece5196b79_4.matter = .no :=
  missing_iff _ _
example : tests check_d2ece5196b79_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第五条（节选）　县级以上人民政府卫生健康主管部门负责管理本行政区域内的母婴保健工作。
直接负责事项
-/
def check_2cdefc8ea881_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "管理本行政区域内的母婴保健工作"⟩
theorem rule_2cdefc8ea881_5 (x : Record) :
    assess check_2cdefc8ea881_5 x = .missing ↔
      x.inScope check_2cdefc8ea881_5.office check_2cdefc8ea881_5.matter = .yes ∧
      allocation check_2cdefc8ea881_5 x = .yes ∧ x.performed check_2cdefc8ea881_5.office check_2cdefc8ea881_5.matter = .no :=
  missing_iff _ _
example : tests check_2cdefc8ea881_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十一条（节选）　县级以上母婴保健医学技术鉴定委员会负责对本行政区域内婚前医学检查、遗传病诊断、产前诊断结果有异议的进行医学技术鉴定。
直接负责事项
-/
def check_2cdefc8ea881_21 : Rule := ⟨.direct, "县级以上母婴保健医学技术鉴定委员会", "对本行政区域内婚前医学检查、遗传病诊断、产前诊断结果有异议的进行医学技术鉴定"⟩
theorem rule_2cdefc8ea881_21 (x : Record) :
    assess check_2cdefc8ea881_21 x = .missing ↔
      x.inScope check_2cdefc8ea881_21.office check_2cdefc8ea881_21.matter = .yes ∧
      allocation check_2cdefc8ea881_21 x = .yes ∧ x.performed check_2cdefc8ea881_21.office check_2cdefc8ea881_21.matter = .no :=
  missing_iff _ _
example : tests check_2cdefc8ea881_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第六条（节选）　县级以上人民政府民族事务主管部门负责民族乡保护和发展的协调和指导工作。
直接负责事项
-/
def check_ed8ac5f24ffd_6 : Rule := ⟨.direct, "县级以上人民政府民族事务主管部门", "民族乡保护和发展的协调和指导工作"⟩
theorem rule_ed8ac5f24ffd_6 (x : Record) :
    assess check_ed8ac5f24ffd_6 x = .missing ↔
      x.inScope check_ed8ac5f24ffd_6.office check_ed8ac5f24ffd_6.matter = .yes ∧
      allocation check_ed8ac5f24ffd_6 x = .yes ∧ x.performed check_ed8ac5f24ffd_6.office check_ed8ac5f24ffd_6.matter = .no :=
  missing_iff _ _
example : tests check_ed8ac5f24ffd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设行政主管部门负责本行政区域内民用建筑节能监督管理工作；
直接负责事项
-/
def check_0149c14be79d_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设行政主管部门", "本行政区域内民用建筑节能监督管理工作"⟩
theorem rule_0149c14be79d_5 (x : Record) :
    assess check_0149c14be79d_5 x = .missing ↔
      x.inScope check_0149c14be79d_5.office check_0149c14be79d_5.matter = .yes ∧
      allocation check_0149c14be79d_5 x = .yes ∧ x.performed check_0149c14be79d_5.office check_0149c14be79d_5.matter = .no :=
  missing_iff _ _
example : tests check_0149c14be79d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三十三条（节选）　机场管理机构负责确定驻场单位的绿化、卫生和环境保护责任区。
直接负责事项
-/
def check_c16980c9bd82_33 : Rule := ⟨.direct, "机场管理机构", "确定驻场单位的绿化、卫生和环境保护责任区"⟩
theorem rule_c16980c9bd82_33 (x : Record) :
    assess check_c16980c9bd82_33 x = .missing ↔
      x.inScope check_c16980c9bd82_33.office check_c16980c9bd82_33.matter = .yes ∧
      allocation check_c16980c9bd82_33 x = .yes ∧ x.performed check_c16980c9bd82_33.office check_c16980c9bd82_33.matter = .no :=
  missing_iff _ _
example : tests check_c16980c9bd82_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自职责做好气象灾害防御相关工作。
职责分工事项
-/
def check_4b4f544c5e69_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好气象灾害防御相关工作"⟩
theorem rule_4b4f544c5e69_5 (x : Record) :
    assess check_4b4f544c5e69_5 x = .missing ↔
      x.inScope check_4b4f544c5e69_5.office check_4b4f544c5e69_5.matter = .yes ∧
      allocation check_4b4f544c5e69_5 x = .yes ∧ x.performed check_4b4f544c5e69_5.office check_4b4f544c5e69_5.matter = .no :=
  missing_iff _ _
example : tests check_4b4f544c5e69_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门负责对本行政区域的江河湖库和地下水实施监测。
直接负责事项
-/
def check_1f2bc661ef49_33 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "对本行政区域的江河湖库和地下水实施监测"⟩
theorem rule_1f2bc661ef49_33 (x : Record) :
    assess check_1f2bc661ef49_33 x = .missing ↔
      x.inScope check_1f2bc661ef49_33.office check_1f2bc661ef49_33.matter = .yes ∧
      allocation check_1f2bc661ef49_33 x = .yes ∧ x.performed check_1f2bc661ef49_33.office check_1f2bc661ef49_33.matter = .no :=
  missing_iff _ _
example : tests check_1f2bc661ef49_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第五条（节选）　发展改革、应急管理、公安、生态环境、自然资源、市场监管、水行政、文化和旅游、农业农村、体育、林业、能源、气象等有关部门应当按照各自职责，做好水路交通管理相关工作。
职责分工事项
-/
def check_0b4121f8d584_5 : Rule := ⟨.allocated, "发展改革、应急管理、公安、生态环境、自然资源、市场监管、水行政、文化和旅游、农业农村、体育、林业、能源、气象等有关部门", "做好水路交通管理相关工作"⟩
theorem rule_0b4121f8d584_5 (x : Record) :
    assess check_0b4121f8d584_5 x = .missing ↔
      x.inScope check_0b4121f8d584_5.office check_0b4121f8d584_5.matter = .yes ∧
      allocation check_0b4121f8d584_5 x = .yes ∧ x.performed check_0b4121f8d584_5.office check_0b4121f8d584_5.matter = .no :=
  missing_iff _ _
example : tests check_0b4121f8d584_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第四十条（节选）　县级以上人民政府交通运输主管部门负责运输船舶的安全监管；
直接负责事项
-/
def check_0b4121f8d584_40 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "运输船舶的安全监管"⟩
theorem rule_0b4121f8d584_40 (x : Record) :
    assess check_0b4121f8d584_40 x = .missing ↔
      x.inScope check_0b4121f8d584_40.office check_0b4121f8d584_40.matter = .yes ∧
      allocation check_0b4121f8d584_40 x = .yes ∧ x.performed check_0b4121f8d584_40.office check_0b4121f8d584_40.matter = .no :=
  missing_iff _ _
example : tests check_0b4121f8d584_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第六条（节选）　县级以上人民政府水行政主管部门负责本行政区域内河道的保护与管理工作。
直接负责事项
-/
def check_e26f067e61cc_6 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内河道的保护与管理工作"⟩
theorem rule_e26f067e61cc_6 (x : Record) :
    assess check_e26f067e61cc_6 x = .missing ↔
      x.inScope check_e26f067e61cc_6.office check_e26f067e61cc_6.matter = .yes ∧
      allocation check_e26f067e61cc_6 x = .yes ∧ x.performed check_e26f067e61cc_6.office check_e26f067e61cc_6.matter = .no :=
  missing_iff _ _
example : tests check_e26f067e61cc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内测绘工作的统一监督管理。
直接负责事项
-/
def check_67148e06e594_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内测绘工作的统一监督管理"⟩
theorem rule_67148e06e594_4 (x : Record) :
    assess check_67148e06e594_4 x = .missing ↔
      x.inScope check_67148e06e594_4.office check_67148e06e594_4.matter = .yes ∧
      allocation check_67148e06e594_4 x = .yes ∧ x.performed check_67148e06e594_4.office check_67148e06e594_4.matter = .no :=
  missing_iff _ _
example : tests check_67148e06e594_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十七条（节选）　省人民政府自然资源主管部门负责审核全省性地图和主要表现地为两个以上市州行政区域范围的地图。
直接负责事项
-/
def check_67148e06e594_27 : Rule := ⟨.direct, "省人民政府自然资源主管部门", "审核全省性地图和主要表现地为两个以上市州行政区域范围的地图"⟩
theorem rule_67148e06e594_27 (x : Record) :
    assess check_67148e06e594_27 x = .missing ↔
      x.inScope check_67148e06e594_27.office check_67148e06e594_27.matter = .yes ∧
      allocation check_67148e06e594_27 x = .yes ∧ x.performed check_67148e06e594_27.office check_67148e06e594_27.matter = .no :=
  missing_iff _ _
example : tests check_67148e06e594_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十四条（节选）　交通运输部门、城市管理部门、公安机关交通管理部门应当按照各自职责，依法对阻挡、妨碍执行灭火和应急救援任务的消防车和消防艇通行的行为进行查处。
职责分工事项
-/
def check_662daf1c56b6_54 : Rule := ⟨.allocated, "交通运输部门、城市管理部门、公安机关交通管理部门", "依法对阻挡、妨碍执行灭火和应急救援任务的消防车和消防艇通行的行为进行查处"⟩
theorem rule_662daf1c56b6_54 (x : Record) :
    assess check_662daf1c56b6_54 x = .missing ↔
      x.inScope check_662daf1c56b6_54.office check_662daf1c56b6_54.matter = .yes ∧
      allocation check_662daf1c56b6_54 x = .yes ∧ x.performed check_662daf1c56b6_54.office check_662daf1c56b6_54.matter = .no :=
  missing_iff _ _
example : tests check_662daf1c56b6_54 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第四条（节选）　省人民政府渔业行政主管部门负责全省的渔业管理工作。
直接负责事项
-/
def check_b1f26de35566_4 : Rule := ⟨.direct, "省人民政府渔业行政主管部门", "全省的渔业管理工作"⟩
theorem rule_b1f26de35566_4 (x : Record) :
    assess check_b1f26de35566_4 x = .missing ↔
      x.inScope check_b1f26de35566_4.office check_b1f26de35566_4.matter = .yes ∧
      allocation check_b1f26de35566_4 x = .yes ∧ x.performed check_b1f26de35566_4.office check_b1f26de35566_4.matter = .no :=
  missing_iff _ _
example : tests check_b1f26de35566_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第五条（节选）　县级以上人民政府林业主管部门负责本行政区域内湿地保护、修复、管理的组织、指导、监督等工作。
直接负责事项
-/
def check_e9596a42e5c3_5 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "本行政区域内湿地保护、修复、管理的组织、指导、监督等工作"⟩
theorem rule_e9596a42e5c3_5 (x : Record) :
    assess check_e9596a42e5c3_5 x = .missing ↔
      x.inScope check_e9596a42e5c3_5.office check_e9596a42e5c3_5.matter = .yes ∧
      allocation check_e9596a42e5c3_5 x = .yes ∧ x.performed check_e9596a42e5c3_5.office check_e9596a42e5c3_5.matter = .no :=
  missing_iff _ _
example : tests check_e9596a42e5c3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六条（节选）　县级以上人民政府有关部门按照各自职责做好生态文明建设工作。
职责分工事项
-/
def check_7dcdcdea39ef_6 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好生态文明建设工作"⟩
theorem rule_7dcdcdea39ef_6 (x : Record) :
    assess check_7dcdcdea39ef_6 x = .missing ↔
      x.inScope check_7dcdcdea39ef_6.office check_7dcdcdea39ef_6.matter = .yes ∧
      allocation check_7dcdcdea39ef_6 x = .yes ∧ x.performed check_7dcdcdea39ef_6.office check_7dcdcdea39ef_6.matter = .no :=
  missing_iff _ _
example : tests check_7dcdcdea39ef_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第四条（节选）　省人民政府卫生行政部门负责全省生活饮用水卫生监督工作。
直接负责事项
-/
def check_801b24a25628_4 : Rule := ⟨.direct, "省人民政府卫生行政部门", "全省生活饮用水卫生监督工作"⟩
theorem rule_801b24a25628_4 (x : Record) :
    assess check_801b24a25628_4 x = .missing ↔
      x.inScope check_801b24a25628_4.office check_801b24a25628_4.matter = .yes ∧
      allocation check_801b24a25628_4 x = .yes ∧ x.performed check_801b24a25628_4.office check_801b24a25628_4.matter = .no :=
  missing_iff _ _
example : tests check_801b24a25628_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第五条（节选）　通信管理部门负责督促基础电信营运企业加强电梯轿厢内移动通信信号覆盖。
直接负责事项
-/
def check_66b9ba44518c_5 : Rule := ⟨.direct, "通信管理部门", "督促基础电信营运企业加强电梯轿厢内移动通信信号覆盖"⟩
theorem rule_66b9ba44518c_5 (x : Record) :
    assess check_66b9ba44518c_5 x = .missing ↔
      x.inScope check_66b9ba44518c_5.office check_66b9ba44518c_5.matter = .yes ∧
      allocation check_66b9ba44518c_5 x = .yes ∧ x.performed check_66b9ba44518c_5.office check_66b9ba44518c_5.matter = .no :=
  missing_iff _ _
example : tests check_66b9ba44518c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责畜禽遗传资源保护利用及其监督管理工作。
直接负责事项
-/
def check_41498039b0bb_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "畜禽遗传资源保护利用及其监督管理工作"⟩
theorem rule_41498039b0bb_5 (x : Record) :
    assess check_41498039b0bb_5 x = .missing ↔
      x.inScope check_41498039b0bb_5.office check_41498039b0bb_5.matter = .yes ∧
      allocation check_41498039b0bb_5 x = .yes ∧ x.performed check_41498039b0bb_5.office check_41498039b0bb_5.matter = .no :=
  missing_iff _ _
example : tests check_41498039b0bb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第六条（节选）　工业和信息化主管部门负责金属、非金属矿产资源开采利用相关行业管理工作。
直接负责事项
-/
def check_7d8b127ab40a_6 : Rule := ⟨.direct, "工业和信息化主管部门", "金属、非金属矿产资源开采利用相关行业管理工作"⟩
theorem rule_7d8b127ab40a_6 (x : Record) :
    assess check_7d8b127ab40a_6 x = .missing ↔
      x.inScope check_7d8b127ab40a_6.office check_7d8b127ab40a_6.matter = .yes ∧
      allocation check_7d8b127ab40a_6 x = .yes ∧ x.performed check_7d8b127ab40a_6.office check_7d8b127ab40a_6.matter = .no :=
  missing_iff _ _
example : tests check_7d8b127ab40a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十五条（节选）　省人民政府发展改革部门负责社会信用联合激励和惩戒的规范、监督、管理工作；
直接负责事项
-/
def check_12718b360098_25 : Rule := ⟨.direct, "省人民政府发展改革部门", "社会信用联合激励和惩戒的规范、监督、管理工作"⟩
theorem rule_12718b360098_25 (x : Record) :
    assess check_12718b360098_25 x = .missing ↔
      x.inScope check_12718b360098_25.office check_12718b360098_25.matter = .yes ∧
      allocation check_12718b360098_25 x = .yes ∧ x.performed check_12718b360098_25.office check_12718b360098_25.matter = .no :=
  missing_iff _ _
example : tests check_12718b360098_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第五条（节选）　省人民政府禁毒委员会负责组织、协调、指导全省的禁毒工作；
直接负责事项
-/
def check_e776f1680922_5 : Rule := ⟨.direct, "省人民政府禁毒委员会", "组织、协调、指导全省的禁毒工作"⟩
theorem rule_e776f1680922_5 (x : Record) :
    assess check_e776f1680922_5 x = .missing ↔
      x.inScope check_e776f1680922_5.office check_e776f1680922_5.matter = .yes ∧
      allocation check_e776f1680922_5 x = .yes ∧ x.performed check_e776f1680922_5.office check_e776f1680922_5.matter = .no :=
  missing_iff _ _
example : tests check_e776f1680922_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十九条（节选）　卫生健康部门负责戒毒医疗机构的监督管理。
直接负责事项
-/
def check_e776f1680922_19 : Rule := ⟨.direct, "卫生健康部门", "戒毒医疗机构的监督管理"⟩
theorem rule_e776f1680922_19 (x : Record) :
    assess check_e776f1680922_19 x = .missing ↔
      x.inScope check_e776f1680922_19.office check_e776f1680922_19.matter = .yes ∧
      allocation check_e776f1680922_19 x = .yes ∧ x.performed check_e776f1680922_19.office check_e776f1680922_19.matter = .no :=
  missing_iff _ _
example : tests check_e776f1680922_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第七条（节选）　县级以上人民政府的其他部门应当按照各自职责，负责与其职能相关的科普工作。
职责分工事项
-/
def check_6256590e2fc5_7 : Rule := ⟨.allocated, "县级以上人民政府的其他部门", "负责与其职能相关的科普工作"⟩
theorem rule_6256590e2fc5_7 (x : Record) :
    assess check_6256590e2fc5_7 x = .missing ↔
      x.inScope check_6256590e2fc5_7.office check_6256590e2fc5_7.matter = .yes ∧
      allocation check_6256590e2fc5_7 x = .yes ∧ x.performed check_6256590e2fc5_7.office check_6256590e2fc5_7.matter = .no :=
  missing_iff _ _
example : tests check_6256590e2fc5_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内的粮食安全保障工作。
直接负责事项
-/
def check_4955515a8833_4 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域内的粮食安全保障工作"⟩
theorem rule_4955515a8833_4 (x : Record) :
    assess check_4955515a8833_4 x = .missing ↔
      x.inScope check_4955515a8833_4.office check_4955515a8833_4.matter = .yes ∧
      allocation check_4955515a8833_4 x = .yes ∧ x.performed check_4955515a8833_4.office check_4955515a8833_4.matter = .no :=
  missing_iff _ _
example : tests check_4955515a8833_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第五条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的精神卫生工作。
直接负责事项
-/
def check_5022c4c628c6_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的精神卫生工作"⟩
theorem rule_5022c4c628c6_5 (x : Record) :
    assess check_5022c4c628c6_5 x = .missing ↔
      x.inScope check_5022c4c628c6_5.office check_5022c4c628c6_5.matter = .yes ∧
      allocation check_5022c4c628c6_5 x = .yes ∧ x.performed check_5022c4c628c6_5.office check_5022c4c628c6_5.matter = .no :=
  missing_iff _ _
example : tests check_5022c4c628c6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十三条（节选）　县级以上人民政府教育部门负责建立学历教育、继续教育相结合的精神卫生人才培养制度；
直接负责事项
-/
def check_5022c4c628c6_43 : Rule := ⟨.direct, "县级以上人民政府教育部门", "建立学历教育、继续教育相结合的精神卫生人才培养制度"⟩
theorem rule_5022c4c628c6_43 (x : Record) :
    assess check_5022c4c628c6_43 x = .missing ↔
      x.inScope check_5022c4c628c6_43.office check_5022c4c628c6_43.matter = .yes ∧
      allocation check_5022c4c628c6_43 x = .yes ∧ x.performed check_5022c4c628c6_43.office check_5022c4c628c6_43.matter = .no :=
  missing_iff _ _
example : tests check_5022c4c628c6_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十六条（节选）　省人民政府生态环境主管部门负责协调两湖水资源环境保护范围内的重大环境保护问题；
直接负责事项
-/
def check_cc8208665eda_26 : Rule := ⟨.direct, "省人民政府生态环境主管部门", "协调两湖水资源环境保护范围内的重大环境保护问题"⟩
theorem rule_cc8208665eda_26 (x : Record) :
    assess check_cc8208665eda_26 x = .missing ↔
      x.inScope check_cc8208665eda_26.office check_cc8208665eda_26.matter = .yes ∧
      allocation check_cc8208665eda_26 x = .yes ∧ x.performed check_cc8208665eda_26.office check_cc8208665eda_26.matter = .no :=
  missing_iff _ _
example : tests check_cc8208665eda_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第七条（节选）　党史部门负责红色场馆（所）的展览陈列、解说词等内容的审核和涉及红色资源的文艺、影视、戏剧等作品的审读审看等工作。
直接负责事项
-/
def check_de3c6091d0b1_7 : Rule := ⟨.direct, "党史部门", "红色场馆（所）的展览陈列、解说词等内容的审核和涉及红色资源的文艺、影视、戏剧等作品的审读审看等工作"⟩
theorem rule_de3c6091d0b1_7 (x : Record) :
    assess check_de3c6091d0b1_7 x = .missing ↔
      x.inScope check_de3c6091d0b1_7.office check_de3c6091d0b1_7.matter = .yes ∧
      allocation check_de3c6091d0b1_7 x = .yes ∧ x.performed check_de3c6091d0b1_7.office check_de3c6091d0b1_7.matter = .no :=
  missing_iff _ _
example : tests check_de3c6091d0b1_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第四条（节选）　县级以上人民政府统计机构负责本行政区域内统计工作的组织实施、管理协调和监督检查。
直接负责事项
-/
def check_5cb2b48239ab_4 : Rule := ⟨.direct, "县级以上人民政府统计机构", "本行政区域内统计工作的组织实施、管理协调和监督检查"⟩
theorem rule_5cb2b48239ab_4 (x : Record) :
    assess check_5cb2b48239ab_4 x = .missing ↔
      x.inScope check_5cb2b48239ab_4.office check_5cb2b48239ab_4.matter = .yes ∧
      allocation check_5cb2b48239ab_4 x = .yes ∧ x.performed check_5cb2b48239ab_4.office check_5cb2b48239ab_4.matter = .no :=
  missing_iff _ _
example : tests check_5cb2b48239ab_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第五条（节选）　县级以上人民政府老龄工作机构负责组织、协调、指导、督促有关部门做好老年人权益保障工作。
直接负责事项
-/
def check_cf0eaed83d48_5 : Rule := ⟨.direct, "县级以上人民政府老龄工作机构", "组织、协调、指导、督促有关部门做好老年人权益保障工作"⟩
theorem rule_cf0eaed83d48_5 (x : Record) :
    assess check_cf0eaed83d48_5 x = .missing ↔
      x.inScope check_cf0eaed83d48_5.office check_cf0eaed83d48_5.matter = .yes ∧
      allocation check_cf0eaed83d48_5 x = .yes ∧ x.performed check_cf0eaed83d48_5.office check_cf0eaed83d48_5.matter = .no :=
  missing_iff _ _
example : tests check_cf0eaed83d48_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第二十六条（节选）　教育行政、民政、财政、人力资源社会保障、市场监管、价格主管等部门应当按照各自职责，对老年教育机构登记、备案以及宣传、招生、收费、教学等运营行为进行监督管理。
职责分工事项
-/
def check_ea27cbe79a97_26 : Rule := ⟨.allocated, "教育行政、民政、财政、人力资源社会保障、市场监管、价格主管等部门", "对老年教育机构登记、备案以及宣传、招生、收费、教学等运营行为进行监督管理"⟩
theorem rule_ea27cbe79a97_26 (x : Record) :
    assess check_ea27cbe79a97_26 x = .missing ↔
      x.inScope check_ea27cbe79a97_26.office check_ea27cbe79a97_26.matter = .yes ∧
      allocation check_ea27cbe79a97_26 x = .yes ∧ x.performed check_ea27cbe79a97_26.office check_ea27cbe79a97_26.matter = .no :=
  missing_iff _ _
example : tests check_ea27cbe79a97_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第五条（节选）　省人民政府机关事务主管部门负责指导公共机构节约用水工作。
直接负责事项
-/
def check_ee156d4894e9_5 : Rule := ⟨.direct, "省人民政府机关事务主管部门", "指导公共机构节约用水工作"⟩
theorem rule_ee156d4894e9_5 (x : Record) :
    assess check_ee156d4894e9_5 x = .missing ↔
      x.inScope check_ee156d4894e9_5.office check_ee156d4894e9_5.matter = .yes ∧
      allocation check_ee156d4894e9_5 x = .yes ∧ x.performed check_ee156d4894e9_5.office check_ee156d4894e9_5.matter = .no :=
  missing_iff _ _
example : tests check_ee156d4894e9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第六条（节选）　县级以上人民政府节能主管部门负责本行政区域内的节能监督管理工作。
直接负责事项
-/
def check_ff441e9bcb99_6 : Rule := ⟨.direct, "县级以上人民政府节能主管部门", "本行政区域内的节能监督管理工作"⟩
theorem rule_ff441e9bcb99_6 (x : Record) :
    assess check_ff441e9bcb99_6 x = .missing ↔
      x.inScope check_ff441e9bcb99_6.office check_ff441e9bcb99_6.matter = .yes ∧
      allocation check_ff441e9bcb99_6 x = .yes ∧ x.performed check_ff441e9bcb99_6.office check_ff441e9bcb99_6.matter = .no :=
  missing_iff _ _
example : tests check_ff441e9bcb99_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第六条（节选）　教育、公安、民政、财政、人力资源社会保障、住房城乡建设、卫生健康、司法行政等部门应当按照各自职责，做好见义勇为人员奖励和保护等相关工作。
职责分工事项
-/
def check_fd11b7e61055_6 : Rule := ⟨.allocated, "教育、公安、民政、财政、人力资源社会保障、住房城乡建设、卫生健康、司法行政等部门", "做好见义勇为人员奖励和保护等相关工作"⟩
theorem rule_fd11b7e61055_6 (x : Record) :
    assess check_fd11b7e61055_6 x = .missing ↔
      x.inScope check_fd11b7e61055_6.office check_fd11b7e61055_6.matter = .yes ∧
      allocation check_fd11b7e61055_6 x = .yes ∧ x.performed check_fd11b7e61055_6.office check_fd11b7e61055_6.matter = .no :=
  missing_iff _ _
example : tests check_fd11b7e61055_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四条（节选）　省人民政府公安机关交通管理部门负责全省道路交通安全管理工作。
直接负责事项
-/
def check_38af5d638033_4 : Rule := ⟨.direct, "省人民政府公安机关交通管理部门", "全省道路交通安全管理工作"⟩
theorem rule_38af5d638033_4 (x : Record) :
    assess check_38af5d638033_4 x = .missing ↔
      x.inScope check_38af5d638033_4.office check_38af5d638033_4.matter = .yes ∧
      allocation check_38af5d638033_4 x = .yes ∧ x.performed check_38af5d638033_4.office check_38af5d638033_4.matter = .no :=
  missing_iff _ _
example : tests check_38af5d638033_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第六条（节选）　省人民政府交通运输行政主管部门负责组织领导全省道路运输管理工作；
直接负责事项
-/
def check_af7c70afe5e8_6 : Rule := ⟨.direct, "省人民政府交通运输行政主管部门", "组织领导全省道路运输管理工作"⟩
theorem rule_af7c70afe5e8_6 (x : Record) :
    assess check_af7c70afe5e8_6 x = .missing ↔
      x.inScope check_af7c70afe5e8_6.office check_af7c70afe5e8_6.matter = .yes ∧
      allocation check_af7c70afe5e8_6 x = .yes ∧ x.performed check_af7c70afe5e8_6.office check_af7c70afe5e8_6.matter = .no :=
  missing_iff _ _
example : tests check_af7c70afe5e8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三条（节选）　省邮政管理部门负责对本省行政区域内的邮政普遍服务和邮政市场实施监督管理。
直接负责事项
-/
def check_9f258ebe6e1e_3 : Rule := ⟨.direct, "省邮政管理部门", "对本省行政区域内的邮政普遍服务和邮政市场实施监督管理"⟩
theorem rule_9f258ebe6e1e_3 (x : Record) :
    assess check_9f258ebe6e1e_3 x = .missing ↔
      x.inScope check_9f258ebe6e1e_3.office check_9f258ebe6e1e_3.matter = .yes ∧
      allocation check_9f258ebe6e1e_3 x = .yes ∧ x.performed check_9f258ebe6e1e_3.office check_9f258ebe6e1e_3.matter = .no :=
  missing_iff _ _
example : tests check_9f258ebe6e1e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十四条（节选）　邮政管理部门和市场监督管理部门按照各自职责对集邮票品经营活动实施监督管理。
职责分工事项
-/
def check_9f258ebe6e1e_44 : Rule := ⟨.allocated, "邮政管理部门和市场监督管理部门", "对集邮票品经营活动实施监督管理"⟩
theorem rule_9f258ebe6e1e_44 (x : Record) :
    assess check_9f258ebe6e1e_44 x = .missing ↔
      x.inScope check_9f258ebe6e1e_44.office check_9f258ebe6e1e_44.matter = .yes ∧
      allocation check_9f258ebe6e1e_44 x = .yes ∧ x.performed check_9f258ebe6e1e_44.office check_9f258ebe6e1e_44.matter = .no :=
  missing_iff _ _
example : tests check_9f258ebe6e1e_44 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第四条（节选）　省人民政府水行政部门负责全省防洪的组织、协调、监督、指导等日常工作。
直接负责事项
-/
def check_a817a50ad380_4 : Rule := ⟨.direct, "省人民政府水行政部门", "全省防洪的组织、协调、监督、指导等日常工作"⟩
theorem rule_a817a50ad380_4 (x : Record) :
    assess check_a817a50ad380_4 x = .missing ↔
      x.inScope check_a817a50ad380_4.office check_a817a50ad380_4.matter = .yes ∧
      allocation check_a817a50ad380_4 x = .yes ∧ x.performed check_a817a50ad380_4.office check_a817a50ad380_4.matter = .no :=
  missing_iff _ _
example : tests check_a817a50ad380_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第六条（节选）　县级以上人民政府文化主管部门负责本行政区域内的非物质文化遗产保护和管理工作。
直接负责事项
-/
def check_7fb59c48724e_6 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内的非物质文化遗产保护和管理工作"⟩
theorem rule_7fb59c48724e_6 (x : Record) :
    assess check_7fb59c48724e_6 x = .missing ↔
      x.inScope check_7fb59c48724e_6.office check_7fb59c48724e_6.matter = .yes ∧
      allocation check_7fb59c48724e_6 x = .yes ∧ x.performed check_7fb59c48724e_6.office check_7fb59c48724e_6.matter = .no :=
  missing_iff _ _
example : tests check_7fb59c48724e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第七条（节选）　省人民政府林业主管部门负责全省风景名胜区的监督管理工作。
直接负责事项
-/
def check_5398ec2875e1_7 : Rule := ⟨.direct, "省人民政府林业主管部门", "全省风景名胜区的监督管理工作"⟩
theorem rule_5398ec2875e1_7 (x : Record) :
    assess check_5398ec2875e1_7 x = .missing ↔
      x.inScope check_5398ec2875e1_7.office check_5398ec2875e1_7.matter = .yes ∧
      allocation check_5398ec2875e1_7 x = .yes ∧ x.performed check_5398ec2875e1_7.office check_5398ec2875e1_7.matter = .no :=
  missing_iff _ _
example : tests check_5398ec2875e1_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十七条（节选）　公安机关交通管理部门负责组织抢救受伤人员、调查处理交通事故、维持事故现场交通秩序直至恢复交通；
直接负责事项
-/
def check_286b61528f3a_47 : Rule := ⟨.direct, "公安机关交通管理部门", "组织抢救受伤人员、调查处理交通事故、维持事故现场交通秩序直至恢复交通"⟩
theorem rule_286b61528f3a_47 (x : Record) :
    assess check_286b61528f3a_47 x = .missing ↔
      x.inScope check_286b61528f3a_47.office check_286b61528f3a_47.matter = .yes ∧
      allocation check_286b61528f3a_47 x = .yes ∧ x.performed check_286b61528f3a_47.office check_286b61528f3a_47.matter = .no :=
  missing_iff _ _
example : tests check_286b61528f3a_47 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第四条（节选）　省人民政府水行政主管部门负责黔中水利枢纽工程的监督管理工作。
直接负责事项
-/
def check_707974229dac_4 : Rule := ⟨.direct, "省人民政府水行政主管部门", "黔中水利枢纽工程的监督管理工作"⟩
theorem rule_707974229dac_4 (x : Record) :
    assess check_707974229dac_4 x = .missing ↔
      x.inScope check_707974229dac_4.office check_707974229dac_4.matter = .yes ∧
      allocation check_707974229dac_4 x = .yes ∧ x.performed check_707974229dac_4.office check_707974229dac_4.matter = .no :=
  missing_iff _ _
example : tests check_707974229dac_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
