import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十六条（节选）　省、市人民政府及其财政、科技部门应当将示范区内符合条件的新技术、新产品、新服务纳入政府采购目录。
纳入或列入事项
-/
def check_db4bbb9103b7_26 : Rule := ⟨.includeIn "政府采购目录", "省、市人民政府及其财政、科技部门", "示范区内符合条件的新技术、新产品、新服务"⟩
theorem rule_db4bbb9103b7_26 (e : Evidence) :
    review check_db4bbb9103b7_26 e = .missing ↔ gap check_db4bbb9103b7_26 e :=
  gap_iff check_db4bbb9103b7_26 e
example : tests check_db4bbb9103b7_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十二条（节选）　管委会应当健全依法决策机制，
健全或完善事项
-/
def check_db4bbb9103b7_42 : Rule := ⟨.improve, "管委会", "依法决策机制"⟩
theorem rule_db4bbb9103b7_42 (e : Evidence) :
    review check_db4bbb9103b7_42 e = .missing ↔ gap check_db4bbb9103b7_42 e :=
  gap_iff check_db4bbb9103b7_42 e
example : tests check_db4bbb9103b7_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十三条（节选）　自贸试验区应当建立健全专家咨询机构，
建立与健全事项
-/
def check_42a3bf1a96dd_13 : Rule := ⟨.both, "自贸试验区", "专家咨询机构"⟩
theorem rule_42a3bf1a96dd_13 (e : Evidence) :
    review check_42a3bf1a96dd_13 e = .missing ↔ gap check_42a3bf1a96dd_13 e :=
  gap_iff check_42a3bf1a96dd_13 e
example : tests check_42a3bf1a96dd_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十五条（节选）　省人民政府应当建立自贸试验区与省内国家级开发区、重点产业园区协同发展机制，
建立或设立事项
-/
def check_42a3bf1a96dd_15 : Rule := ⟨.establish, "省人民政府", "自贸试验区与省内国家级开发区、重点产业园区协同发展机制"⟩
theorem rule_42a3bf1a96dd_15 (e : Evidence) :
    review check_42a3bf1a96dd_15 e = .missing ↔ gap check_42a3bf1a96dd_15 e :=
  gap_iff check_42a3bf1a96dd_15 e
example : tests check_42a3bf1a96dd_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十条（节选）　自贸试验区应当制定高层次人才和技能型人才的引进、培养、服务、激励等相关管理办法，
制定文件
-/
def check_42a3bf1a96dd_40 : Rule := ⟨.formulate, "自贸试验区", "高层次人才和技能型人才的引进、培养、服务、激励等相关管理办法"⟩
theorem rule_42a3bf1a96dd_40 (e : Evidence) :
    review check_42a3bf1a96dd_40 e = .missing ↔ gap check_42a3bf1a96dd_40 e :=
  gap_iff check_42a3bf1a96dd_40 e
example : tests check_42a3bf1a96dd_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十三条（节选）　自贸试验区应当制定产业发展战略规划，
制定文件
-/
def check_42a3bf1a96dd_43 : Rule := ⟨.formulate, "自贸试验区", "产业发展战略规划"⟩
theorem rule_42a3bf1a96dd_43 (e : Evidence) :
    review check_42a3bf1a96dd_43 e = .missing ↔ gap check_42a3bf1a96dd_43 e :=
  gap_iff check_42a3bf1a96dd_43 e
example : tests check_42a3bf1a96dd_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十二条（节选）　自贸试验区应当建立反垄断审查工作机制，
建立或设立事项
-/
def check_42a3bf1a96dd_62 : Rule := ⟨.establish, "自贸试验区", "反垄断审查工作机制"⟩
theorem rule_42a3bf1a96dd_62 (e : Evidence) :
    review check_42a3bf1a96dd_62 e = .missing ↔ gap check_42a3bf1a96dd_62 e :=
  gap_iff check_42a3bf1a96dd_62 e
example : tests check_42a3bf1a96dd_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十三条（节选）　自贸试验区应当完善公众参与制度，
健全或完善事项
-/
def check_42a3bf1a96dd_63 : Rule := ⟨.improve, "自贸试验区", "公众参与制度"⟩
theorem rule_42a3bf1a96dd_63 (e : Evidence) :
    review check_42a3bf1a96dd_63 e = .missing ↔ gap check_42a3bf1a96dd_63 e :=
  gap_iff check_42a3bf1a96dd_63 e
example : tests check_42a3bf1a96dd_63 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十八条（节选）　各专门委员会之间应当建立工作协同机制，
建立或设立事项
-/
def check_d82efa15a255_28 : Rule := ⟨.establish, "各专门委员会之间", "工作协同机制"⟩
theorem rule_d82efa15a255_28 (e : Evidence) :
    review check_d82efa15a255_28 e = .missing ↔ gap check_d82efa15a255_28 e :=
  gap_iff check_d82efa15a255_28 e
example : tests check_d82efa15a255_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十三条（节选）　省人民代表大会进行选举应当制定选举办法，
制定文件
-/
def check_84590a6880d3_43 : Rule := ⟨.formulate, "省人民代表大会进行选举", "选举办法"⟩
theorem rule_84590a6880d3_43 (e : Evidence) :
    review check_84590a6880d3_43 e = .missing ↔ gap check_84590a6880d3_43 e :=
  gap_iff check_84590a6880d3_43 e
example : tests check_84590a6880d3_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十六条（节选）　对于纳入本省定价目录的项目，政府定价机构应当制定具体的管理办法，
制定文件
-/
def check_6de1381e0511_16 : Rule := ⟨.formulate, "对于纳入本省定价目录的项目，政府定价机构", "具体的管理办法"⟩
theorem rule_6de1381e0511_16 (e : Evidence) :
    review check_6de1381e0511_16 e = .missing ↔ gap check_6de1381e0511_16 e :=
  gap_iff check_6de1381e0511_16 e
example : tests check_6de1381e0511_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十九条（节选）　价格主管部门应当建立鼓励和支持第三方组织参与定价听证的机制。
建立或设立事项
-/
def check_6de1381e0511_19 : Rule := ⟨.establish, "价格主管部门", "鼓励和支持第三方组织参与定价听证的机制"⟩
theorem rule_6de1381e0511_19 (e : Evidence) :
    review check_6de1381e0511_19 e = .missing ↔ gap check_6de1381e0511_19 e :=
  gap_iff check_6de1381e0511_19 e
