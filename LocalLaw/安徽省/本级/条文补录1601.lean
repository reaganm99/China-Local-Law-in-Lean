import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十四条（节选）　自贸试验区应当完善外商投资服务体系，
健全或完善事项
-/
def check_9698b9dfea35_24 : Rule := ⟨.improve, "自贸试验区", "外商投资服务体系"⟩
theorem rule_9698b9dfea35_24 (e : Evidence) :
    review check_9698b9dfea35_24 e = .missing ↔ gap check_9698b9dfea35_24 e :=
  gap_iff check_9698b9dfea35_24 e
example : tests check_9698b9dfea35_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十二条（节选）　省、片区所在地的市应当完善科技管理体制和科研组织机制，
健全或完善事项
-/
def check_9698b9dfea35_32 : Rule := ⟨.improve, "省、片区所在地的市", "科技管理体制和科研组织机制"⟩
theorem rule_9698b9dfea35_32 (e : Evidence) :
    review check_9698b9dfea35_32 e = .missing ↔ gap check_9698b9dfea35_32 e :=
  gap_iff check_9698b9dfea35_32 e
example : tests check_9698b9dfea35_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十八条（节选）　自贸试验区应当建立以人才资本价值实现为导向的分配激励机制，
建立或设立事项
-/
def check_9698b9dfea35_38 : Rule := ⟨.establish, "自贸试验区", "以人才资本价值实现为导向的分配激励机制"⟩
theorem rule_9698b9dfea35_38 (e : Evidence) :
    review check_9698b9dfea35_38 e = .missing ↔ gap check_9698b9dfea35_38 e :=
  gap_iff check_9698b9dfea35_38 e
example : tests check_9698b9dfea35_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十九条（节选）　自贸试验区应当建立健全知识产权评估机制、质押融资风险分担机制以及方便快捷的质物处置机制，
建立与健全事项
-/
def check_9698b9dfea35_39 : Rule := ⟨.both, "自贸试验区", "知识产权评估机制、质押融资风险分担机制以及方便快捷的质物处置机制"⟩
theorem rule_9698b9dfea35_39 (e : Evidence) :
    review check_9698b9dfea35_39 e = .missing ↔ gap check_9698b9dfea35_39 e :=
  gap_iff check_9698b9dfea35_39 e
example : tests check_9698b9dfea35_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第七条（节选）　县级以上人民政府应当建立健全激励机制，
建立与健全事项
-/
def check_f5980266d9bc_7 : Rule := ⟨.both, "县级以上人民政府", "激励机制"⟩
theorem rule_f5980266d9bc_7 (e : Evidence) :
    review check_f5980266d9bc_7 e = .missing ↔ gap check_f5980266d9bc_7 e :=
  gap_iff check_f5980266d9bc_7 e
example : tests check_f5980266d9bc_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十条（节选）　省、设区的市人民政府应当建立名中医评选制度，
建立或设立事项
-/
def check_bf5cddcf6d71_60 : Rule := ⟨.establish, "省、设区的市人民政府", "名中医评选制度"⟩
theorem rule_bf5cddcf6d71_60 (e : Evidence) :
    review check_bf5cddcf6d71_60 e = .missing ↔ gap check_bf5cddcf6d71_60 e :=
  gap_iff check_bf5cddcf6d71_60 e
example : tests check_bf5cddcf6d71_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十七条（节选）　人力资源服务机构发布人力资源供求信息，应当建立健全信息发布审查和投诉处理机制，
建立与健全事项
-/
def check_9979e6132a52_37 : Rule := ⟨.both, "人力资源服务机构发布人力资源供求信息，", "信息发布审查和投诉处理机制"⟩
theorem rule_9979e6132a52_37 (e : Evidence) :
    review check_9979e6132a52_37 e = .missing ↔ gap check_9979e6132a52_37 e :=
  gap_iff check_9979e6132a52_37 e
example : tests check_9979e6132a52_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三十六条（节选）　县级以上人民政府和有条件的开发区应当健全政务服务中心，
健全或完善事项
-/
def check_7582db11e014_36 : Rule := ⟨.improve, "县级以上人民政府和有条件的开发区", "政务服务中心"⟩
theorem rule_7582db11e014_36 (e : Evidence) :
    review check_7582db11e014_36 e = .missing ↔ gap check_7582db11e014_36 e :=
  gap_iff check_7582db11e014_36 e
example : tests check_7582db11e014_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十四条（节选）　政府设立的研究开发机构、高等院校应当建立健全科技成果转化的财务管理制度，
建立与健全事项
-/
def check_b856d81d772a_14 : Rule := ⟨.both, "政府设立的研究开发机构、高等院校", "科技成果转化的财务管理制度"⟩
theorem rule_b856d81d772a_14 (e : Evidence) :
    review check_b856d81d772a_14 e = .missing ↔ gap check_b856d81d772a_14 e :=
  gap_iff check_b856d81d772a_14 e
example : tests check_b856d81d772a_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十七条（节选）　国有资产管理部门应当将国有及国有控股企业研发投入、科技成果转化绩效等列入企业负责人经营业绩考核范围。
纳入或列入事项
-/
def check_b856d81d772a_17 : Rule := ⟨.includeIn "企业负责人经营业绩考核范围", "国有资产管理部门", "国有及国有控股企业研发投入、科技成果转化绩效等"⟩
theorem rule_b856d81d772a_17 (e : Evidence) :
    review check_b856d81d772a_17 e = .missing ↔ gap check_b856d81d772a_17 e :=
  gap_iff check_b856d81d772a_17 e
example : tests check_b856d81d772a_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第二十一条（节选）　茶叶销售者应当建立茶叶进货查验制度，
建立或设立事项
-/
def check_0bfba7b0e29b_21 : Rule := ⟨.establish, "茶叶销售者", "茶叶进货查验制度"⟩
theorem rule_0bfba7b0e29b_21 (e : Evidence) :
    review check_0bfba7b0e29b_21 e = .missing ↔ gap check_0bfba7b0e29b_21 e :=
  gap_iff check_0bfba7b0e29b_21 e
example : tests check_0bfba7b0e29b_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第五条（节选）　省、设区的市和台湾同胞投资集中的县（市、区）人民政府应当建立台湾同胞投资保护协调处理机制，
建立或设立事项
-/
def check_e4eaec802e44_5 : Rule := ⟨.establish, "省、设区的市和台湾同胞投资集中的县（市、区）人民政府", "台湾同胞投资保护协调处理机制"⟩
theorem rule_e4eaec802e44_5 (e : Evidence) :
    review check_e4eaec802e44_5 e = .missing ↔ gap check_e4eaec802e44_5 e :=
  gap_iff check_e4eaec802e44_5 e
example : tests check_e4eaec802e44_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第十九条（节选）　确定信息产业为本地主导产业的县级以上人民政府应当制定鼓励信息产业发展的优惠政策，
制定文件
-/
def check_37bd207a107a_19 : Rule := ⟨.formulate, "确定信息产业为本地主导产业的县级以上人民政府", "鼓励信息产业发展的优惠政策"⟩
theorem rule_37bd207a107a_19 (e : Evidence) :
    review check_37bd207a107a_19 e = .missing ↔ gap check_37bd207a107a_19 e :=
  gap_iff check_37bd207a107a_19 e
