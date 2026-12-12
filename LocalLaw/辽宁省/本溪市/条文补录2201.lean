import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第十二条（节选）　本规定应用中的具体问题由市人民政府负责解释。
办理管理主体
-/
def check_00c9a1bca066_12 : Rule := ⟨"本规定应用中的具体问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_00c9a1bca066_12 (e : Evidence) :
    review check_00c9a1bca066_12 e = .missing ↔ gap check_00c9a1bca066_12 e :=
  gap_iff check_00c9a1bca066_12 e
example : tests check_00c9a1bca066_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十五条（节选）　报请省人民代表大会常务委员会批准地方性法规的书面报告、说明等有关材料，由市人民代表大会常务委员会工作机构和市人民代表大会有关专门委员会负责起草、收集整理。
办理管理主体
-/
def check_d80fd827f5dc_35 : Rule := ⟨"报请省人民代表大会常务委员会批准地方性法规的书面报告、说明等有关材料，", "市人民代表大会常务委员会工作机构和市人民代表大会有关专门委员会", .administer, "负责起草、收集整理", false, false⟩
theorem rule_d80fd827f5dc_35 (e : Evidence) :
    review check_d80fd827f5dc_35 e = .missing ↔ gap check_d80fd827f5dc_35 e :=
  gap_iff check_d80fd827f5dc_35 e
example : tests check_d80fd827f5dc_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十三条（节选）　其他公共供水设施由供水企业组织投资建设。
组织实施主体
-/
def check_2e50890532d3_13 : Rule := ⟨"其他公共供水设施", "供水企业", .organize, "组织投资建设", false, false⟩
theorem rule_2e50890532d3_13 (e : Evidence) :
    review check_2e50890532d3_13 e = .missing ↔ gap check_2e50890532d3_13 e :=
  gap_iff check_2e50890532d3_13 e
example : tests check_2e50890532d3_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第四十三条（节选）　示值误差超过国家规定范围的，其校验、拆装费由供水企业承担，
办理管理主体
-/
def check_2e50890532d3_43 : Rule := ⟨"示值误差超过国家规定范围的，其校验、拆装费", "供水企业", .administer, "承担", false, false⟩
theorem rule_2e50890532d3_43 (e : Evidence) :
    review check_2e50890532d3_43 e = .missing ↔ gap check_2e50890532d3_43 e :=
  gap_iff check_2e50890532d3_43 e
example : tests check_2e50890532d3_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第十七条（节选）　供热质量保证金实行专户存储,专款专用,由市供热行政主管部门监督使用,其储蓄收益归缴纳供热质量保证金单位所有。
办理管理主体
-/
def check_d01c37a854c2_17 : Rule := ⟨"供热质量保证金实行专户存储,专款专用,", "市供热行政主管部门", .administer, "监督使用,其储蓄收益归缴纳供热质量保证金单位所有", false, false⟩
theorem rule_d01c37a854c2_17 (e : Evidence) :
    review check_d01c37a854c2_17 e = .missing ↔ gap check_d01c37a854c2_17 e :=
  gap_iff check_d01c37a854c2_17 e
example : tests check_d01c37a854c2_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十二条（节选）　政府投资建设的城市公共交通设施，由市交通运输行政主管部门负责运营管理；
办理管理主体
-/
def check_85417078c8b3_12 : Rule := ⟨"政府投资建设的城市公共交通设施，", "市交通运输行政主管部门", .administer, "负责运营管理", false, false⟩
theorem rule_85417078c8b3_12 (e : Evidence) :
    review check_85417078c8b3_12 e = .missing ↔ gap check_85417078c8b3_12 e :=
  gap_iff check_85417078c8b3_12 e
example : tests check_85417078c8b3_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第二条（节选）　建成区范围由市人民政府确定并公告。
决定审批主体
-/
def check_706c2240a204_2 : Rule := ⟨"建成区范围", "市人民政府", .decide, "确定并公告", false, false⟩
theorem rule_706c2240a204_2 (e : Evidence) :
    review check_706c2240a204_2 e = .missing ↔ gap check_706c2240a204_2 e :=
  gap_iff check_706c2240a204_2 e
example : tests check_706c2240a204_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第二十七条（节选）　住宅区机动车停放日常管理办法由市人民政府另行制定。
制定编制主体
-/
def check_e342a16ff523_27 : Rule := ⟨"住宅区机动车停放日常管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_e342a16ff523_27 (e : Evidence) :
    review check_e342a16ff523_27 e = .missing ↔ gap check_e342a16ff523_27 e :=
  gap_iff check_e342a16ff523_27 e
example : tests check_e342a16ff523_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十一条（节选）　本溪市城市总体规划由市人民政府负责组织编制。
办理管理主体
-/
def check_2665932de1b0_11 : Rule := ⟨"本溪市城市总体规划", "市人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_2665932de1b0_11 (e : Evidence) :
    review check_2665932de1b0_11 e = .missing ↔ gap check_2665932de1b0_11 e :=
  gap_iff check_2665932de1b0_11 e
example : tests check_2665932de1b0_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十三条（节选）　中心市区的控制性详细规划和市人民政府指定的地段的修建性详细规划，由市城市规划行政主管部门负责组织编制；
办理管理主体
-/
def check_2665932de1b0_13 : Rule := ⟨"中心市区的控制性详细规划和市人民政府指定的地段的修建性详细规划，", "市城市规划行政主管部门", .administer, "负责组织编制", false, false⟩
theorem rule_2665932de1b0_13 (e : Evidence) :
    review check_2665932de1b0_13 e = .missing ↔ gap check_2665932de1b0_13 e :=
  gap_iff check_2665932de1b0_13 e