example : tests check_6de1381e0511_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第十七条（节选）　国有独资企业、国有独资公司、国有资本控股公司应当建立健全企业法律顾问制度。
建立与健全事项
-/
def check_1607f82761db_17 : Rule := ⟨.both, "国有独资企业、国有独资公司、国有资本控股公司", "企业法律顾问制度"⟩
theorem rule_1607f82761db_17 (e : Evidence) :
    review check_1607f82761db_17 e = .missing ↔ gap check_1607f82761db_17 e :=
  gap_iff check_1607f82761db_17 e
example : tests check_1607f82761db_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第九条（节选）　会员二十五人以上的企业，应当建立工会委员会。
建立或设立事项
-/
def check_a5e0560f81e7_9 : Rule := ⟨.establish, "会员二十五人以上的企业，", "工会委员会"⟩
theorem rule_a5e0560f81e7_9 (e : Evidence) :
    review check_a5e0560f81e7_9 e = .missing ↔ gap check_a5e0560f81e7_9 e :=
  gap_iff check_a5e0560f81e7_9 e
example : tests check_a5e0560f81e7_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第六条（节选）　职工人数在一百人以上的企业，应当建立职工代表大会制度；
建立或设立事项
-/
def check_b9e68fa0a43b_6 : Rule := ⟨.establish, "职工人数在一百人以上的企业，", "职工代表大会制度"⟩
theorem rule_b9e68fa0a43b_6 (e : Evidence) :
    review check_b9e68fa0a43b_6 e = .missing ↔ gap check_b9e68fa0a43b_6 e :=
  gap_iff check_b9e68fa0a43b_6 e
example : tests check_b9e68fa0a43b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五十五条（节选）　县级以上人民政府应当建立健全优化营商环境检查通报、问题整改工作机制，
建立与健全事项
-/
def check_fccf89162cd6_55 : Rule := ⟨.both, "县级以上人民政府", "优化营商环境检查通报、问题整改工作机制"⟩
theorem rule_fccf89162cd6_55 (e : Evidence) :
    review check_fccf89162cd6_55 e = .missing ↔ gap check_fccf89162cd6_55 e :=
  gap_iff check_fccf89162cd6_55 e
example : tests check_fccf89162cd6_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第二十条（节选）　省人民政府农业农村主管部门应当制定茶叶质量安全追溯系统信息录入目录，
制定文件
-/
def check_77bfe32ea24e_20 : Rule := ⟨.formulate, "省人民政府农业农村主管部门", "茶叶质量安全追溯系统信息录入目录"⟩
theorem rule_77bfe32ea24e_20 (e : Evidence) :
    review check_77bfe32ea24e_20 e = .missing ↔ gap check_77bfe32ea24e_20 e :=
  gap_iff check_77bfe32ea24e_20 e
example : tests check_77bfe32ea24e_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第四条（节选）　省人民政府和革命老区所在地的市（州）、县级人民政府应当将革命老区发展纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_c07c8100ec8d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "省人民政府和革命老区所在地的市（州）、县级人民政府", "革命老区发展"⟩
theorem rule_c07c8100ec8d_4 (e : Evidence) :
    review check_c07c8100ec8d_4 e = .missing ↔ gap check_c07c8100ec8d_4 e :=
  gap_iff check_c07c8100ec8d_4 e
example : tests check_c07c8100ec8d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第六条（节选）　县（市、区）人民政府应当将全民健身工作纳入基层公共服务体系，
纳入或列入事项
-/
def check_6b7b02789fb2_6 : Rule := ⟨.includeIn "基层公共服务体系", "县（市、区）人民政府", "全民健身工作"⟩
theorem rule_6b7b02789fb2_6 (e : Evidence) :
    review check_6b7b02789fb2_6 e = .missing ↔ gap check_6b7b02789fb2_6 e :=
  gap_iff check_6b7b02789fb2_6 e
example : tests check_6b7b02789fb2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十二条（节选）　各级全面深化改革领导机构及其办事机构、专项领导机构和改革项目牵头单位应当健全分级督察责任体系，
健全或完善事项
-/
def check_48e33b1633c8_32 : Rule := ⟨.improve, "各级全面深化改革领导机构及其办事机构、专项领导机构和改革项目牵头单位", "分级督察责任体系"⟩
theorem rule_48e33b1633c8_32 (e : Evidence) :
    review check_48e33b1633c8_32 e = .missing ↔ gap check_48e33b1633c8_32 e :=
  gap_iff check_48e33b1633c8_32 e
example : tests check_48e33b1633c8_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第二十九条（节选）　公共文化设施管理单位应当建立服务公示制度，
建立或设立事项
-/
def check_944564c8d6fe_29 : Rule := ⟨.establish, "公共文化设施管理单位", "服务公示制度"⟩
theorem rule_944564c8d6fe_29 (e : Evidence) :
    review check_944564c8d6fe_29 e = .missing ↔ gap check_944564c8d6fe_29 e :=
  gap_iff check_944564c8d6fe_29 e
example : tests check_944564c8d6fe_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十七条（节选）　人民法院、人民检察院、公安机关以及其他行政执法机关应当建立健全以案释法工作制度，
建立与健全事项
-/
def check_bd33d7233293_17 : Rule := ⟨.both, "人民法院、人民检察院、公安机关以及其他行政执法机关", "以案释法工作制度"⟩
theorem rule_bd33d7233293_17 (e : Evidence) :
    review check_bd33d7233293_17 e = .missing ↔ gap check_bd33d7233293_17 e :=
  gap_iff check_bd33d7233293_17 e
example : tests check_bd33d7233293_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十三条（节选）　省人民政府民政部门应当制定统一的供养服务机构服务规范和标准。
制定文件
-/
def check_d1ef06c1e5ea_23 : Rule := ⟨.formulate, "省人民政府民政部门", "统一的供养服务机构服务规范和标准"⟩
theorem rule_d1ef06c1e5ea_23 (e : Evidence) :
    review check_d1ef06c1e5ea_23 e = .missing ↔ gap check_d1ef06c1e5ea_23 e :=
  gap_iff check_d1ef06c1e5ea_23 e
example : tests check_d1ef06c1e5ea_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十九条（节选）　供养服务机构应当建立健全安全制度，
建立与健全事项
-/
def check_d1ef06c1e5ea_29 : Rule := ⟨.both, "供养服务机构", "安全制度"⟩
theorem rule_d1ef06c1e5ea_29 (e : Evidence) :
    review check_d1ef06c1e5ea_29 e = .missing ↔ gap check_d1ef06c1e5ea_29 e :=
  gap_iff check_d1ef06c1e5ea_29 e
example : tests check_d1ef06c1e5ea_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十一条（节选）　各级财政部门应当设立财政扶贫资金专户，
建立或设立事项
-/
def check_26c40f5c1c83_41 : Rule := ⟨.establish, "各级财政部门", "财政扶贫资金专户"⟩
theorem rule_26c40f5c1c83_41 (e : Evidence) :
    review check_26c40f5c1c83_41 e = .missing ↔ gap check_26c40f5c1c83_41 e :=
  gap_iff check_26c40f5c1c83_41 e