example : tests check_37bd207a107a_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第四十六条（节选）　县级以上人民政府有关部门和社会公共服务机构，应当建立健全社会管理信息平台，
建立与健全事项
-/
def check_37bd207a107a_46 : Rule := ⟨.both, "县级以上人民政府有关部门和社会公共服务机构，", "社会管理信息平台"⟩
theorem rule_37bd207a107a_46 (e : Evidence) :
    review check_37bd207a107a_46 e = .missing ↔ gap check_37bd207a107a_46 e :=
  gap_iff check_37bd207a107a_46 e
example : tests check_37bd207a107a_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第四十九条（节选）　信息网络与信息系统的所属单位、运行维护单位，应当建立信息安全管理制度，
建立或设立事项
-/
def check_37bd207a107a_49 : Rule := ⟨.establish, "信息网络与信息系统的所属单位、运行维护单位，", "信息安全管理制度"⟩
theorem rule_37bd207a107a_49 (e : Evidence) :
    review check_37bd207a107a_49 e = .missing ↔ gap check_37bd207a107a_49 e :=
  gap_iff check_37bd207a107a_49 e
example : tests check_37bd207a107a_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第三十二条（节选）　公路公益服务机构、公路经营企业、养护施工单位应当建立健全养护工程质量检查管理制度，
建立与健全事项
-/
def check_1546c9175fe3_32 : Rule := ⟨.both, "公路公益服务机构、公路经营企业、养护施工单位", "养护工程质量检查管理制度"⟩
theorem rule_1546c9175fe3_32 (e : Evidence) :
    review check_1546c9175fe3_32 e = .missing ↔ gap check_1546c9175fe3_32 e :=
  gap_iff check_1546c9175fe3_32 e
example : tests check_1546c9175fe3_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第三十五条（节选）　县级以上人民政府交通运输主管部门审批公路超限运输申请时，需要验算通行线路上桥梁承载能力的，应当编制荷载验算报告。
编制文件
-/
def check_1546c9175fe3_35 : Rule := ⟨.compile, "县级以上人民政府交通运输主管部门审批公路超限运输申请时，需要验算通行线路上桥梁承载能力的，", "荷载验算报告"⟩
theorem rule_1546c9175fe3_35 (e : Evidence) :
    review check_1546c9175fe3_35 e = .missing ↔ gap check_1546c9175fe3_35 e :=
  gap_iff check_1546c9175fe3_35 e
example : tests check_1546c9175fe3_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十一条（节选）　市、县级人民政府应当将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，
纳入或列入事项
-/
def check_11ce53b2c413_11 : Rule := ⟨.includeIn "国土空间规划和土地利用年度计划", "市、县级人民政府", "养老服务设施建设用地"⟩
theorem rule_11ce53b2c413_11 (e : Evidence) :
    review check_11ce53b2c413_11 e = .missing ↔ gap check_11ce53b2c413_11 e :=
  gap_iff check_11ce53b2c413_11 e
example : tests check_11ce53b2c413_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第三条（节选）　本省依法属于审计机关审计监督对象的国家机关、金融机构、企业事业组织、社会团体以及其他单位，应当建立健全内部审计制度，
建立与健全事项
-/
def check_403083af73ea_3 : Rule := ⟨.both, "本省依法属于审计机关审计监督对象的国家机关、金融机构、企业事业组织、社会团体以及其他单位，", "内部审计制度"⟩
theorem rule_403083af73ea_3 (e : Evidence) :
    review check_403083af73ea_3 e = .missing ↔ gap check_403083af73ea_3 e :=
  gap_iff check_403083af73ea_3 e
example : tests check_403083af73ea_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十八条（节选）　种子生产者应当建立种子生产档案，
建立或设立事项
-/
def check_13d312b14424_18 : Rule := ⟨.establish, "种子生产者", "种子生产档案"⟩
theorem rule_13d312b14424_18 (e : Evidence) :
    review check_13d312b14424_18 e = .missing ↔ gap check_13d312b14424_18 e :=
  gap_iff check_13d312b14424_18 e
example : tests check_13d312b14424_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十六条（节选）　种子生产、经营者应当建立种子质量检验制度。
建立或设立事项
-/
def check_13d312b14424_26 : Rule := ⟨.establish, "种子生产、经营者", "种子质量检验制度"⟩
theorem rule_13d312b14424_26 (e : Evidence) :
    review check_13d312b14424_26 e = .missing ↔ gap check_13d312b14424_26 e :=
  gap_iff check_13d312b14424_26 e
example : tests check_13d312b14424_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十四条（节选）　在农村适宜发展户用沼气的地区，当地人民政府应当将户用沼气池建设纳入村镇建设规划。
纳入或列入事项
-/
def check_4d620c48defe_14 : Rule := ⟨.includeIn "村镇建设规划", "在农村适宜发展户用沼气的地区，当地人民政府", "户用沼气池建设"⟩
theorem rule_4d620c48defe_14 (e : Evidence) :
    review check_4d620c48defe_14 e = .missing ↔ gap check_4d620c48defe_14 e :=
  gap_iff check_4d620c48defe_14 e
example : tests check_4d620c48defe_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十二条（节选）　用人单位对存在的危险源必须制定监控管理措施，
制定文件
-/
def check_4c8391f57392_32 : Rule := ⟨.formulate, "用人单位对存在的危险源", "监控管理措施"⟩
theorem rule_4c8391f57392_32 (e : Evidence) :
    review check_4c8391f57392_32 e = .missing ↔ gap check_4c8391f57392_32 e :=
  gap_iff check_4c8391f57392_32 e
example : tests check_4c8391f57392_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第八条（节选）　执法检查开始前，执法检查组应当制定检查方案，
制定文件
-/
def check_f14b4dd1680f_8 : Rule := ⟨.formulate, "执法检查开始前，执法检查组", "检查方案"⟩
theorem rule_f14b4dd1680f_8 (e : Evidence) :
    review check_f14b4dd1680f_8 e = .missing ↔ gap check_f14b4dd1680f_8 e :=
  gap_iff check_f14b4dd1680f_8 e
example : tests check_f14b4dd1680f_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十条（节选）　商会应当制定自律公约，
制定文件
-/
def check_9a2f85d84462_10 : Rule := ⟨.formulate, "商会", "自律公约"⟩
theorem rule_9a2f85d84462_10 (e : Evidence) :
    review check_9a2f85d84462_10 e = .missing ↔ gap check_9a2f85d84462_10 e :=
  gap_iff check_9a2f85d84462_10 e
example : tests check_9a2f85d84462_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的地下水管理负责，应当将地下水管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_49950c55d872_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府对本行政区域内的地下水管理负责，", "地下水管理"⟩
theorem rule_49950c55d872_4 (e : Evidence) :
    review check_49950c55d872_4 e = .missing ↔ gap check_49950c55d872_4 e :=
  gap_iff check_49950c55d872_4 e
example : tests check_49950c55d872_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第八条（节选）　编纂地方志书、地方综合年鉴，应当制定编纂方案，
制定文件
-/
def check_bb83bd2a6dde_8 : Rule := ⟨.formulate, "编纂地方志书、地方综合年鉴，", "编纂方案"⟩
theorem rule_bb83bd2a6dde_8 (e : Evidence) :
    review check_bb83bd2a6dde_8 e = .missing ↔ gap check_bb83bd2a6dde_8 e :=
  gap_iff check_bb83bd2a6dde_8 e