example : tests check_2665932de1b0_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十五条（节选）　自治县核发《建设工程规划许可证》权限，由自治县人民政府确定。
决定审批主体
-/
def check_2665932de1b0_45 : Rule := ⟨"自治县核发《建设工程规划许可证》权限，", "自治县人民政府", .decide, "确定", false, false⟩
theorem rule_2665932de1b0_45 (e : Evidence) :
    review check_2665932de1b0_45 e = .missing ↔ gap check_2665932de1b0_45 e :=
  gap_iff check_2665932de1b0_45 e
example : tests check_2665932de1b0_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第三条（节选）　太子河景区的具体范围由市人民政府确定，
决定审批主体
-/
def check_a96037fe70b4_3 : Rule := ⟨"太子河景区的具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_a96037fe70b4_3 (e : Evidence) :
    review check_a96037fe70b4_3 e = .missing ↔ gap check_a96037fe70b4_3 e :=
  gap_iff check_a96037fe70b4_3 e
example : tests check_a96037fe70b4_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十五条（节选）　农村公益性墓地由村民委员会管理，
办理管理主体
-/
def check_8e4aec44149c_15 : Rule := ⟨"农村公益性墓地", "村民委员会", .administer, "管理", false, false⟩
theorem rule_8e4aec44149c_15 (e : Evidence) :
    review check_8e4aec44149c_15 e = .missing ↔ gap check_8e4aec44149c_15 e :=
  gap_iff check_8e4aec44149c_15 e
example : tests check_8e4aec44149c_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第八条（节选）　政府组织实施的水利工程建设项目需要征收土地的，由工程项目所在地县（区）人民政府依法实施征收，
组织实施主体
-/
def check_7c9f19a6f197_8 : Rule := ⟨"政府组织实施的水利工程建设项目需要征收土地的，", "工程项目所在地县（区）人民政府", .organize, "实施征收", true, false⟩
theorem rule_7c9f19a6f197_8 (e : Evidence) :
    review check_7c9f19a6f197_8 e = .missing ↔ gap check_7c9f19a6f197_8 e :=
  gap_iff check_7c9f19a6f197_8 e
example : tests check_7c9f19a6f197_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第二十三条（节选）　集中式饮用水水源保护区，由市、县（区）人民政府提出划定和调整方案，
制定编制主体
-/
def check_cc71a3922a2c_23 : Rule := ⟨"集中式饮用水水源保护区，", "市、县（区）人民政府", .prepare, "提出划定和调整方案", false, false⟩
theorem rule_cc71a3922a2c_23 (e : Evidence) :
    review check_cc71a3922a2c_23 e = .missing ↔ gap check_cc71a3922a2c_23 e :=
  gap_iff check_cc71a3922a2c_23 e
example : tests check_cc71a3922a2c_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五十条（节选）　开发建设时期产生的建筑垃圾由开发建设单位负责清运；
办理管理主体
-/
def check_aebbb4524b01_50 : Rule := ⟨"开发建设时期产生的建筑垃圾", "开发建设单位", .administer, "负责清运", false, false⟩
theorem rule_aebbb4524b01_50 (e : Evidence) :
    review check_aebbb4524b01_50 e = .missing ↔ gap check_aebbb4524b01_50 e :=
  gap_iff check_aebbb4524b01_50 e
example : tests check_aebbb4524b01_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五十二条（节选）　《住宅专项维修资金管理办法》由市政府另行制定。
制定编制主体
-/
def check_aebbb4524b01_52 : Rule := ⟨"《住宅专项维修资金管理办法》", "市政府", .prepare, "制定", false, true⟩
theorem rule_aebbb4524b01_52 (e : Evidence) :
    review check_aebbb4524b01_52 e = .missing ↔ gap check_aebbb4524b01_52 e :=
  gap_iff check_aebbb4524b01_52 e
example : tests check_aebbb4524b01_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第八条（节选）　各级人民政府科学技术发展的规划和计划由各级科学技术行政部门组织编制，
组织实施主体
-/
def check_01507dc4aa16_8 : Rule := ⟨"各级人民政府科学技术发展的规划和计划", "各级科学技术行政部门", .organize, "组织编制", false, false⟩
theorem rule_01507dc4aa16_8 (e : Evidence) :
    review check_01507dc4aa16_8 e = .missing ↔ gap check_01507dc4aa16_8 e :=
  gap_iff check_01507dc4aa16_8 e
example : tests check_01507dc4aa16_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十三条（节选）　生态补偿具体办法由市人民政府制定。
制定编制主体
-/
def check_ddc9b75de941_13 : Rule := ⟨"生态补偿具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_ddc9b75de941_13 (e : Evidence) :
    review check_ddc9b75de941_13 e = .missing ↔ gap check_ddc9b75de941_13 e :=
  gap_iff check_ddc9b75de941_13 e
example : tests check_ddc9b75de941_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十九条（节选）　环城森林公园内的森林实行分类经营，其经营方案由市环城森林公园行政主管部门制定。
制定编制主体
-/
def check_98ce71ba8d75_19 : Rule := ⟨"环城森林公园内的森林实行分类经营，其经营方案", "市环城森林公园行政主管部门", .prepare, "制定", false, false⟩
theorem rule_98ce71ba8d75_19 (e : Evidence) :
    review check_98ce71ba8d75_19 e = .missing ↔ gap check_98ce71ba8d75_19 e :=
  gap_iff check_98ce71ba8d75_19 e
example : tests check_98ce71ba8d75_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