example : tests check_26c40f5c1c83_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十条（节选）　省人民政府应当建立对分洪区的扶持和补偿、救助制度。
建立或设立事项
-/
def check_65e679f0a48d_30 : Rule := ⟨.establish, "省人民政府", "对分洪区的扶持和补偿、救助制度"⟩
theorem rule_65e679f0a48d_30 (e : Evidence) :
    review check_65e679f0a48d_30 e = .missing ↔ gap check_65e679f0a48d_30 e :=
  gap_iff check_65e679f0a48d_30 e
example : tests check_65e679f0a48d_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第九条（节选）　县级以上人民政府以及公安、教育、民政、卫生健康、司法行政等相关部门和人民法院、人民检察院、人民团体、社会组织应当将预防和制止家庭暴力相关知识和技能纳入业务培训，
纳入或列入事项
-/
def check_6a402c77fa88_9 : Rule := ⟨.includeIn "业务培训", "县级以上人民政府以及公安、教育、民政、卫生健康、司法行政等相关部门和人民法院、人民检察院、人民团体、社会组织", "预防和制止家庭暴力相关知识和技能"⟩
theorem rule_6a402c77fa88_9 (e : Evidence) :
    review check_6a402c77fa88_9 e = .missing ↔ gap check_6a402c77fa88_9 e :=
  gap_iff check_6a402c77fa88_9 e
example : tests check_6a402c77fa88_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十一条（节选）　县级以上人民政府应当建立健全反家庭暴力工作信息沟通机制，
建立与健全事项
-/
def check_6a402c77fa88_31 : Rule := ⟨.both, "县级以上人民政府", "反家庭暴力工作信息沟通机制"⟩
theorem rule_6a402c77fa88_31 (e : Evidence) :
    review check_6a402c77fa88_31 e = .missing ↔ gap check_6a402c77fa88_31 e :=
  gap_iff check_6a402c77fa88_31 e
example : tests check_6a402c77fa88_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五十一条（节选）　司法行政部门、司法鉴定行业协会应当建立投诉举报事项行政处罚与行业惩戒衔接制度。
建立或设立事项
-/
def check_8d9affa2c75a_51 : Rule := ⟨.establish, "司法行政部门、司法鉴定行业协会", "投诉举报事项行政处罚与行业惩戒衔接制度"⟩
theorem rule_8d9affa2c75a_51 (e : Evidence) :
    review check_8d9affa2c75a_51 e = .missing ↔ gap check_8d9affa2c75a_51 e :=
  gap_iff check_8d9affa2c75a_51 e
example : tests check_8d9affa2c75a_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第三十七条（节选）　县级以上人民代表大会常务委员会应当将规范性文件备案审查工作纳入常务委员会年度工作要点、立法工作计划、监督工作计划，
纳入或列入事项
-/
def check_062169a98956_37 : Rule := ⟨.includeIn "常务委员会年度工作要点、立法工作计划、监督工作计划", "县级以上人民代表大会常务委员会", "规范性文件备案审查工作"⟩
theorem rule_062169a98956_37 (e : Evidence) :
    review check_062169a98956_37 e = .missing ↔ gap check_062169a98956_37 e :=
  gap_iff check_062169a98956_37 e
example : tests check_062169a98956_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三十条（节选）　各级人民政府及有关部门和可能发生土壤污染事故的企业事业单位，应当制定土壤污染事故的应急预案，
制定文件
-/
def check_b306c911ce54_30 : Rule := ⟨.formulate, "各级人民政府及有关部门和可能发生土壤污染事故的企业事业单位，", "土壤污染事故的应急预案"⟩
theorem rule_b306c911ce54_30 (e : Evidence) :
    review check_b306c911ce54_30 e = .missing ↔ gap check_b306c911ce54_30 e :=
  gap_iff check_b306c911ce54_30 e
example : tests check_b306c911ce54_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四十九条（节选）　县级以上人民政府及其负有土壤污染防治监督管理职责的部门，应当建立土壤环境信息公开与发布制度，
建立或设立事项
-/
def check_b306c911ce54_49 : Rule := ⟨.establish, "县级以上人民政府及其负有土壤污染防治监督管理职责的部门，", "土壤环境信息公开与发布制度"⟩
theorem rule_b306c911ce54_49 (e : Evidence) :
    review check_b306c911ce54_49 e = .missing ↔ gap check_b306c911ce54_49 e :=
  gap_iff check_b306c911ce54_49 e
example : tests check_b306c911ce54_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第四十一条（节选）　省地方金融监督管理部门应当建立地方金融组织信息公示制度和分类监督管理制度，
建立或设立事项
-/
def check_4f44de9d7fdf_41 : Rule := ⟨.establish, "省地方金融监督管理部门", "地方金融组织信息公示制度和分类监督管理制度"⟩
theorem rule_4f44de9d7fdf_41 (e : Evidence) :
    review check_4f44de9d7fdf_41 e = .missing ↔ gap check_4f44de9d7fdf_41 e :=
  gap_iff check_4f44de9d7fdf_41 e
example : tests check_4f44de9d7fdf_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三条（节选）　县级以上人民政府确定需要编制规划的村庄，应当编制村庄规划。
编制文件
-/
def check_8182a9dcd187_3 : Rule := ⟨.compile, "县级以上人民政府确定需要编制规划的村庄，", "村庄规划"⟩
theorem rule_8182a9dcd187_3 (e : Evidence) :
    review check_8182a9dcd187_3 e = .missing ↔ gap check_8182a9dcd187_3 e :=
  gap_iff check_8182a9dcd187_3 e
example : tests check_8182a9dcd187_3 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十四条（节选）　县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当建立大气污染防治信息公开制度，
建立或设立事项
-/
def check_5be3f7717b57_74 : Rule := ⟨.establish, "县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", "大气污染防治信息公开制度"⟩
theorem rule_5be3f7717b57_74 (e : Evidence) :
    review check_5be3f7717b57_74 e = .missing ↔ gap check_5be3f7717b57_74 e :=
  gap_iff check_5be3f7717b57_74 e
example : tests check_5be3f7717b57_74 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十一条（节选）　宗教团体应当建立宗教教职人员档案。
建立或设立事项
-/
def check_eb60720ae008_31 : Rule := ⟨.establish, "宗教团体", "宗教教职人员档案"⟩
theorem rule_eb60720ae008_31 (e : Evidence) :
    review check_eb60720ae008_31 e = .missing ↔ gap check_eb60720ae008_31 e :=
  gap_iff check_eb60720ae008_31 e