example : tests check_bb83bd2a6dde_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第三条（节选）　城市和镇、乡应当制定城市规划、镇规划和乡规划。
制定文件
-/
def check_c6e0413dde15_3 : Rule := ⟨.formulate, "城市和镇、乡", "城市规划、镇规划和乡规划"⟩
theorem rule_c6e0413dde15_3 (e : Evidence) :
    review check_c6e0413dde15_3 e = .missing ↔ gap check_c6e0413dde15_3 e :=
  gap_iff check_c6e0413dde15_3 e
example : tests check_c6e0413dde15_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十五条（节选）　城市总体规划、镇总体规划确定的建设用地范围，应当编制控制性详细规划。
编制文件
-/
def check_c6e0413dde15_15 : Rule := ⟨.compile, "城市总体规划、镇总体规划确定的建设用地范围，", "控制性详细规划"⟩
theorem rule_c6e0413dde15_15 (e : Evidence) :
    review check_c6e0413dde15_15 e = .missing ↔ gap check_c6e0413dde15_15 e :=
  gap_iff check_c6e0413dde15_15 e
example : tests check_c6e0413dde15_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第三十一条（节选）　县级以上人民政府应当建立城市公共汽车客运发展水平绩效评价制度，
建立或设立事项
-/
def check_6a7ae0dcc4db_31 : Rule := ⟨.establish, "县级以上人民政府", "城市公共汽车客运发展水平绩效评价制度"⟩
theorem rule_6a7ae0dcc4db_31 (e : Evidence) :
    review check_6a7ae0dcc4db_31 e = .missing ↔ gap check_6a7ae0dcc4db_31 e :=
  gap_iff check_6a7ae0dcc4db_31 e
example : tests check_6a7ae0dcc4db_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第九条（节选）　人民法院应当建立健全诉讼与非诉讼化解纠纷渠道相衔接的工作制度，
建立与健全事项
-/
def check_45e59abc919f_9 : Rule := ⟨.both, "人民法院", "诉讼与非诉讼化解纠纷渠道相衔接的工作制度"⟩
theorem rule_45e59abc919f_9 (e : Evidence) :
    review check_45e59abc919f_9 e = .missing ↔ gap check_45e59abc919f_9 e :=
  gap_iff check_45e59abc919f_9 e
example : tests check_45e59abc919f_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十二条（节选）　设区的市、县（市、区）、乡镇（街道）、村（社区）应当建立完善多元化解纠纷综合性服务平台，
建立与健全事项
-/
def check_45e59abc919f_42 : Rule := ⟨.both, "设区的市、县（市、区）、乡镇（街道）、村（社区）", "多元化解纠纷综合性服务平台"⟩
theorem rule_45e59abc919f_42 (e : Evidence) :
    review check_45e59abc919f_42 e = .missing ↔ gap check_45e59abc919f_42 e :=
  gap_iff check_45e59abc919f_42 e
example : tests check_45e59abc919f_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第十三条（节选）　省人民政府根据实际需要，应当制定公共数据采集、归集、存储、共享、开放、应用等活动的具体管理办法。
制定文件
-/
def check_c9e07fee6bf6_13 : Rule := ⟨.formulate, "省人民政府根据实际需要，", "公共数据采集、归集、存储、共享、开放、应用等活动的具体管理办法"⟩
theorem rule_c9e07fee6bf6_13 (e : Evidence) :
    review check_c9e07fee6bf6_13 e = .missing ↔ gap check_c9e07fee6bf6_13 e :=
  gap_iff check_c9e07fee6bf6_13 e
example : tests check_c9e07fee6bf6_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第八条（节选）　设区的市、县级人民政府应当将幼儿园建设纳入城乡规划；
纳入或列入事项
-/
def check_4a2203e96636_8 : Rule := ⟨.includeIn "城乡规划", "设区的市、县级人民政府", "幼儿园建设"⟩
theorem rule_4a2203e96636_8 (e : Evidence) :
    review check_4a2203e96636_8 e = .missing ↔ gap check_4a2203e96636_8 e :=
  gap_iff check_4a2203e96636_8 e
example : tests check_4a2203e96636_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十七条（节选）　职业院校、普通高等学校等组织学生实习，应当建立学生实习管理岗位责任制，
建立或设立事项
-/
def check_1e50f183f091_37 : Rule := ⟨.establish, "职业院校、普通高等学校等组织学生实习，", "学生实习管理岗位责任制"⟩
theorem rule_1e50f183f091_37 (e : Evidence) :
    review check_1e50f183f091_37 e = .missing ↔ gap check_1e50f183f091_37 e :=
  gap_iff check_1e50f183f091_37 e
example : tests check_1e50f183f091_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二十四条（节选）　生产经营单位应当建立安全风险分级管控制度，
建立或设立事项
-/
def check_685a58746ce8_24 : Rule := ⟨.establish, "生产经营单位", "安全风险分级管控制度"⟩
theorem rule_685a58746ce8_24 (e : Evidence) :
    review check_685a58746ce8_24 e = .missing ↔ gap check_685a58746ce8_24 e :=
  gap_iff check_685a58746ce8_24 e
example : tests check_685a58746ce8_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第二十一条（节选）　学校应当建立校务公开制度，
建立或设立事项
-/
def check_32660792da83_21 : Rule := ⟨.establish, "学校", "校务公开制度"⟩
theorem rule_32660792da83_21 (e : Evidence) :
    review check_32660792da83_21 e = .missing ↔ gap check_32660792da83_21 e :=
  gap_iff check_32660792da83_21 e
example : tests check_32660792da83_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第三条（节选）　乡村振兴促进工作应当建立领导责任制，
建立或设立事项
-/
def check_2a24444358fe_3 : Rule := ⟨.establish, "乡村振兴促进工作", "领导责任制"⟩
theorem rule_2a24444358fe_3 (e : Evidence) :
    review check_2a24444358fe_3 e = .missing ↔ gap check_2a24444358fe_3 e :=
  gap_iff check_2a24444358fe_3 e
example : tests check_2a24444358fe_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第十三条（节选）　公共图书馆应当健全馆藏体系，
健全或完善事项
-/
def check_497408186716_13 : Rule := ⟨.improve, "公共图书馆", "馆藏体系"⟩
theorem rule_497408186716_13 (e : Evidence) :
    review check_497408186716_13 e = .missing ↔ gap check_497408186716_13 e :=
  gap_iff check_497408186716_13 e
example : tests check_497408186716_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十一条（节选）　公共图书馆应当建立健全安全管理制度，
建立与健全事项
-/
def check_497408186716_21 : Rule := ⟨.both, "公共图书馆", "安全管理制度"⟩
theorem rule_497408186716_21 (e : Evidence) :
    review check_497408186716_21 e = .missing ↔ gap check_497408186716_21 e :=
  gap_iff check_497408186716_21 e
example : tests check_497408186716_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第二十八条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地方，应当建立城乡一体的生活垃圾管理系统；
建立或设立事项
-/
def check_0f9032ecef29_28 : Rule := ⟨.establish, "城乡结合部、人口密集的农村地区和其他有条件的地方，", "城乡一体的生活垃圾管理系统"⟩
theorem rule_0f9032ecef29_28 (e : Evidence) :
    review check_0f9032ecef29_28 e = .missing ↔ gap check_0f9032ecef29_28 e :=
  gap_iff check_0f9032ecef29_28 e
