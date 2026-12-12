import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立中小企业政策性信用担保体系。
建立或设立事项
-/
def check_e1917e0f8ae2_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "中小企业政策性信用担保体系"⟩
theorem rule_e1917e0f8ae2_25 (e : Evidence) :
    review check_e1917e0f8ae2_25 e = .missing ↔ gap check_e1917e0f8ae2_25 e :=
  gap_iff check_e1917e0f8ae2_25 e
example : tests check_e1917e0f8ae2_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第七条（节选）　市、县（市、区）人民政府应当将片区组团发展工作纳入农业农村现代化发展规划，
纳入或列入事项
-/
def check_09e0775738ae_7 : Rule := ⟨.includeIn "农业农村现代化发展规划", "市、县（市、区）人民政府", "片区组团发展工作"⟩
theorem rule_09e0775738ae_7 (e : Evidence) :
    review check_09e0775738ae_7 e = .missing ↔ gap check_09e0775738ae_7 e :=
  gap_iff check_09e0775738ae_7 e
example : tests check_09e0775738ae_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立片区组团发展激励机制，
建立或设立事项
-/
def check_09e0775738ae_19 : Rule := ⟨.establish, "市、县（市、区）人民政府", "片区组团发展激励机制"⟩
theorem rule_09e0775738ae_19 (e : Evidence) :
    review check_09e0775738ae_19 e = .missing ↔ gap check_09e0775738ae_19 e :=
  gap_iff check_09e0775738ae_19 e
example : tests check_09e0775738ae_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当制定共富工坊扶持激励办法，
制定文件
-/
def check_b7a5371a28f7_14 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "共富工坊扶持激励办法"⟩
theorem rule_b7a5371a28f7_14 (e : Evidence) :
    review check_b7a5371a28f7_14 e = .missing ↔ gap check_b7a5371a28f7_14 e :=
  gap_iff check_b7a5371a28f7_14 e
example : tests check_b7a5371a28f7_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第八条（节选）　县（市、区）人民政府、台州湾新区管委会应当建立流浪犬只联合捕送制度，
建立或设立事项
-/
def check_de02767fde9a_8 : Rule := ⟨.establish, "县（市、区）人民政府、台州湾新区管委会", "流浪犬只联合捕送制度"⟩
theorem rule_de02767fde9a_8 (e : Evidence) :
    review check_de02767fde9a_8 e = .missing ↔ gap check_de02767fde9a_8 e :=
  gap_iff check_de02767fde9a_8 e
example : tests check_de02767fde9a_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第三十条（节选）　犬只收容场所应当建立犬只领养制度。
建立或设立事项
-/
def check_de02767fde9a_30 : Rule := ⟨.establish, "犬只收容场所", "犬只领养制度"⟩
theorem rule_de02767fde9a_30 (e : Evidence) :
    review check_de02767fde9a_30 e = .missing ↔ gap check_de02767fde9a_30 e :=
  gap_iff check_de02767fde9a_30 e
example : tests check_de02767fde9a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第四十七条（节选）　市容环境卫生行政主管部门和综合行政执法部门应当建立市容和环境卫生投诉、举报受理制度，
建立或设立事项
-/
def check_4a0e015fb313_47 : Rule := ⟨.establish, "市容环境卫生行政主管部门和综合行政执法部门", "市容和环境卫生投诉、举报受理制度"⟩
theorem rule_4a0e015fb313_47 (e : Evidence) :
    review check_4a0e015fb313_47 e = .missing ↔ gap check_4a0e015fb313_47 e :=
  gap_iff check_4a0e015fb313_47 e
example : tests check_4a0e015fb313_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第七条（节选）　市、县（市、区）人民政府和台州湾新区管委会应当建立健全城市更新公众参与机制，
建立与健全事项
-/
def check_4464008d9449_7 : Rule := ⟨.both, "市、县（市、区）人民政府和台州湾新区管委会", "城市更新公众参与机制"⟩
theorem rule_4464008d9449_7 (e : Evidence) :
    review check_4464008d9449_7 e = .missing ↔ gap check_4464008d9449_7 e :=
  gap_iff check_4464008d9449_7 e