example : tests check_eb60720ae008_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十五条（节选）　研究开发机构、高等院校的主管部门以及财政、科学技术、人力资源和社会保障等相关部门应当建立、完善以科技成果转化结果为导向的绩效考核评价体系，
建立与健全事项
-/
def check_3c92c55ac398_15 : Rule := ⟨.both, "研究开发机构、高等院校的主管部门以及财政、科学技术、人力资源和社会保障等相关部门", "以科技成果转化结果为导向的绩效考核评价体系"⟩
theorem rule_3c92c55ac398_15 (e : Evidence) :
    review check_3c92c55ac398_15 e = .missing ↔ gap check_3c92c55ac398_15 e :=
  gap_iff check_3c92c55ac398_15 e
example : tests check_3c92c55ac398_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十五条（节选）　农民专业合作社应当建立健全财务管理制度，
建立与健全事项
-/
def check_a62a4bae143c_15 : Rule := ⟨.both, "农民专业合作社", "财务管理制度"⟩
theorem rule_a62a4bae143c_15 (e : Evidence) :
    review check_a62a4bae143c_15 e = .missing ↔ gap check_a62a4bae143c_15 e :=
  gap_iff check_a62a4bae143c_15 e
example : tests check_a62a4bae143c_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三条（节选）　常务委员会与本级人民政府、人民法院和人民检察院应当建立工作联系制度，
建立或设立事项
-/
def check_7398f4c8ec8c_3 : Rule := ⟨.establish, "常务委员会与本级人民政府、人民法院和人民检察院", "工作联系制度"⟩
theorem rule_7398f4c8ec8c_3 (e : Evidence) :
    review check_7398f4c8ec8c_3 e = .missing ↔ gap check_7398f4c8ec8c_3 e :=
  gap_iff check_7398f4c8ec8c_3 e
example : tests check_7398f4c8ec8c_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第七条（节选）　学校及其他教育机构应当把学生使用国家通用语言文字的能力纳入培养目标，
纳入或列入事项
-/
def check_bedfb3cb109e_7 : Rule := ⟨.includeIn "培养目标", "学校及其他教育机构", "学生使用国家通用语言文字的能力"⟩
theorem rule_bedfb3cb109e_7 (e : Evidence) :
    review check_bedfb3cb109e_7 e = .missing ↔ gap check_bedfb3cb109e_7 e :=
  gap_iff check_bedfb3cb109e_7 e
example : tests check_bedfb3cb109e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十四条（节选）　广告经营者、广告发布者应当建立广告档案管理制度。
建立或设立事项
-/
def check_926344260f0c_14 : Rule := ⟨.establish, "广告经营者、广告发布者", "广告档案管理制度"⟩
theorem rule_926344260f0c_14 (e : Evidence) :
    review check_926344260f0c_14 e = .missing ↔ gap check_926344260f0c_14 e :=
  gap_iff check_926344260f0c_14 e
example : tests check_926344260f0c_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十五条（节选）　文物保护单位和文物收藏单位应当建立健全安全保卫及消防安全责任制。
建立与健全事项
-/
def check_803b2cd5f430_25 : Rule := ⟨.both, "文物保护单位和文物收藏单位", "安全保卫及消防安全责任制"⟩
theorem rule_803b2cd5f430_25 (e : Evidence) :
    review check_803b2cd5f430_25 e = .missing ↔ gap check_803b2cd5f430_25 e :=
  gap_iff check_803b2cd5f430_25 e
example : tests check_803b2cd5f430_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十五条（节选）　县级以上人民政府水行政主管部门应当建立健全水政监督检查制度，
建立与健全事项
-/
def check_516d8b90dda1_35 : Rule := ⟨.both, "县级以上人民政府水行政主管部门", "水政监督检查制度"⟩
theorem rule_516d8b90dda1_35 (e : Evidence) :
    review check_516d8b90dda1_35 e = .missing ↔ gap check_516d8b90dda1_35 e :=
  gap_iff check_516d8b90dda1_35 e
example : tests check_516d8b90dda1_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第七条（节选）　全社会应当将弘扬孝亲敬老纳入社会主义核心价值观宣传教育，
纳入或列入事项
-/
def check_ae7d3f2562ee_7 : Rule := ⟨.includeIn "社会主义核心价值观宣传教育", "全社会", "弘扬孝亲敬老"⟩
theorem rule_ae7d3f2562ee_7 (e : Evidence) :
    review check_ae7d3f2562ee_7 e = .missing ↔ gap check_ae7d3f2562ee_7 e :=
  gap_iff check_ae7d3f2562ee_7 e
example : tests check_ae7d3f2562ee_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第二十三条（节选）　为老年人提供社会优待服务的政府相关部门和单位应当建立健全信息反馈机制，
建立与健全事项
-/
def check_ae7d3f2562ee_23 : Rule := ⟨.both, "为老年人提供社会优待服务的政府相关部门和单位", "信息反馈机制"⟩
theorem rule_ae7d3f2562ee_23 (e : Evidence) :
    review check_ae7d3f2562ee_23 e = .missing ↔ gap check_ae7d3f2562ee_23 e :=
  gap_iff check_ae7d3f2562ee_23 e
example : tests check_ae7d3f2562ee_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十七条（节选）　教育、劳动和社会保障行政部门应当建立规范有序的职业教育招生制度，
建立或设立事项
-/
def check_f1126cabf11c_17 : Rule := ⟨.establish, "教育、劳动和社会保障行政部门", "规范有序的职业教育招生制度"⟩
theorem rule_f1126cabf11c_17 (e : Evidence) :
    review check_f1126cabf11c_17 e = .missing ↔ gap check_f1126cabf11c_17 e :=
  gap_iff check_f1126cabf11c_17 e
example : tests check_f1126cabf11c_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十二条（节选）　学校、幼儿园应当建立健全家庭教育指导工作制度，
建立与健全事项
-/
def check_ab603a8d45d2_22 : Rule := ⟨.both, "学校、幼儿园", "家庭教育指导工作制度"⟩
theorem rule_ab603a8d45d2_22 (e : Evidence) :
    review check_ab603a8d45d2_22 e = .missing ↔ gap check_ab603a8d45d2_22 e :=
  gap_iff check_ab603a8d45d2_22 e
example : tests check_ab603a8d45d2_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十四条（节选）　学校、幼儿园应当建立家长委员会，
建立或设立事项
-/
def check_ab603a8d45d2_24 : Rule := ⟨.establish, "学校、幼儿园", "家长委员会"⟩
theorem rule_ab603a8d45d2_24 (e : Evidence) :
    review check_ab603a8d45d2_24 e = .missing ↔ gap check_ab603a8d45d2_24 e :=
  gap_iff check_ab603a8d45d2_24 e