example : tests check_0f9032ecef29_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十条（节选）　畜禽养殖场、养殖小区、畜禽养殖相对集中地区所在地设区的市、县级人民政府农业农村部门应当建立健全畜禽养殖废弃物资源化利用制度，
建立与健全事项
-/
def check_0f9032ecef29_40 : Rule := ⟨.both, "畜禽养殖场、养殖小区、畜禽养殖相对集中地区所在地设区的市、县级人民政府农业农村部门", "畜禽养殖废弃物资源化利用制度"⟩
theorem rule_0f9032ecef29_40 (e : Evidence) :
    review check_0f9032ecef29_40 e = .missing ↔ gap check_0f9032ecef29_40 e :=
  gap_iff check_0f9032ecef29_40 e
example : tests check_0f9032ecef29_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第九条（节选）　省人民政府自然资源主管部门应当制定相关专项规划目录以及相关专项规划与国土空间总体规划相衔接的规定。
制定文件
-/
def check_9f8569187095_9 : Rule := ⟨.formulate, "省人民政府自然资源主管部门", "相关专项规划目录以及相关专项规划与国土空间总体规划相衔接的规定"⟩
theorem rule_9f8569187095_9 (e : Evidence) :
    review check_9f8569187095_9 e = .missing ↔ gap check_9f8569187095_9 e :=
  gap_iff check_9f8569187095_9 e
example : tests check_9f8569187095_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第十四条（节选）　学校应当建立有效预防和科学处置性侵害、性骚扰的工作制度；
建立或设立事项
-/
def check_a8e4bc7c704c_14 : Rule := ⟨.establish, "学校", "有效预防和科学处置性侵害、性骚扰的工作制度"⟩
theorem rule_a8e4bc7c704c_14 (e : Evidence) :
    review check_a8e4bc7c704c_14 e = .missing ↔ gap check_a8e4bc7c704c_14 e :=
  gap_iff check_a8e4bc7c704c_14 e
example : tests check_a8e4bc7c704c_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十五条（节选）　各级人民政府和有关部门、司法机关、群团组织、基层群众性自治组织等，应当将婚姻家庭纠纷预防化解纳入纠纷风险预防、排查分析、依法处理等机制，
纳入或列入事项
-/
def check_a8e4bc7c704c_35 : Rule := ⟨.includeIn "纠纷风险预防、排查分析、依法处理等机制", "各级人民政府和有关部门、司法机关、群团组织、基层群众性自治组织等，", "婚姻家庭纠纷预防化解"⟩
theorem rule_a8e4bc7c704c_35 (e : Evidence) :
    review check_a8e4bc7c704c_35 e = .missing ↔ gap check_a8e4bc7c704c_35 e :=
  gap_iff check_a8e4bc7c704c_35 e
example : tests check_a8e4bc7c704c_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十六条（节选）　县级以上人民政府和有关部门、组织应当建立健全工作机制，
建立与健全事项
-/
def check_a8e4bc7c704c_36 : Rule := ⟨.both, "县级以上人民政府和有关部门、组织", "工作机制"⟩
theorem rule_a8e4bc7c704c_36 (e : Evidence) :
    review check_a8e4bc7c704c_36 e = .missing ↔ gap check_a8e4bc7c704c_36 e :=
  gap_iff check_a8e4bc7c704c_36 e
example : tests check_a8e4bc7c704c_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十条（节选）　省、市、县（市、区）人民政府与同级工会，应当建立联席会议制度，
建立或设立事项
-/
def check_62a0a78be093_30 : Rule := ⟨.establish, "省、市、县（市、区）人民政府与同级工会，", "联席会议制度"⟩
theorem rule_62a0a78be093_30 (e : Evidence) :
    review check_62a0a78be093_30 e = .missing ↔ gap check_62a0a78be093_30 e :=
  gap_iff check_62a0a78be093_30 e
example : tests check_62a0a78be093_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第七条（节选）　慈善联合会等行业组织应当制定慈善组织行业规范，
制定文件
-/
def check_60c3ae8f77e9_7 : Rule := ⟨.formulate, "慈善联合会等行业组织", "慈善组织行业规范"⟩
theorem rule_60c3ae8f77e9_7 (e : Evidence) :
    review check_60c3ae8f77e9_7 e = .missing ↔ gap check_60c3ae8f77e9_7 e :=
  gap_iff check_60c3ae8f77e9_7 e
example : tests check_60c3ae8f77e9_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十二条（节选）　各级教育行政部门、学校主管部门和学校应当制定教师培训规划和计划，
制定文件
-/
def check_1c27c6e89571_12 : Rule := ⟨.formulate, "各级教育行政部门、学校主管部门和学校", "教师培训规划和计划"⟩
theorem rule_1c27c6e89571_12 (e : Evidence) :
    review check_1c27c6e89571_12 e = .missing ↔ gap check_1c27c6e89571_12 e :=
  gap_iff check_1c27c6e89571_12 e
example : tests check_1c27c6e89571_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第五条（节选）　省人民政府应当建立文物普查机制，
建立或设立事项
-/
def check_13b2d9a92c3e_5 : Rule := ⟨.establish, "省人民政府", "文物普查机制"⟩
theorem rule_13b2d9a92c3e_5 (e : Evidence) :
    review check_13b2d9a92c3e_5 e = .missing ↔ gap check_13b2d9a92c3e_5 e :=
  gap_iff check_13b2d9a92c3e_5 e
example : tests check_13b2d9a92c3e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十六条（节选）　接受捐赠的文物收藏单位应当健全捐赠文物管理制度，
健全或完善事项
-/
def check_13b2d9a92c3e_26 : Rule := ⟨.improve, "接受捐赠的文物收藏单位", "捐赠文物管理制度"⟩
theorem rule_13b2d9a92c3e_26 (e : Evidence) :
    review check_13b2d9a92c3e_26 e = .missing ↔ gap check_13b2d9a92c3e_26 e :=
  gap_iff check_13b2d9a92c3e_26 e
example : tests check_13b2d9a92c3e_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十六条（节选）　县级以上人民政府应当建立健全防范化解国家机关、事业单位、国有企业拖欠民营经济组织账款的长效机制，
建立与健全事项
-/
def check_3156a40e9e32_56 : Rule := ⟨.both, "县级以上人民政府", "防范化解国家机关、事业单位、国有企业拖欠民营经济组织账款的长效机制"⟩
theorem rule_3156a40e9e32_56 (e : Evidence) :
    review check_3156a40e9e32_56 e = .missing ↔ gap check_3156a40e9e32_56 e :=
  gap_iff check_3156a40e9e32_56 e
example : tests check_3156a40e9e32_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十八条（节选）　矿山企业必须建立边坡、地面陷落区、排土场、矸石山、尾矿设施的检查、维护制度，
建立或设立事项
-/
def check_f641ea2e23fc_18 : Rule := ⟨.establish, "矿山企业", "边坡、地面陷落区、排土场、矸石山、尾矿设施的检查、维护制度"⟩
theorem rule_f641ea2e23fc_18 (e : Evidence) :
    review check_f641ea2e23fc_18 e = .missing ↔ gap check_f641ea2e23fc_18 e :=
  gap_iff check_f641ea2e23fc_18 e