example : tests check_4464008d9449_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立小微企业政策性融资担保业务风险补偿机制，
建立或设立事项
-/
def check_bc11b548a2a2_24 : Rule := ⟨.establish, "市、县（市、区）人民政府", "小微企业政策性融资担保业务风险补偿机制"⟩
theorem rule_bc11b548a2a2_24 (e : Evidence) :
    review check_bc11b548a2a2_24 e = .missing ↔ gap check_bc11b548a2a2_24 e :=
  gap_iff check_bc11b548a2a2_24 e
example : tests check_bc11b548a2a2_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十条（节选）　卫生健康、民政、医疗保障等部门应当建立健全医疗机构与养老机构、家庭病床服务与家庭养老照护床位服务之间有序互转的评估、运行和监管机制。
建立与健全事项
-/
def check_173307afd12c_30 : Rule := ⟨.both, "卫生健康、民政、医疗保障等部门", "医疗机构与养老机构、家庭病床服务与家庭养老照护床位服务之间有序互转的评估、运行和监管机制"⟩
theorem rule_173307afd12c_30 (e : Evidence) :
    review check_173307afd12c_30 e = .missing ↔ gap check_173307afd12c_30 e :=
  gap_iff check_173307afd12c_30 e
example : tests check_173307afd12c_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当将居家养老服务所需经费列入本级财政预算。
纳入或列入事项
-/
def check_173307afd12c_33 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "居家养老服务所需经费"⟩
theorem rule_173307afd12c_33 (e : Evidence) :
    review check_173307afd12c_33 e = .missing ↔ gap check_173307afd12c_33 e :=
  gap_iff check_173307afd12c_33 e
example : tests check_173307afd12c_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第七条（节选）　市、县（市、区）教育部门应当将职业院校毕业生职业技能等级证书取证率纳入教育评价指标体系。
纳入或列入事项
-/
def check_027ae7662446_7 : Rule := ⟨.includeIn "教育评价指标体系", "市、县（市、区）教育部门", "职业院校毕业生职业技能等级证书取证率"⟩
theorem rule_027ae7662446_7 (e : Evidence) :
    review check_027ae7662446_7 e = .missing ↔ gap check_027ae7662446_7 e :=
  gap_iff check_027ae7662446_7 e
example : tests check_027ae7662446_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十二条（节选）　国家机关、企事业单位和社会组织应当将文明行为培训纳入本单位入职培训、岗位培训内容。
纳入或列入事项
-/
def check_25db63ff0069_22 : Rule := ⟨.includeIn "本单位入职培训、岗位培训内容", "国家机关、企事业单位和社会组织", "文明行为培训"⟩
theorem rule_25db63ff0069_22 (e : Evidence) :
    review check_25db63ff0069_22 e = .missing ↔ gap check_25db63ff0069_22 e :=
  gap_iff check_25db63ff0069_22 e
example : tests check_25db63ff0069_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第三条（节选）　市、县（市、区）人民政府应当将母婴设施建设纳入公共服务设施建设规划，
纳入或列入事项
-/
def check_f51160a49b48_3 : Rule := ⟨.includeIn "公共服务设施建设规划", "市、县（市、区）人民政府", "母婴设施建设"⟩
theorem rule_f51160a49b48_3 (e : Evidence) :
    review check_f51160a49b48_3 e = .missing ↔ gap check_f51160a49b48_3 e :=
  gap_iff check_f51160a49b48_3 e
example : tests check_f51160a49b48_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第九条（节选）　市、相关县（市、区）人民政府应当建立健全浙东唐诗之路文化资源数字化管理机制，
建立与健全事项
-/
def check_ac19a48ff19b_9 : Rule := ⟨.both, "市、相关县（市、区）人民政府", "浙东唐诗之路文化资源数字化管理机制"⟩
theorem rule_ac19a48ff19b_9 (e : Evidence) :
    review check_ac19a48ff19b_9 e = .missing ↔ gap check_ac19a48ff19b_9 e :=
  gap_iff check_ac19a48ff19b_9 e