example : tests check_ab603a8d45d2_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第十条（节选）　县级以上人民政府安排政府投资和确定重大建设项目，应当将增加就业岗位作为评价项目的重要指标纳入评估制度，
纳入或列入事项
-/
def check_436973e351c5_10 : Rule := ⟨.includeIn "评估制度", "县级以上人民政府安排政府投资和确定重大建设项目，", "增加就业岗位作为评价项目的重要指标"⟩
theorem rule_436973e351c5_10 (e : Evidence) :
    review check_436973e351c5_10 e = .missing ↔ gap check_436973e351c5_10 e :=
  gap_iff check_436973e351c5_10 e
example : tests check_436973e351c5_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第五十一条（节选）　县级以上人民政府应当建立、完善职业教育的奖励、助学制度，
建立与健全事项
-/
def check_436973e351c5_51 : Rule := ⟨.both, "县级以上人民政府", "职业教育的奖励、助学制度"⟩
theorem rule_436973e351c5_51 (e : Evidence) :
    review check_436973e351c5_51 e = .missing ↔ gap check_436973e351c5_51 e :=
  gap_iff check_436973e351c5_51 e
example : tests check_436973e351c5_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十九条（节选）　工会应当建立健全劳动法律监督投诉举报制度，
建立与健全事项
-/
def check_72726385ed4a_19 : Rule := ⟨.both, "工会", "劳动法律监督投诉举报制度"⟩
theorem rule_72726385ed4a_19 (e : Evidence) :
    review check_72726385ed4a_19 e = .missing ↔ gap check_72726385ed4a_19 e :=
  gap_iff check_72726385ed4a_19 e
example : tests check_72726385ed4a_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十条（节选）　县级以上地方总工会应当健全劳动法律监督评价机制，
健全或完善事项
-/
def check_72726385ed4a_30 : Rule := ⟨.improve, "县级以上地方总工会", "劳动法律监督评价机制"⟩
theorem rule_72726385ed4a_30 (e : Evidence) :
    review check_72726385ed4a_30 e = .missing ↔ gap check_72726385ed4a_30 e :=
  gap_iff check_72726385ed4a_30 e
example : tests check_72726385ed4a_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十一条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当建立健全矛盾风险隐患排查、监测、预警、处置和反馈制度，
建立与健全事项
-/
def check_1f657c3caf6d_11 : Rule := ⟨.both, "国家机关、人民团体、企业事业单位以及其他组织", "矛盾风险隐患排查、监测、预警、处置和反馈制度"⟩
theorem rule_1f657c3caf6d_11 (e : Evidence) :
    review check_1f657c3caf6d_11 e = .missing ↔ gap check_1f657c3caf6d_11 e :=
  gap_iff check_1f657c3caf6d_11 e
example : tests check_1f657c3caf6d_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第三十五条（节选）　广播电视播出机构、信息网络传播视听节目服务单位、公共视听载体运营单位应当建立节目审查制度，
建立或设立事项
-/
def check_361ff688f952_35 : Rule := ⟨.establish, "广播电视播出机构、信息网络传播视听节目服务单位、公共视听载体运营单位", "节目审查制度"⟩
theorem rule_361ff688f952_35 (e : Evidence) :
    review check_361ff688f952_35 e = .missing ↔ gap check_361ff688f952_35 e :=
  gap_iff check_361ff688f952_35 e
example : tests check_361ff688f952_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十八条（节选）　开发区应当建立安全风险评估论证机制，
建立或设立事项
-/
def check_6bc1d3a5fdd7_18 : Rule := ⟨.establish, "开发区", "安全风险评估论证机制"⟩
theorem rule_6bc1d3a5fdd7_18 (e : Evidence) :
    review check_6bc1d3a5fdd7_18 e = .missing ↔ gap check_6bc1d3a5fdd7_18 e :=
  gap_iff check_6bc1d3a5fdd7_18 e
example : tests check_6bc1d3a5fdd7_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第二十一条（节选）　开发区应当建立和完善投资主体多元化、融资渠道多样化、资本管理市场化的运营管理机制。
建立与健全事项
-/
def check_6bc1d3a5fdd7_21 : Rule := ⟨.both, "开发区", "投资主体多元化、融资渠道多样化、资本管理市场化的运营管理机制"⟩
theorem rule_6bc1d3a5fdd7_21 (e : Evidence) :
    review check_6bc1d3a5fdd7_21 e = .missing ↔ gap check_6bc1d3a5fdd7_21 e :=
  gap_iff check_6bc1d3a5fdd7_21 e
example : tests check_6bc1d3a5fdd7_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第三十三条（节选）　开发区应当建立和完善综合服务和促进体系，
建立与健全事项
-/
def check_6bc1d3a5fdd7_33 : Rule := ⟨.both, "开发区", "综合服务和促进体系"⟩
theorem rule_6bc1d3a5fdd7_33 (e : Evidence) :
    review check_6bc1d3a5fdd7_33 e = .missing ↔ gap check_6bc1d3a5fdd7_33 e :=
  gap_iff check_6bc1d3a5fdd7_33 e
example : tests check_6bc1d3a5fdd7_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十六条（节选）　教育行政主管部门、学校等应当将志愿服务教育纳入青少年思想品德教育内容，
纳入或列入事项
-/
def check_2ea001829bc1_36 : Rule := ⟨.includeIn "青少年思想品德教育内容", "教育行政主管部门、学校等", "志愿服务教育"⟩
theorem rule_2ea001829bc1_36 (e : Evidence) :
    review check_2ea001829bc1_36 e = .missing ↔ gap check_2ea001829bc1_36 e :=
  gap_iff check_2ea001829bc1_36 e
example : tests check_2ea001829bc1_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第三十八条（节选）　县级人民政府民政部门以及乡镇人民政府、街道办事处应当完善城乡基层社会捐赠体系，
健全或完善事项
-/
def check_43035e93b678_38 : Rule := ⟨.improve, "县级人民政府民政部门以及乡镇人民政府、街道办事处", "城乡基层社会捐赠体系"⟩
theorem rule_43035e93b678_38 (e : Evidence) :
    review check_43035e93b678_38 e = .missing ↔ gap check_43035e93b678_38 e :=
  gap_iff check_43035e93b678_38 e
example : tests check_43035e93b678_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第四十四条（节选）　景区应当建立门票预约制度，
建立或设立事项
-/
def check_f1ee77ccddae_44 : Rule := ⟨.establish, "景区", "门票预约制度"⟩
theorem rule_f1ee77ccddae_44 (e : Evidence) :
    review check_f1ee77ccddae_44 e = .missing ↔ gap check_f1ee77ccddae_44 e :=
  gap_iff check_f1ee77ccddae_44 e