example : tests check_f641ea2e23fc_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第九条（节选）　省红十字会应当建立红十字人道救助体系。
建立或设立事项
-/
def check_91d7f8d04b25_9 : Rule := ⟨.establish, "省红十字会", "红十字人道救助体系"⟩
theorem rule_91d7f8d04b25_9 (e : Evidence) :
    review check_91d7f8d04b25_9 e = .missing ↔ gap check_91d7f8d04b25_9 e :=
  gap_iff check_91d7f8d04b25_9 e
example : tests check_91d7f8d04b25_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十一条（节选）　县级以上红十字会应当建立健全红十字生命教育体系，
建立与健全事项
-/
def check_91d7f8d04b25_11 : Rule := ⟨.both, "县级以上红十字会", "红十字生命教育体系"⟩
theorem rule_91d7f8d04b25_11 (e : Evidence) :
    review check_91d7f8d04b25_11 e = .missing ↔ gap check_91d7f8d04b25_11 e :=
  gap_iff check_91d7f8d04b25_11 e
example : tests check_91d7f8d04b25_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十二条（节选）　县级以上红十字会应当建立和完善红十字志愿服务体系，
建立与健全事项
-/
def check_91d7f8d04b25_12 : Rule := ⟨.both, "县级以上红十字会", "红十字志愿服务体系"⟩
theorem rule_91d7f8d04b25_12 (e : Evidence) :
    review check_91d7f8d04b25_12 e = .missing ↔ gap check_91d7f8d04b25_12 e :=
  gap_iff check_91d7f8d04b25_12 e
example : tests check_91d7f8d04b25_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十三条（节选）　教育等部门应当将红十字青少年工作纳入未成年人思想道德建设和大学生思想政治教育的整体规划，
纳入或列入事项
-/
def check_91d7f8d04b25_13 : Rule := ⟨.includeIn "未成年人思想道德建设和大学生思想政治教育的整体规划", "教育等部门", "红十字青少年工作"⟩
theorem rule_91d7f8d04b25_13 (e : Evidence) :
    review check_91d7f8d04b25_13 e = .missing ↔ gap check_91d7f8d04b25_13 e :=
  gap_iff check_91d7f8d04b25_13 e
example : tests check_91d7f8d04b25_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第二十条（节选）　县级以上红十字会应当设立社会捐赠资金专户，
建立或设立事项
-/
def check_91d7f8d04b25_20 : Rule := ⟨.establish, "县级以上红十字会", "社会捐赠资金专户"⟩
theorem rule_91d7f8d04b25_20 (e : Evidence) :
    review check_91d7f8d04b25_20 e = .missing ↔ gap check_91d7f8d04b25_20 e :=
  gap_iff check_91d7f8d04b25_20 e
example : tests check_91d7f8d04b25_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第十一条（节选）　省人民政府应当制定省重点保护野生动物名录，
制定文件
-/
def check_ef072dd92fd9_11 : Rule := ⟨.formulate, "省人民政府", "省重点保护野生动物名录"⟩
theorem rule_ef072dd92fd9_11 (e : Evidence) :
    review check_ef072dd92fd9_11 e = .missing ↔ gap check_ef072dd92fd9_11 e :=
  gap_iff check_ef072dd92fd9_11 e
example : tests check_ef072dd92fd9_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十六条（节选）　人工繁育野生动物的单位和个人，应当建立人工繁育档案，
建立或设立事项
-/
def check_ef072dd92fd9_26 : Rule := ⟨.establish, "人工繁育野生动物的单位和个人，", "人工繁育档案"⟩
theorem rule_ef072dd92fd9_26 (e : Evidence) :
    review check_ef072dd92fd9_26 e = .missing ↔ gap check_ef072dd92fd9_26 e :=
  gap_iff check_ef072dd92fd9_26 e
example : tests check_ef072dd92fd9_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第九条（节选）　沿江圩区、沿淮洼地和淮北平原等易涝易渍地区，县级以上人民政府应当制定除涝治涝规划，
制定文件
-/
def check_e15fc4cfeab0_9 : Rule := ⟨.formulate, "沿江圩区、沿淮洼地和淮北平原等易涝易渍地区，县级以上人民政府", "除涝治涝规划"⟩
theorem rule_e15fc4cfeab0_9 (e : Evidence) :
    review check_e15fc4cfeab0_9 e = .missing ↔ gap check_e15fc4cfeab0_9 e :=
  gap_iff check_e15fc4cfeab0_9 e
example : tests check_e15fc4cfeab0_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十八条（节选）　县级以上人民政府应当设立防汛指挥机构，
建立或设立事项
-/
def check_e15fc4cfeab0_28 : Rule := ⟨.establish, "县级以上人民政府", "防汛指挥机构"⟩
theorem rule_e15fc4cfeab0_28 (e : Evidence) :
    review check_e15fc4cfeab0_28 e = .missing ↔ gap check_e15fc4cfeab0_28 e :=
  gap_iff check_e15fc4cfeab0_28 e
example : tests check_e15fc4cfeab0_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第十一条（节选）　教育行政部门、学校应当将法治教育和预防犯罪教育纳入教育教学计划和综合实践活动范围。
纳入或列入事项
-/
def check_fc1e13203ac4_11 : Rule := ⟨.includeIn "教育教学计划和综合实践活动范围", "教育行政部门、学校", "法治教育和预防犯罪教育"⟩
theorem rule_fc1e13203ac4_11 (e : Evidence) :
    review check_fc1e13203ac4_11 e = .missing ↔ gap check_fc1e13203ac4_11 e :=
  gap_iff check_fc1e13203ac4_11 e
example : tests check_fc1e13203ac4_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十二条（节选）　幼儿园、中小学等学校应当建立家庭教育指导工作制度，
建立或设立事项
-/
def check_129b2d25c469_32 : Rule := ⟨.establish, "幼儿园、中小学等学校", "家庭教育指导工作制度"⟩
theorem rule_129b2d25c469_32 (e : Evidence) :
    review check_129b2d25c469_32 e = .missing ↔ gap check_129b2d25c469_32 e :=
  gap_iff check_129b2d25c469_32 e
example : tests check_129b2d25c469_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第七条（节选）　市政设施的规划、建设与管理，应当建立健全信息公开和公众参与制度，
建立与健全事项
-/
def check_e721475e534e_7 : Rule := ⟨.both, "市政设施的规划、建设与管理，", "信息公开和公众参与制度"⟩
theorem rule_e721475e534e_7 (e : Evidence) :
    review check_e721475e534e_7 e = .missing ↔ gap check_e721475e534e_7 e :=
  gap_iff check_e721475e534e_7 e
example : tests check_e721475e534e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十九条（节选）　市政设施主管部门应当建立防洪排涝巡查检查制度，
建立或设立事项
-/
def check_e721475e534e_39 : Rule := ⟨.establish, "市政设施主管部门", "防洪排涝巡查检查制度"⟩
theorem rule_e721475e534e_39 (e : Evidence) :
    review check_e721475e534e_39 e = .missing ↔ gap check_e721475e534e_39 e :=
  gap_iff check_e721475e534e_39 e
example : tests check_e721475e534e_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十二条（节选）　引江济淮工程沿线设区的市、县级人民政府应当建立跨区域水污染防治协作机制，
建立或设立事项
-/
def check_69948308459d_42 : Rule := ⟨.establish, "引江济淮工程沿线设区的市、县级人民政府", "跨区域水污染防治协作机制"⟩
theorem rule_69948308459d_42 (e : Evidence) :
    review check_69948308459d_42 e = .missing ↔ gap check_69948308459d_42 e :=
  gap_iff check_69948308459d_42 e