example : tests check_ac19a48ff19b_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十八条（节选）　市、相关县（市、区）人民政府及其有关部门应当制定相关政策，
制定文件
-/
def check_ac19a48ff19b_28 : Rule := ⟨.formulate, "市、相关县（市、区）人民政府及其有关部门", "相关政策"⟩
theorem rule_ac19a48ff19b_28 (e : Evidence) :
    review check_ac19a48ff19b_28 e = .missing ↔ gap check_ac19a48ff19b_28 e :=
  gap_iff check_ac19a48ff19b_28 e
example : tests check_ac19a48ff19b_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第二十四条（节选）　市、县（市、区）人民代表大会常务委员会应当将海洋塑料废弃物治理工作纳入年度生态文明建设情况报告制度。
纳入或列入事项
-/
def check_938631de3541_24 : Rule := ⟨.includeIn "年度生态文明建设情况报告制度", "市、县（市、区）人民代表大会常务委员会", "海洋塑料废弃物治理工作"⟩
theorem rule_938631de3541_24 (e : Evidence) :
    review check_938631de3541_24 e = .missing ↔ gap check_938631de3541_24 e :=
  gap_iff check_938631de3541_24 e
example : tests check_938631de3541_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第二十二条（节选）　业主委员会应当建立财务管理制度，
建立或设立事项
-/
def check_2a6797460486_22 : Rule := ⟨.establish, "业主委员会", "财务管理制度"⟩
theorem rule_2a6797460486_22 (e : Evidence) :
    review check_2a6797460486_22 e = .missing ↔ gap check_2a6797460486_22 e :=
  gap_iff check_2a6797460486_22 e
example : tests check_2a6797460486_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第二十四条（节选）　特种设备安全监督管理部门应当建立电梯安全信息化监管体系，
建立或设立事项
-/
def check_8fe19cdc3d45_24 : Rule := ⟨.establish, "特种设备安全监督管理部门", "电梯安全信息化监管体系"⟩
theorem rule_8fe19cdc3d45_24 (e : Evidence) :
    review check_8fe19cdc3d45_24 e = .missing ↔ gap check_8fe19cdc3d45_24 e :=
  gap_iff check_8fe19cdc3d45_24 e
example : tests check_8fe19cdc3d45_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十一条（节选）　发展改革、经济和信息化等有关部门应当将促进企业参与校企合作、培养技术技能人才的相关内容纳入产业发展规划。
纳入或列入事项
-/
def check_1893699d781c_11 : Rule := ⟨.includeIn "产业发展规划", "发展改革、经济和信息化等有关部门", "促进企业参与校企合作、培养技术技能人才的相关内容"⟩
theorem rule_1893699d781c_11 (e : Evidence) :
    review check_1893699d781c_11 e = .missing ↔ gap check_1893699d781c_11 e :=
  gap_iff check_1893699d781c_11 e
example : tests check_1893699d781c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第二十一条（节选）　市、县（市、区）负责教育督导的机构应当将校企合作工作开展情况和有关单位履行工作职责情况纳入教育督导范围，
纳入或列入事项
-/
def check_1893699d781c_21 : Rule := ⟨.includeIn "教育督导范围", "市、县（市、区）负责教育督导的机构", "校企合作工作开展情况和有关单位履行工作职责情况"⟩
theorem rule_1893699d781c_21 (e : Evidence) :
    review check_1893699d781c_21 e = .missing ↔ gap check_1893699d781c_21 e :=
  gap_iff check_1893699d781c_21 e
example : tests check_1893699d781c_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第二十二条（节选）　职业院校应当建立过程管理和绩效评价制度，
建立或设立事项
-/
def check_1893699d781c_22 : Rule := ⟨.establish, "职业院校", "过程管理和绩效评价制度"⟩
theorem rule_1893699d781c_22 (e : Evidence) :
    review check_1893699d781c_22 e = .missing ↔ gap check_1893699d781c_22 e :=
  gap_iff check_1893699d781c_22 e
example : tests check_1893699d781c_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