example : tests check_f1ee77ccddae_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十九条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案管理制度，
建立与健全事项
-/
def check_068a878dedaa_19 : Rule := ⟨.both, "档案馆和机关、团体、企业事业单位以及其他组织", "档案管理制度"⟩
theorem rule_068a878dedaa_19 (e : Evidence) :
    review check_068a878dedaa_19 e = .missing ↔ gap check_068a878dedaa_19 e :=
  gap_iff check_068a878dedaa_19 e
example : tests check_068a878dedaa_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十二条（节选）　实施既有建筑节能改造，应当制定节能改造方案，
制定文件
-/
def check_eb0208c26ead_22 : Rule := ⟨.formulate, "实施既有建筑节能改造，", "节能改造方案"⟩
theorem rule_eb0208c26ead_22 (e : Evidence) :
    review check_eb0208c26ead_22 e = .missing ↔ gap check_eb0208c26ead_22 e :=
  gap_iff check_eb0208c26ead_22 e
example : tests check_eb0208c26ead_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三十三条（节选）　教育部门应当将气象灾害防御知识纳入有关教学内容，
纳入或列入事项
-/
def check_8d472559ef07_33 : Rule := ⟨.includeIn "有关教学内容", "教育部门", "气象灾害防御知识"⟩
theorem rule_8d472559ef07_33 (e : Evidence) :
    review check_8d472559ef07_33 e = .missing ↔ gap check_8d472559ef07_33 e :=
  gap_iff check_8d472559ef07_33 e
example : tests check_8d472559ef07_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第四十五条（节选）　跨行政区域江河、湖泊、水库、运河所在地人民政府及其有关部门应当建立联席会商制度，
建立或设立事项
-/
def check_11584eabb1f8_45 : Rule := ⟨.establish, "跨行政区域江河、湖泊、水库、运河所在地人民政府及其有关部门", "联席会商制度"⟩
theorem rule_11584eabb1f8_45 (e : Evidence) :
    review check_11584eabb1f8_45 e = .missing ↔ gap check_11584eabb1f8_45 e :=
  gap_iff check_11584eabb1f8_45 e
example : tests check_11584eabb1f8_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二十四条（节选）　同一通航河流上建有多梯级通航建筑物的，相关航道管理部门应当建立协调联动机制，
建立或设立事项
-/
def check_9e49b8e8a7f1_24 : Rule := ⟨.establish, "同一通航河流上建有多梯级通航建筑物的，相关航道管理部门", "协调联动机制"⟩
theorem rule_9e49b8e8a7f1_24 (e : Evidence) :
    review check_9e49b8e8a7f1_24 e = .missing ↔ gap check_9e49b8e8a7f1_24 e :=
  gap_iff check_9e49b8e8a7f1_24 e
example : tests check_9e49b8e8a7f1_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第十六条（节选）　汉江流域县级以上人民政府生态环境主管部门应当制定本行政区域的实施方案，
制定文件
-/
def check_c678db679fa1_16 : Rule := ⟨.formulate, "汉江流域县级以上人民政府生态环境主管部门", "本行政区域的实施方案"⟩
theorem rule_c678db679fa1_16 (e : Evidence) :
    review check_c678db679fa1_16 e = .missing ↔ gap check_c678db679fa1_16 e :=
  gap_iff check_c678db679fa1_16 e
example : tests check_c678db679fa1_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十九条（节选）　县级以上人民政府应当建立完善流动人口服务保障机制，
建立与健全事项
-/
def check_176346ce7c47_19 : Rule := ⟨.both, "县级以上人民政府", "流动人口服务保障机制"⟩
theorem rule_176346ce7c47_19 (e : Evidence) :
    review check_176346ce7c47_19 e = .missing ↔ gap check_176346ce7c47_19 e :=
  gap_iff check_176346ce7c47_19 e
example : tests check_176346ce7c47_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第三十七条（节选）　县级以上人民政府公安、人力资源和社会保障、教育等有关部门和单位应当设立流动人口维权救助热线电话，
建立或设立事项
-/
def check_176346ce7c47_37 : Rule := ⟨.establish, "县级以上人民政府公安、人力资源和社会保障、教育等有关部门和单位", "流动人口维权救助热线电话"⟩
theorem rule_176346ce7c47_37 (e : Evidence) :
    review check_176346ce7c47_37 e = .missing ↔ gap check_176346ce7c47_37 e :=
  gap_iff check_176346ce7c47_37 e
example : tests check_176346ce7c47_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第十三条（节选）　对重要湖泊的保护，省人民政府应当建立生态保护补偿机制，
建立或设立事项
-/
def check_a6386d3bf255_13 : Rule := ⟨.establish, "对重要湖泊的保护，省人民政府", "生态保护补偿机制"⟩
theorem rule_a6386d3bf255_13 (e : Evidence) :
    review check_a6386d3bf255_13 e = .missing ↔ gap check_a6386d3bf255_13 e :=
  gap_iff check_a6386d3bf255_13 e
example : tests check_a6386d3bf255_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第三十一条（节选）　燃气燃烧器具安装维修企业应当建立燃气用户档案，
建立或设立事项
-/
def check_1b1bd60fbc4c_31 : Rule := ⟨.establish, "燃气燃烧器具安装维修企业", "燃气用户档案"⟩
theorem rule_1b1bd60fbc4c_31 (e : Evidence) :
    review check_1b1bd60fbc4c_31 e = .missing ↔ gap check_1b1bd60fbc4c_31 e :=
  gap_iff check_1b1bd60fbc4c_31 e
example : tests check_1b1bd60fbc4c_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第十六条（节选）　城镇新建、改建、扩建各类公共场所（包括学校、托幼机构等），应当将卫生基础设施纳入建设项目，
纳入或列入事项
-/
def check_9b9720f8ac2b_16 : Rule := ⟨.includeIn "建设项目", "城镇新建、改建、扩建各类公共场所（包括学校、托幼机构等），", "卫生基础设施"⟩
theorem rule_9b9720f8ac2b_16 (e : Evidence) :
    review check_9b9720f8ac2b_16 e = .missing ↔ gap check_9b9720f8ac2b_16 e :=
  gap_iff check_9b9720f8ac2b_16 e
example : tests check_9b9720f8ac2b_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六条（节选）　街道办事处、乡镇人民政府应当建立物业服务联席会议制度。
建立或设立事项
-/
def check_298c3d502484_6 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "物业服务联席会议制度"⟩
theorem rule_298c3d502484_6 (e : Evidence) :
    review check_298c3d502484_6 e = .missing ↔ gap check_298c3d502484_6 e :=
  gap_iff check_298c3d502484_6 e