example : tests check_69948308459d_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十二条（节选）　教育行政部门应当将培养青少年志愿服务意识和能力纳入素质教育内容。
纳入或列入事项
-/
def check_66b8747fe55b_32 : Rule := ⟨.includeIn "素质教育内容", "教育行政部门", "培养青少年志愿服务意识和能力"⟩
theorem rule_66b8747fe55b_32 (e : Evidence) :
    review check_66b8747fe55b_32 e = .missing ↔ gap check_66b8747fe55b_32 e :=
  gap_iff check_66b8747fe55b_32 e
example : tests check_66b8747fe55b_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十八条（节选）　县级以上人民政府应当建立旱情预报制度，
建立或设立事项
-/
def check_38276d6bed22_18 : Rule := ⟨.establish, "县级以上人民政府", "旱情预报制度"⟩
theorem rule_38276d6bed22_18 (e : Evidence) :
    review check_38276d6bed22_18 e = .missing ↔ gap check_38276d6bed22_18 e :=
  gap_iff check_38276d6bed22_18 e
example : tests check_38276d6bed22_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第五条（节选）　各级人民政府应当将拥军优属纳入爱国主义教育、国防教育和法治宣传教育内容；
纳入或列入事项
-/
def check_95cb8e645411_5 : Rule := ⟨.includeIn "爱国主义教育、国防教育和法治宣传教育内容", "各级人民政府", "拥军优属"⟩
theorem rule_95cb8e645411_5 (e : Evidence) :
    review check_95cb8e645411_5 e = .missing ↔ gap check_95cb8e645411_5 e :=
  gap_iff check_95cb8e645411_5 e
example : tests check_95cb8e645411_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第二十一条（节选）　平台企业、平台用工合作企业应当建立健全新就业形态劳动者申诉机制，
建立与健全事项
-/
def check_e09639a590d7_21 : Rule := ⟨.both, "平台企业、平台用工合作企业", "新就业形态劳动者申诉机制"⟩
theorem rule_e09639a590d7_21 (e : Evidence) :
    review check_e09639a590d7_21 e = .missing ↔ gap check_e09639a590d7_21 e :=
  gap_iff check_e09639a590d7_21 e
example : tests check_e09639a590d7_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十六条（节选）　学校应当建立未成年学生保护工作制度，
建立或设立事项
-/
def check_c64f875be52e_16 : Rule := ⟨.establish, "学校", "未成年学生保护工作制度"⟩
theorem rule_c64f875be52e_16 (e : Evidence) :
    review check_c64f875be52e_16 e = .missing ↔ gap check_c64f875be52e_16 e :=
  gap_iff check_c64f875be52e_16 e
example : tests check_c64f875be52e_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第九条（节选）　各级人民政府应当制定残疾预防行动计划，
制定文件
-/
def check_37b92f9c4313_9 : Rule := ⟨.formulate, "各级人民政府", "残疾预防行动计划"⟩
theorem rule_37b92f9c4313_9 (e : Evidence) :
    review check_37b92f9c4313_9 e = .missing ↔ gap check_37b92f9c4313_9 e :=
  gap_iff check_37b92f9c4313_9 e
example : tests check_37b92f9c4313_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第十五条（节选）　省人民政府民族事务委员会委员单位，辖有民族乡和少数民族人口相对较多的设区的市、县级人民政府有关部门，应当健全帮扶机制，
健全或完善事项
-/
def check_0c2e78fc951c_15 : Rule := ⟨.improve, "省人民政府民族事务委员会委员单位，辖有民族乡和少数民族人口相对较多的设区的市、县级人民政府有关部门，", "帮扶机制"⟩
theorem rule_0c2e78fc951c_15 (e : Evidence) :
    review check_0c2e78fc951c_15 e = .missing ↔ gap check_0c2e78fc951c_15 e :=
  gap_iff check_0c2e78fc951c_15 e
example : tests check_0c2e78fc951c_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第五条（节选）　省、设区的市人民政府应当将气候资源开发利用和保护的科学技术研究、产业化发展纳入科技发展规划、高新技术产业发展规划，
纳入或列入事项
-/
def check_5c471251fbd6_5 : Rule := ⟨.includeIn "科技发展规划、高新技术产业发展规划", "省、设区的市人民政府", "气候资源开发利用和保护的科学技术研究、产业化发展"⟩
theorem rule_5c471251fbd6_5 (e : Evidence) :
    review check_5c471251fbd6_5 e = .missing ↔ gap check_5c471251fbd6_5 e :=
  gap_iff check_5c471251fbd6_5 e
example : tests check_5c471251fbd6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第十六条（节选）　沿江沿湖、江淮丘陵等风能资源丰富地区的设区的市、县级人民政府，应当制定风能开发利用扶持政策，
制定文件
-/
def check_5c471251fbd6_16 : Rule := ⟨.formulate, "沿江沿湖、江淮丘陵等风能资源丰富地区的设区的市、县级人民政府，", "风能开发利用扶持政策"⟩
theorem rule_5c471251fbd6_16 (e : Evidence) :
    review check_5c471251fbd6_16 e = .missing ↔ gap check_5c471251fbd6_16 e :=
  gap_iff check_5c471251fbd6_16 e
example : tests check_5c471251fbd6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第六条（节选）　县级以上人民政府应当将法治宣传教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2c3c4f340eb3_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "法治宣传教育"⟩
theorem rule_2c3c4f340eb3_6 (e : Evidence) :
    review check_2c3c4f340eb3_6 e = .missing ↔ gap check_2c3c4f340eb3_6 e :=
  gap_iff check_2c3c4f340eb3_6 e
example : tests check_2c3c4f340eb3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十一条（节选）　对拟提拔使用的国家工作人员进行考察，应当将其法治素养和能力纳入考察内容。
纳入或列入事项
-/
def check_2c3c4f340eb3_11 : Rule := ⟨.includeIn "考察内容", "对拟提拔使用的国家工作人员进行考察，", "其法治素养和能力"⟩
theorem rule_2c3c4f340eb3_11 (e : Evidence) :
    review check_2c3c4f340eb3_11 e = .missing ↔ gap check_2c3c4f340eb3_11 e :=
  gap_iff check_2c3c4f340eb3_11 e
example : tests check_2c3c4f340eb3_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十九条（节选）　教育、经济和信息化、民政、住房和城乡建设、交通运输、商务、文化和旅游、卫生健康、邮政、宗教事务管理等部门应当建立健全行业消防安全管理制度，
建立与健全事项
-/
def check_797aea3f5e44_19 : Rule := ⟨.both, "教育、经济和信息化、民政、住房和城乡建设、交通运输、商务、文化和旅游、卫生健康、邮政、宗教事务管理等部门", "行业消防安全管理制度"⟩
theorem rule_797aea3f5e44_19 (e : Evidence) :
    review check_797aea3f5e44_19 e = .missing ↔ gap check_797aea3f5e44_19 e :=
  gap_iff check_797aea3f5e44_19 e
example : tests check_797aea3f5e44_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十条（节选）　村（居）民委员会应当建立消防安全制度，
建立或设立事项
-/
def check_797aea3f5e44_20 : Rule := ⟨.establish, "村（居）民委员会", "消防安全制度"⟩
theorem rule_797aea3f5e44_20 (e : Evidence) :
    review check_797aea3f5e44_20 e = .missing ↔ gap check_797aea3f5e44_20 e :=
  gap_iff check_797aea3f5e44_20 e
example : tests check_797aea3f5e44_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十五条（节选）　淮河流域上下游相关市、县人民政府应当建立联防联控机制，
建立或设立事项
-/
def check_4cf22a455649_35 : Rule := ⟨.establish, "淮河流域上下游相关市、县人民政府", "联防联控机制"⟩
theorem rule_4cf22a455649_35 (e : Evidence) :
    review check_4cf22a455649_35 e = .missing ↔ gap check_4cf22a455649_35 e :=
  gap_iff check_4cf22a455649_35 e
example : tests check_4cf22a455649_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第四十条（节选）　县级以上人民政府确定的湖泊管理单位应当建立湖泊管理制度，
建立或设立事项
-/
def check_859254ef0180_40 : Rule := ⟨.establish, "县级以上人民政府确定的湖泊管理单位", "湖泊管理制度"⟩
theorem rule_859254ef0180_40 (e : Evidence) :
    review check_859254ef0180_40 e = .missing ↔ gap check_859254ef0180_40 e :=
  gap_iff check_859254ef0180_40 e
example : tests check_859254ef0180_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第十三条（节选）　集贸市场应当建立健全环境卫生管理制度，
建立与健全事项
-/
def check_e5f7a5454c9e_13 : Rule := ⟨.both, "集贸市场", "环境卫生管理制度"⟩
theorem rule_e5f7a5454c9e_13 (e : Evidence) :
    review check_e5f7a5454c9e_13 e = .missing ↔ gap check_e5f7a5454c9e_13 e :=
  gap_iff check_e5f7a5454c9e_13 e
example : tests check_e5f7a5454c9e_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十八条（节选）　爱卫会应当建立委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度，
建立或设立事项
-/
def check_e5f7a5454c9e_38 : Rule := ⟨.establish, "爱卫会", "委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度"⟩
theorem rule_e5f7a5454c9e_38 (e : Evidence) :
    review check_e5f7a5454c9e_38 e = .missing ↔ gap check_e5f7a5454c9e_38 e :=
  gap_iff check_e5f7a5454c9e_38 e
example : tests check_e5f7a5454c9e_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十四条（节选）　业主大会应当建立规范的财务管理制度。
建立或设立事项
-/
def check_4e5abe519af4_24 : Rule := ⟨.establish, "业主大会", "规范的财务管理制度"⟩
theorem rule_4e5abe519af4_24 (e : Evidence) :
    review check_4e5abe519af4_24 e = .missing ↔ gap check_4e5abe519af4_24 e :=
  gap_iff check_4e5abe519af4_24 e
example : tests check_4e5abe519af4_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第九条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地方，应当建立城乡一体的生活垃圾管理模式；
建立或设立事项
-/
def check_10eb88f5813f_9 : Rule := ⟨.establish, "城乡结合部、人口密集的农村地区和其他有条件的地方，", "城乡一体的生活垃圾管理模式"⟩
theorem rule_10eb88f5813f_9 (e : Evidence) :
    review check_10eb88f5813f_9 e = .missing ↔ gap check_10eb88f5813f_9 e :=
  gap_iff check_10eb88f5813f_9 e
example : tests check_10eb88f5813f_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第六条（节选）　教育行政部门、学校应当将电动自行车安全教育纳入法治宣传教育内容。
纳入或列入事项
-/
def check_8b0b2a698710_6 : Rule := ⟨.includeIn "法治宣传教育内容", "教育行政部门、学校", "电动自行车安全教育"⟩
theorem rule_8b0b2a698710_6 (e : Evidence) :
    review check_8b0b2a698710_6 e = .missing ↔ gap check_8b0b2a698710_6 e :=
  gap_iff check_8b0b2a698710_6 e
example : tests check_8b0b2a698710_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十七条（节选）　知识产权管理部门、司法行政部门、司法机关等应当健全知识产权纠纷多元化解决机制，
健全或完善事项
-/
def check_ba9d82092c0d_27 : Rule := ⟨.improve, "知识产权管理部门、司法行政部门、司法机关等", "知识产权纠纷多元化解决机制"⟩
theorem rule_ba9d82092c0d_27 (e : Evidence) :
    review check_ba9d82092c0d_27 e = .missing ↔ gap check_ba9d82092c0d_27 e :=
  gap_iff check_ba9d82092c0d_27 e
example : tests check_ba9d82092c0d_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十八条（节选）　公路、水路、铁路、城市轨道交通、航空等交通运输经营单位，应当将禁毒知识纳入对旅客宣传的内容，
纳入或列入事项
-/
def check_5438c35b5889_18 : Rule := ⟨.includeIn "对旅客宣传的内容", "公路、水路、铁路、城市轨道交通、航空等交通运输经营单位，", "禁毒知识"⟩
theorem rule_5438c35b5889_18 (e : Evidence) :
    review check_5438c35b5889_18 e = .missing ↔ gap check_5438c35b5889_18 e :=
  gap_iff check_5438c35b5889_18 e
example : tests check_5438c35b5889_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十三条（节选）　省、设区的市，以及有条件的县（市）人民政府应当将科普场馆、设施建设纳入城乡建设规划和固定资产投资计划，
纳入或列入事项
-/
def check_253f3f6f4997_33 : Rule := ⟨.includeIn "城乡建设规划和固定资产投资计划", "省、设区的市，以及有条件的县（市）人民政府", "科普场馆、设施建设"⟩
theorem rule_253f3f6f4997_33 (e : Evidence) :
    review check_253f3f6f4997_33 e = .missing ↔ gap check_253f3f6f4997_33 e :=
  gap_iff check_253f3f6f4997_33 e
example : tests check_253f3f6f4997_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十一条（节选）　省、设区的市人民政府应当将绿色建筑产业发展纳入战略性新兴产业发展规划。
纳入或列入事项
-/
def check_f0a440e9a47d_31 : Rule := ⟨.includeIn "战略性新兴产业发展规划", "省、设区的市人民政府", "绿色建筑产业发展"⟩
theorem rule_f0a440e9a47d_31 (e : Evidence) :
    review check_f0a440e9a47d_31 e = .missing ↔ gap check_f0a440e9a47d_31 e :=
  gap_iff check_f0a440e9a47d_31 e
example : tests check_f0a440e9a47d_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十七条（节选）　老年教育机构应当建立教学和学员管理制度，
建立或设立事项
-/
def check_43e4e6395104_17 : Rule := ⟨.establish, "老年教育机构", "教学和学员管理制度"⟩
theorem rule_43e4e6395104_17 (e : Evidence) :
    review check_43e4e6395104_17 e = .missing ↔ gap check_43e4e6395104_17 e :=
  gap_iff check_43e4e6395104_17 e
example : tests check_43e4e6395104_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当健全自建房屋安全网格化管理制度，
健全或完善事项
-/
def check_79468768a60d_16 : Rule := ⟨.improve, "乡镇人民政府、街道办事处", "自建房屋安全网格化管理制度"⟩
theorem rule_79468768a60d_16 (e : Evidence) :
    review check_79468768a60d_16 e = .missing ↔ gap check_79468768a60d_16 e :=
  gap_iff check_79468768a60d_16 e