example : tests check_298c3d502484_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十七条（节选）　对配套设施设备不齐全的老旧住宅区，县级以上人民政府应当制定老旧住宅区物业改造规划和年度实施计划，
制定文件
-/
def check_298c3d502484_17 : Rule := ⟨.formulate, "对配套设施设备不齐全的老旧住宅区，县级以上人民政府", "老旧住宅区物业改造规划和年度实施计划"⟩
theorem rule_298c3d502484_17 (e : Evidence) :
    review check_298c3d502484_17 e = .missing ↔ gap check_298c3d502484_17 e :=
  gap_iff check_298c3d502484_17 e
example : tests check_298c3d502484_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第四十条（节选）　县级以上人民政府房产行政主管部门应当建立物业服务企业考核和信用评价体系，
建立或设立事项
-/
def check_298c3d502484_40 : Rule := ⟨.establish, "县级以上人民政府房产行政主管部门", "物业服务企业考核和信用评价体系"⟩
theorem rule_298c3d502484_40 (e : Evidence) :
    review check_298c3d502484_40 e = .missing ↔ gap check_298c3d502484_40 e :=
  gap_iff check_298c3d502484_40 e
example : tests check_298c3d502484_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十条（节选）　县级以上人民政府应当将电力发展规划纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_1bdfdbe77caf_10 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "电力发展规划"⟩
theorem rule_1bdfdbe77caf_10 (e : Evidence) :
    review check_1bdfdbe77caf_10 e = .missing ↔ gap check_1bdfdbe77caf_10 e :=
  gap_iff check_1bdfdbe77caf_10 e
example : tests check_1bdfdbe77caf_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十二条（节选）　编制城市新区、旧城区改造及工业园区规划，应当将电力设施布局规划纳入其控制性详细规划，
纳入或列入事项
-/
def check_1bdfdbe77caf_12 : Rule := ⟨.includeIn "其控制性详细规划", "编制城市新区、旧城区改造及工业园区规划，", "电力设施布局规划"⟩
theorem rule_1bdfdbe77caf_12 (e : Evidence) :
    review check_1bdfdbe77caf_12 e = .missing ↔ gap check_1bdfdbe77caf_12 e :=
  gap_iff check_1bdfdbe77caf_12 e
example : tests check_1bdfdbe77caf_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第十八条（节选）　省、相关设区的市和县（市、区）人民政府科学技术主管部门应当将磷石膏污染防治以及综合利用的技术创新纳入本级科技发展规划和相关科技计划，
纳入或列入事项
-/
def check_218f6b4eadcd_18 : Rule := ⟨.includeIn "本级科技发展规划和相关科技计划", "省、相关设区的市和县（市、区）人民政府科学技术主管部门", "磷石膏污染防治以及综合利用的技术创新"⟩
theorem rule_218f6b4eadcd_18 (e : Evidence) :
    review check_218f6b4eadcd_18 e = .missing ↔ gap check_218f6b4eadcd_18 e :=
  gap_iff check_218f6b4eadcd_18 e
example : tests check_218f6b4eadcd_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第五十二条（节选）　省人民政府及其有关部门应当将科技创新项目优先纳入重点项目库，
纳入或列入事项
-/
def check_b5e8166d7f08_52 : Rule := ⟨.includeIn "重点项目库", "省人民政府及其有关部门", "科技创新项目优先"⟩
theorem rule_b5e8166d7f08_52 (e : Evidence) :
    review check_b5e8166d7f08_52 e = .missing ↔ gap check_b5e8166d7f08_52 e :=
  gap_iff check_b5e8166d7f08_52 e
example : tests check_b5e8166d7f08_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十三条（节选）　省红十字会应当建立全省红十字应急救援体系，
建立或设立事项
-/
def check_0bf31ff8f023_13 : Rule := ⟨.establish, "省红十字会", "全省红十字应急救援体系"⟩
theorem rule_0bf31ff8f023_13 (e : Evidence) :
    review check_0bf31ff8f023_13 e = .missing ↔ gap check_0bf31ff8f023_13 e :=
  gap_iff check_0bf31ff8f023_13 e
example : tests check_0bf31ff8f023_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十六条（节选）　县级以上红十字会应当完善信息公开制度，
健全或完善事项
-/
def check_0bf31ff8f023_26 : Rule := ⟨.improve, "县级以上红十字会", "信息公开制度"⟩
theorem rule_0bf31ff8f023_26 (e : Evidence) :
    review check_0bf31ff8f023_26 e = .missing ↔ gap check_0bf31ff8f023_26 e :=
  gap_iff check_0bf31ff8f023_26 e
example : tests check_0bf31ff8f023_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第二十六条（节选）　县级以上人民政府应当建立健全政府、企业事业单位、社会力量、受教育者等多元主体分担和筹措老年教育资金机制，
建立与健全事项
-/
def check_f8543bf344ec_26 : Rule := ⟨.both, "县级以上人民政府", "政府、企业事业单位、社会力量、受教育者等多元主体分担和筹措老年教育资金机制"⟩
theorem rule_f8543bf344ec_26 (e : Evidence) :
    review check_f8543bf344ec_26 e = .missing ↔ gap check_f8543bf344ec_26 e :=
  gap_iff check_f8543bf344ec_26 e
example : tests check_f8543bf344ec_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十五条（节选）　县级以上人民政府应当将英雄烈士纪念设施建设和保护纳入国民经济和社会发展规划等有关规划，
纳入或列入事项
-/
def check_ebb28f10c8a3_15 : Rule := ⟨.includeIn "国民经济和社会发展规划等有关规划", "县级以上人民政府", "英雄烈士纪念设施建设和保护"⟩
theorem rule_ebb28f10c8a3_15 (e : Evidence) :
    review check_ebb28f10c8a3_15 e = .missing ↔ gap check_ebb28f10c8a3_15 e :=
  gap_iff check_ebb28f10c8a3_15 e
example : tests check_ebb28f10c8a3_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十一条（节选）　教育行政部门、各级各类学校应当将英雄烈士事迹和精神纳入教育内容，
纳入或列入事项
-/
def check_ebb28f10c8a3_31 : Rule := ⟨.includeIn "教育内容", "教育行政部门、各级各类学校", "英雄烈士事迹和精神"⟩
theorem rule_ebb28f10c8a3_31 (e : Evidence) :
    review check_ebb28f10c8a3_31 e = .missing ↔ gap check_ebb28f10c8a3_31 e :=
  gap_iff check_ebb28f10c8a3_31 e