example : tests check_79468768a60d_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十八条（节选）　自然保护区应当设立专门的管理机构，
建立或设立事项
-/
def check_49216ee8e179_18 : Rule := ⟨.establish, "自然保护区", "专门的管理机构"⟩
theorem rule_49216ee8e179_18 (e : Evidence) :
    review check_49216ee8e179_18 e = .missing ↔ gap check_49216ee8e179_18 e :=
  gap_iff check_49216ee8e179_18 e
example : tests check_49216ee8e179_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第二十四条（节选）　新建、改建、扩建建设项目，应当制定节约用水措施方案，
制定文件
-/
def check_bbd6fd231906_24 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节约用水措施方案"⟩
theorem rule_bbd6fd231906_24 (e : Evidence) :
    review check_bbd6fd231906_24 e = .missing ↔ gap check_bbd6fd231906_24 e :=
  gap_iff check_bbd6fd231906_24 e
example : tests check_bbd6fd231906_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第二十七条（节选）　设区的市的市区和其他有条件的城市应当制定热力规划，
制定文件
-/
def check_2b082d3eb167_27 : Rule := ⟨.formulate, "设区的市的市区和其他有条件的城市", "热力规划"⟩
theorem rule_2b082d3eb167_27 (e : Evidence) :
    review check_2b082d3eb167_27 e = .missing ↔ gap check_2b082d3eb167_27 e :=
  gap_iff check_2b082d3eb167_27 e
example : tests check_2b082d3eb167_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十四条（节选）　省人民政府、血防区各级人民政府及其有关部门应当把具有防灭钉螺效益的工程项目优先列入计划，
纳入或列入事项
-/
def check_8719fa7cbd7e_14 : Rule := ⟨.includeIn "计划", "省人民政府、血防区各级人民政府及其有关部门", "具有防灭钉螺效益的工程项目优先"⟩
theorem rule_8719fa7cbd7e_14 (e : Evidence) :
    review check_8719fa7cbd7e_14 e = .missing ↔ gap check_8719fa7cbd7e_14 e :=
  gap_iff check_8719fa7cbd7e_14 e
example : tests check_8719fa7cbd7e_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十九条（节选）　省人民政府、血防区各级人民政府应当将血防经费列入财政预算，
纳入或列入事项
-/
def check_8719fa7cbd7e_29 : Rule := ⟨.includeIn "财政预算", "省人民政府、血防区各级人民政府", "血防经费"⟩
theorem rule_8719fa7cbd7e_29 (e : Evidence) :
    review check_8719fa7cbd7e_29 e = .missing ↔ gap check_8719fa7cbd7e_29 e :=
  gap_iff check_8719fa7cbd7e_29 e
example : tests check_8719fa7cbd7e_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三十三条（节选）　省人民政府、血防区县级以上人民政府应当建立健全血防专业机构，
建立与健全事项
-/
def check_8719fa7cbd7e_33 : Rule := ⟨.both, "省人民政府、血防区县级以上人民政府", "血防专业机构"⟩
theorem rule_8719fa7cbd7e_33 (e : Evidence) :
    review check_8719fa7cbd7e_33 e = .missing ↔ gap check_8719fa7cbd7e_33 e :=
  gap_iff check_8719fa7cbd7e_33 e
example : tests check_8719fa7cbd7e_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十四条（节选）　船舶洗舱站应当建立健全洗舱安全与污染防治管理制度，
建立与健全事项
-/
def check_a0207cd7bf41_14 : Rule := ⟨.both, "船舶洗舱站", "洗舱安全与污染防治管理制度"⟩
theorem rule_a0207cd7bf41_14 (e : Evidence) :
    review check_a0207cd7bf41_14 e = .missing ↔ gap check_a0207cd7bf41_14 e :=
  gap_iff check_a0207cd7bf41_14 e
example : tests check_a0207cd7bf41_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十八条（节选）　沿江设区的市、县（市、区）人民政府应当建立跨行政区域船舶污染防治协作机制，
建立或设立事项
-/
def check_a0207cd7bf41_48 : Rule := ⟨.establish, "沿江设区的市、县（市、区）人民政府", "跨行政区域船舶污染防治协作机制"⟩
theorem rule_a0207cd7bf41_48 (e : Evidence) :
    review check_a0207cd7bf41_48 e = .missing ↔ gap check_a0207cd7bf41_48 e :=
  gap_iff check_a0207cd7bf41_48 e
example : tests check_a0207cd7bf41_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三条（节选）　用人单位与职工一方应当建立集体协商机制，
建立或设立事项
-/
def check_cd8f31594cfb_3 : Rule := ⟨.establish, "用人单位与职工一方", "集体协商机制"⟩
theorem rule_cd8f31594cfb_3 (e : Evidence) :
    review check_cd8f31594cfb_3 e = .missing ↔ gap check_cd8f31594cfb_3 e :=
  gap_iff check_cd8f31594cfb_3 e
example : tests check_cd8f31594cfb_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三十三条（节选）　各部门、各单位应当建立项目资金支出台账制度，
建立或设立事项
-/
def check_b59635758246_33 : Rule := ⟨.establish, "各部门、各单位", "项目资金支出台账制度"⟩
theorem rule_b59635758246_33 (e : Evidence) :
    review check_b59635758246_33 e = .missing ↔ gap check_b59635758246_33 e :=
  gap_iff check_b59635758246_33 e
example : tests check_b59635758246_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三十四条（节选）　各级政府在本级预算执行中，确需对预算进行调整的，应当编制预算调整方案，
编制文件
-/
def check_b59635758246_34 : Rule := ⟨.compile, "各级政府在本级预算执行中，确需对预算进行调整的，", "预算调整方案"⟩
theorem rule_b59635758246_34 (e : Evidence) :
    review check_b59635758246_34 e = .missing ↔ gap check_b59635758246_34 e :=
  gap_iff check_b59635758246_34 e
example : tests check_b59635758246_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第十七条（节选）　相关市、县人民政府应当建立联防联控机制，
建立或设立事项
-/
def check_f2a9deaf6849_17 : Rule := ⟨.establish, "相关市、县人民政府", "联防联控机制"⟩
theorem rule_f2a9deaf6849_17 (e : Evidence) :
    review check_f2a9deaf6849_17 e = .missing ↔ gap check_f2a9deaf6849_17 e :=
  gap_iff check_f2a9deaf6849_17 e
example : tests check_f2a9deaf6849_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第六条（节选）　黄山市人民政府应当建立协商协调机制，
建立或设立事项
-/
def check_f60178427837_6 : Rule := ⟨.establish, "黄山市人民政府", "协商协调机制"⟩
theorem rule_f60178427837_6 (e : Evidence) :
    review check_f60178427837_6 e = .missing ↔ gap check_f60178427837_6 e :=
  gap_iff check_f60178427837_6 e
example : tests check_f60178427837_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十六条（节选）　风景名胜区及其保护地带所在地的人民政府、村（居）民委员会以及林场应当建立、健全防火组织，
建立与健全事项
-/
def check_f60178427837_16 : Rule := ⟨.both, "风景名胜区及其保护地带所在地的人民政府、村（居）民委员会以及林场", "防火组织"⟩
theorem rule_f60178427837_16 (e : Evidence) :
    review check_f60178427837_16 e = .missing ↔ gap check_f60178427837_16 e :=
  gap_iff check_f60178427837_16 e
example : tests check_f60178427837_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