example : tests check_ebb28f10c8a3_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十三条（节选）　已投入运行的燃煤电厂，应当将粉煤灰综合利用优先列入企业技术改造计划，
纳入或列入事项
-/
def check_1e422418cc69_13 : Rule := ⟨.includeIn "企业技术改造计划", "已投入运行的燃煤电厂，", "粉煤灰综合利用优先"⟩
theorem rule_1e422418cc69_13 (e : Evidence) :
    review check_1e422418cc69_13 e = .missing ↔ gap check_1e422418cc69_13 e :=
  gap_iff check_1e422418cc69_13 e
example : tests check_1e422418cc69_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十八条（节选）　企业事业单位应当建立本单位所排废弃物资回收利用和修旧利废制度，
建立或设立事项
-/
def check_1e422418cc69_18 : Rule := ⟨.establish, "企业事业单位", "本单位所排废弃物资回收利用和修旧利废制度"⟩
theorem rule_1e422418cc69_18 (e : Evidence) :
    review check_1e422418cc69_18 e = .missing ↔ gap check_1e422418cc69_18 e :=
  gap_iff check_1e422418cc69_18 e
example : tests check_1e422418cc69_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第二十九条（节选）　学校应当将防震减灾知识纳入公共安全教学内容，
纳入或列入事项
-/
def check_2a344d7569b3_29 : Rule := ⟨.includeIn "公共安全教学内容", "学校", "防震减灾知识"⟩
theorem rule_2a344d7569b3_29 (e : Evidence) :
    review check_2a344d7569b3_29 e = .missing ↔ gap check_2a344d7569b3_29 e :=
  gap_iff check_2a344d7569b3_29 e
example : tests check_2a344d7569b3_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第二十四条（节选）　教育行政部门、学校应当将预防犯罪教育纳入学校教学计划，
纳入或列入事项
-/
def check_cfc90dae5a2f_24 : Rule := ⟨.includeIn "学校教学计划", "教育行政部门、学校", "预防犯罪教育"⟩
theorem rule_cfc90dae5a2f_24 (e : Evidence) :
    review check_cfc90dae5a2f_24 e = .missing ↔ gap check_cfc90dae5a2f_24 e :=
  gap_iff check_cfc90dae5a2f_24 e
example : tests check_cfc90dae5a2f_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十四条（节选）　教育、人力资源和社会保障等有关部门应当建立健全适用于专门学校的教师职称评审、岗位聘用、奖励激励等机制。
建立与健全事项
-/
def check_cfc90dae5a2f_44 : Rule := ⟨.both, "教育、人力资源和社会保障等有关部门", "适用于专门学校的教师职称评审、岗位聘用、奖励激励等机制"⟩
theorem rule_cfc90dae5a2f_44 (e : Evidence) :
    review check_cfc90dae5a2f_44 e = .missing ↔ gap check_cfc90dae5a2f_44 e :=
  gap_iff check_cfc90dae5a2f_44 e
example : tests check_cfc90dae5a2f_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十条（节选）　社会观护基地应当建立观护对象的档案管理制度和信息保密制度，
建立或设立事项
-/
def check_cfc90dae5a2f_50 : Rule := ⟨.establish, "社会观护基地", "观护对象的档案管理制度和信息保密制度"⟩
theorem rule_cfc90dae5a2f_50 (e : Evidence) :
    review check_cfc90dae5a2f_50 e = .missing ↔ gap check_cfc90dae5a2f_50 e :=
  gap_iff check_cfc90dae5a2f_50 e
example : tests check_cfc90dae5a2f_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十八条（节选）　网络食品交易第三方平台提供者应当建立入网食品生产经营者审查登记、销售食品信息审核、食品安全检查、违法行为处理、投诉举报处理等管理制度，
建立或设立事项
-/
def check_73230c315ebb_18 : Rule := ⟨.establish, "网络食品交易第三方平台提供者", "入网食品生产经营者审查登记、销售食品信息审核、食品安全检查、违法行为处理、投诉举报处理等管理制度"⟩
theorem rule_73230c315ebb_18 (e : Evidence) :
    review check_73230c315ebb_18 e = .missing ↔ gap check_73230c315ebb_18 e :=
  gap_iff check_73230c315ebb_18 e
example : tests check_73230c315ebb_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十四条（节选）　食品交易会、展销会的举办者应当建立食品经营者档案，
建立或设立事项
-/
def check_73230c315ebb_24 : Rule := ⟨.establish, "食品交易会、展销会的举办者", "食品经营者档案"⟩
theorem rule_73230c315ebb_24 (e : Evidence) :
    review check_73230c315ebb_24 e = .missing ↔ gap check_73230c315ebb_24 e :=
  gap_iff check_73230c315ebb_24 e
example : tests check_73230c315ebb_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十二条（节选）　食用农产品销售者应当建立食用农产品进货查验记录制度，
建立或设立事项
-/
def check_73230c315ebb_32 : Rule := ⟨.establish, "食用农产品销售者", "食用农产品进货查验记录制度"⟩
theorem rule_73230c315ebb_32 (e : Evidence) :
    review check_73230c315ebb_32 e = .missing ↔ gap check_73230c315ebb_32 e :=
  gap_iff check_73230c315ebb_32 e
example : tests check_73230c315ebb_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第五条（节选）　省人民政府应当将全省高速公路的发展纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_b3ba3e7c2f82_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府", "全省高速公路的发展"⟩
theorem rule_b3ba3e7c2f82_5 (e : Evidence) :
    review check_b3ba3e7c2f82_5 e = .missing ↔ gap check_b3ba3e7c2f82_5 e :=
  gap_iff check_b3ba3e7c2f82_5 e
example : tests check_b3ba3e7c2f82_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第二十九条（节选）　省人民政府交通运输主管部门及有关部门应当建立投诉、举报、奖励制度，
建立或设立事项
-/
def check_b3ba3e7c2f82_29 : Rule := ⟨.establish, "省人民政府交通运输主管部门及有关部门", "投诉、举报、奖励制度"⟩
theorem rule_b3ba3e7c2f82_29 (e : Evidence) :
    review check_b3ba3e7c2f82_29 e = .missing ↔ gap check_b3ba3e7c2f82_29 e :=
  gap_iff check_b3ba3e7c2f82_29 e
example : tests check_b3ba3e7c2f82_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第四十七条（节选）　国家公园管理机构应当建立健全安全管理责任制和应急处置制度，
建立与健全事项
-/
def check_c51764d30e3d_47 : Rule := ⟨.both, "国家公园管理机构", "安全管理责任制和应急处置制度"⟩
theorem rule_c51764d30e3d_47 (e : Evidence) :
    review check_c51764d30e3d_47 e = .missing ↔ gap check_c51764d30e3d_47 e :=
  gap_iff check_c51764d30e3d_47 e
example : tests check_c51764d30e3d_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
