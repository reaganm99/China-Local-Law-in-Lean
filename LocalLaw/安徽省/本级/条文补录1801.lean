import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十七条（节选）　管委会应当根据风景区规划，统一组织建设风景区内的服务网点和公共设施，
依明示要求办理
-/
def check_e398a73395eb_27 : Rule := ⟨"管委会", .instruction, "根据风景区规划", "统一组织建设风景区内的服务网点和公共设施"⟩
theorem rule_e398a73395eb_27 (e : Evidence) :
    review check_e398a73395eb_27 e = .missing ↔ gap check_e398a73395eb_27 e :=
  gap_iff check_e398a73395eb_27 e
example : tests check_e398a73395eb_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_f6f074ff7291_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_f6f074ff7291_11 (e : Evidence) :
    review check_f6f074ff7291_11 e = .missing ↔ gap check_f6f074ff7291_11 e :=
  gap_iff check_f6f074ff7291_11 e
example : tests check_f6f074ff7291_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第五条（节选）　设区的市、县级人民政府价格主管部门应当结合当地实际，制定具体措施，
结合特定情况办理
-/
def check_a3d6ad48f021_5 : Rule := ⟨"设区的市、县级人民政府价格主管部门", .consider, "结合当地实际", "制定具体措施"⟩
theorem rule_a3d6ad48f021_5 (e : Evidence) :
    review check_a3d6ad48f021_5 e = .missing ↔ gap check_a3d6ad48f021_5 e :=
  gap_iff check_a3d6ad48f021_5 e
example : tests check_a3d6ad48f021_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第四十三条（节选）　县级以上人民政府财政、审计等部门，应当按照各自职责，加强对各类支持革命老区振兴发展资金使用情况的监督检查。
依明示要求办理
-/
def check_29a923e2d56e_43 : Rule := ⟨"县级以上人民政府财政、审计等部门，", .instruction, "按照各自职责", "加强对各类支持革命老区振兴发展资金使用情况的监督检查"⟩
theorem rule_29a923e2d56e_43 (e : Evidence) :
    review check_29a923e2d56e_43 e = .missing ↔ gap check_29a923e2d56e_43 e :=
  gap_iff check_29a923e2d56e_43 e
example : tests check_29a923e2d56e_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十条（节选）　基础网络和重要信息系统的运营、使用单位，应当按照国家技术规范和标准，定期进行安全检测和风险评估，
依明示要求办理
-/
def check_37bd207a107a_50 : Rule := ⟨"基础网络和重要信息系统的运营、使用单位，", .instruction, "按照国家技术规范和标准", "定期进行安全检测和风险评估"⟩
theorem rule_37bd207a107a_50 (e : Evidence) :
    review check_37bd207a107a_50 e = .missing ↔ gap check_37bd207a107a_50 e :=
  gap_iff check_37bd207a107a_50 e
example : tests check_37bd207a107a_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十一条（节选）　信息网络和信息系统的所属单位、运行维护单位，应当根据国家有关规定，确定本单位信息网络和信息系统的安全等级，
依明示要求办理
-/
def check_37bd207a107a_51 : Rule := ⟨"信息网络和信息系统的所属单位、运行维护单位，", .instruction, "根据国家有关规定", "确定本单位信息网络和信息系统的安全等级"⟩
theorem rule_37bd207a107a_51 (e : Evidence) :
    review check_37bd207a107a_51 e = .missing ↔ gap check_37bd207a107a_51 e :=
  gap_iff check_37bd207a107a_51 e
example : tests check_37bd207a107a_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第五十五条（节选）　县级以上人民政府及有关方面应当按照国家有关规定，推进实施长期护理保险制度，
依明示要求办理
-/
def check_11ce53b2c413_55 : Rule := ⟨"县级以上人民政府及有关方面", .instruction, "按照国家有关规定", "推进实施长期护理保险制度"⟩
theorem rule_11ce53b2c413_55 (e : Evidence) :
    review check_11ce53b2c413_55 e = .missing ↔ gap check_11ce53b2c413_55 e :=
  gap_iff check_11ce53b2c413_55 e
example : tests check_11ce53b2c413_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第六十四条（节选）　县级以上人民政府民政、公安、住房城乡建设、卫生健康、市场监管等部门应当按照各自职责，依法受理有关养老服务投诉、举报，
依明示要求办理
-/
def check_11ce53b2c413_64 : Rule := ⟨"县级以上人民政府民政、公安、住房城乡建设、卫生健康、市场监管等部门", .instruction, "按照各自职责", "依法受理有关养老服务投诉、举报"⟩
theorem rule_11ce53b2c413_64 (e : Evidence) :
    review check_11ce53b2c413_64 e = .missing ↔ gap check_11ce53b2c413_64 e :=
  gap_iff check_11ce53b2c413_64 e
example : tests check_11ce53b2c413_64 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十五条（节选）　农村公路建设项目应当按照国家有关规定，实行招标投标制度和工程监理制度。
依明示要求办理
-/
def check_77511b143c63_15 : Rule := ⟨"农村公路建设项目", .instruction, "按照国家有关规定", "实行招标投标制度和工程监理制度"⟩
theorem rule_77511b143c63_15 (e : Evidence) :
    review check_77511b143c63_15 e = .missing ↔ gap check_77511b143c63_15 e :=
  gap_iff check_77511b143c63_15 e
example : tests check_77511b143c63_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第九条（节选）　城乡规划委员会应当根据本级人民政府确定的工作职责，建立健全运作程序和表决方式等工作规程。
依明示要求办理
-/
def check_c6e0413dde15_9 : Rule := ⟨"城乡规划委员会", .instruction, "根据本级人民政府确定的工作职责", "建立健全运作程序和表决方式等工作规程"⟩
theorem rule_c6e0413dde15_9 (e : Evidence) :
    review check_c6e0413dde15_9 e = .missing ↔ gap check_c6e0413dde15_9 e :=
  gap_iff check_c6e0413dde15_9 e
example : tests check_c6e0413dde15_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第八条（节选）　道路运输管理机构应当根据公共客运发展规划和城乡发展的实际需要，适时组织客流量调查和客运线路普查，
根据实际情况办理
-/
def check_6a7ae0dcc4db_8 : Rule := ⟨"道路运输管理机构", .circumstance, "根据公共客运发展规划和城乡发展的实际需要", "适时组织客流量调查和客运线路普查"⟩
theorem rule_6a7ae0dcc4db_8 (e : Evidence) :
    review check_6a7ae0dcc4db_8 e = .missing ↔ gap check_6a7ae0dcc4db_8 e :=
  gap_iff check_6a7ae0dcc4db_8 e
example : tests check_6a7ae0dcc4db_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十二条（节选）　责任单位应当按照责任书的规定，做好规定范围内的环境卫生工作。
依明示要求办理
-/
def check_1c86b9f9bc44_22 : Rule := ⟨"责任单位", .instruction, "按照责任书的规定", "做好规定范围内的环境卫生工作"⟩
theorem rule_1c86b9f9bc44_22 (e : Evidence) :
    review check_1c86b9f9bc44_22 e = .missing ↔ gap check_1c86b9f9bc44_22 e :=
  gap_iff check_1c86b9f9bc44_22 e
example : tests check_1c86b9f9bc44_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十二条（节选）　市、县人民政府城镇供水行政主管部门应当依据城镇供水专项规划，编制城镇供水设施建设及其改造的年度计划，
依明示要求办理
-/
def check_d8df6690cc69_12 : Rule := ⟨"市、县人民政府城镇供水行政主管部门", .instruction, "依据城镇供水专项规划", "编制城镇供水设施建设及其改造的年度计划"⟩
theorem rule_d8df6690cc69_12 (e : Evidence) :
    review check_d8df6690cc69_12 e = .missing ↔ gap check_d8df6690cc69_12 e :=
  gap_iff check_d8df6690cc69_12 e
example : tests check_d8df6690cc69_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第三十九条（节选）　市、县人民政府城镇供水行政主管部门应当按照国家有关规定，实施城镇公共供水特许经营权招标投标，
依明示要求办理
-/
def check_d8df6690cc69_39 : Rule := ⟨"市、县人民政府城镇供水行政主管部门", .instruction, "按照国家有关规定", "实施城镇公共供水特许经营权招标投标"⟩
theorem rule_d8df6690cc69_39 (e : Evidence) :
    review check_d8df6690cc69_39 e = .missing ↔ gap check_d8df6690cc69_39 e :=
  gap_iff check_d8df6690cc69_39 e
example : tests check_d8df6690cc69_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第三十四条（节选）　省、设区的市人民政府应当根据国土空间规划和大数据发展应用的需要，依法保障大数据发展应用的项目建设用地。
根据实际情况办理
-/
def check_c9e07fee6bf6_34 : Rule := ⟨"省、设区的市人民政府", .circumstance, "根据国土空间规划和大数据发展应用的需要", "依法保障大数据发展应用的项目建设用地"⟩
theorem rule_c9e07fee6bf6_34 (e : Evidence) :
    review check_c9e07fee6bf6_34 e = .missing ↔ gap check_c9e07fee6bf6_34 e :=
  gap_iff check_c9e07fee6bf6_34 e
example : tests check_c9e07fee6bf6_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第四条（节选）　平台经济等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，
根据实际情况办理
-/
def check_685a58746ce8_4 : Rule := ⟨"平台经济等新兴行业、领域的生产经营单位", .circumstance, "根据本行业、领域的特点", "建立健全并落实全员安全生产责任制"⟩
theorem rule_685a58746ce8_4 (e : Evidence) :
    review check_685a58746ce8_4 e = .missing ↔ gap check_685a58746ce8_4 e :=
  gap_iff check_685a58746ce8_4 e
example : tests check_685a58746ce8_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十七条（节选）　公共图书馆应当根据国家和省有关规定，建立志愿服务机制，
依明示要求办理
-/
def check_497408186716_27 : Rule := ⟨"公共图书馆", .instruction, "根据国家和省有关规定", "建立志愿服务机制"⟩
theorem rule_497408186716_27 (e : Evidence) :
    review check_497408186716_27 e = .missing ↔ gap check_497408186716_27 e :=
  gap_iff check_497408186716_27 e
example : tests check_497408186716_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第二十七条（节选）　实行生活垃圾分类投放管理责任人制度，管理责任人应当按照生活垃圾分类要求，设置生活垃圾分类收集容器，
依明示要求办理
-/
def check_0f9032ecef29_27 : Rule := ⟨"实行生活垃圾分类投放管理责任人制度，管理责任人", .instruction, "按照生活垃圾分类要求", "设置生活垃圾分类收集容器"⟩
theorem rule_0f9032ecef29_27 (e : Evidence) :
    review check_0f9032ecef29_27 e = .missing ↔ gap check_0f9032ecef29_27 e :=
  gap_iff check_0f9032ecef29_27 e
example : tests check_0f9032ecef29_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十五条（节选）　本人不愿恢复工作的，单位应当根据国家有关规定，支付经济补偿金，
依明示要求办理
-/
def check_62a0a78be093_45 : Rule := ⟨"本人不愿恢复工作的，单位", .instruction, "根据国家有关规定", "支付经济补偿金"⟩
theorem rule_62a0a78be093_45 (e : Evidence) :
    review check_62a0a78be093_45 e = .missing ↔ gap check_62a0a78be093_45 e :=
  gap_iff check_62a0a78be093_45 e
example : tests check_62a0a78be093_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第十条（节选）　省、设区的市人民政府标准化主管部门应当根据论证评估、调查结果以及审查意见，编制地方标准制定项目计划，
根据实际情况办理
-/
def check_bf4738d333a2_10 : Rule := ⟨"省、设区的市人民政府标准化主管部门", .circumstance, "根据论证评估、调查结果以及审查意见", "编制地方标准制定项目计划"⟩
theorem rule_bf4738d333a2_10 (e : Evidence) :
    review check_bf4738d333a2_10 e = .missing ↔ gap check_bf4738d333a2_10 e :=
  gap_iff check_bf4738d333a2_10 e
example : tests check_bf4738d333a2_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第四条（节选）　县级以上人民政府市场监管、工业和信息化、财政、地方金融管理、科技、人力资源社会保障、生态环境、自然资源、农业农村、商务、司法行政、统计等部门应当按照各自职责，共同做好促进民营经济发展相关工作。
依明示要求办理
-/
def check_3156a40e9e32_4 : Rule := ⟨"县级以上人民政府市场监管、工业和信息化、财政、地方金融管理、科技、人力资源社会保障、生态环境、自然资源、农业农村、商务、司法行政、统计等部门", .instruction, "按照各自职责", "共同做好促进民营经济发展相关工作"⟩
theorem rule_3156a40e9e32_4 (e : Evidence) :
    review check_3156a40e9e32_4 e = .missing ↔ gap check_3156a40e9e32_4 e :=
  gap_iff check_3156a40e9e32_4 e
example : tests check_3156a40e9e32_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第十三条（节选）　县级以上人民政府应当根据湿地保护与利用的实际需要，完善湿地保护与利用制度，
根据实际情况办理
-/
def check_cfc8f1578083_13 : Rule := ⟨"县级以上人民政府", .circumstance, "根据湿地保护与利用的实际需要", "完善湿地保护与利用制度"⟩
theorem rule_cfc8f1578083_13 (e : Evidence) :
    review check_cfc8f1578083_13 e = .missing ↔ gap check_cfc8f1578083_13 e :=
  gap_iff check_cfc8f1578083_13 e
example : tests check_cfc8f1578083_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第二十八条（节选）　供电企业应当按照有序用电方案，制定具体实施计划并组织实施。
依明示要求办理
-/
def check_b06286f3bb1d_28 : Rule := ⟨"供电企业", .instruction, "按照有序用电方案", "制定具体实施计划并组织实施"⟩
theorem rule_b06286f3bb1d_28 (e : Evidence) :
    review check_b06286f3bb1d_28 e = .missing ↔ gap check_b06286f3bb1d_28 e :=
  gap_iff check_b06286f3bb1d_28 e
example : tests check_b06286f3bb1d_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第四十条（节选）　重大活动需要临时特殊供电保障的，承办方、电力管理部门、国家能源主管部门地方派出机构、电力企业、重点用户等相关单位应当根据国家有关规定，共同做好电力安全保障工作。
依明示要求办理
-/
def check_b06286f3bb1d_40 : Rule := ⟨"重大活动需要临时特殊供电保障的，承办方、电力管理部门、国家能源主管部门地方派出机构、电力企业、重点用户等相关单位", .instruction, "根据国家有关规定", "共同做好电力安全保障工作"⟩
theorem rule_b06286f3bb1d_40 (e : Evidence) :
    review check_b06286f3bb1d_40 e = .missing ↔ gap check_b06286f3bb1d_40 e :=
  gap_iff check_b06286f3bb1d_40 e
example : tests check_b06286f3bb1d_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第十五条（节选）　设区的市、县级人民政府应当根据经济社会发展、人口分布、就业需求、城镇化进程和教育发展实际，制定本行政区域中等职业教育布局结构调整规划。
根据实际情况办理
-/
def check_43547675e9f6_15 : Rule := ⟨"设区的市、县级人民政府", .circumstance, "根据经济社会发展、人口分布、就业需求、城镇化进程和教育发展实际", "制定本行政区域中等职业教育布局结构调整规划"⟩
theorem rule_43547675e9f6_15 (e : Evidence) :
    review check_43547675e9f6_15 e = .missing ↔ gap check_43547675e9f6_15 e :=
  gap_iff check_43547675e9f6_15 e
example : tests check_43547675e9f6_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十一条（节选）　航道工程建设应当根据需要，同步建设水上服务区、锚地等服务保障设施，
根据实际情况办理
-/
def check_b3248b2e4633_11 : Rule := ⟨"航道工程建设", .circumstance, "根据需要", "同步建设水上服务区、锚地等服务保障设施"⟩
theorem rule_b3248b2e4633_11 (e : Evidence) :
    review check_b3248b2e4633_11 e = .missing ↔ gap check_b3248b2e4633_11 e :=
  gap_iff check_b3248b2e4633_11 e
example : tests check_b3248b2e4633_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十三条（节选）　新建、改建、扩建市政设施，应当按照国家有关规定，同步建设市政设施安全运行的信息监控设施，
依明示要求办理
-/
def check_e721475e534e_13 : Rule := ⟨"新建、改建、扩建市政设施，", .instruction, "按照国家有关规定", "同步建设市政设施安全运行的信息监控设施"⟩
theorem rule_e721475e534e_13 (e : Evidence) :
    review check_e721475e534e_13 e = .missing ↔ gap check_e721475e534e_13 e :=
  gap_iff check_e721475e534e_13 e
example : tests check_e721475e534e_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十六条（节选）　城市新区、各类园区、成片开发区域的新建道路应当根据功能需求，同步建设地下综合管廊。
根据实际情况办理
-/
def check_e721475e534e_16 : Rule := ⟨"城市新区、各类园区、成片开发区域的新建道路", .circumstance, "根据功能需求", "同步建设地下综合管廊"⟩
theorem rule_e721475e534e_16 (e : Evidence) :
    review check_e721475e534e_16 e = .missing ↔ gap check_e721475e534e_16 e :=
  gap_iff check_e721475e534e_16 e
example : tests check_e721475e534e_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十二条（节选）　广播电台、电视台、广播电视传输覆盖网和监测、监控网运营单位应当按照国家规定，使用获得有效入网认定证书的有关广播电视设备器材。
依明示要求办理
-/
def check_a6fb4b4326b4_12 : Rule := ⟨"广播电台、电视台、广播电视传输覆盖网和监测、监控网运营单位", .instruction, "按照国家规定", "使用获得有效入网认定证书的有关广播电视设备器材"⟩
theorem rule_a6fb4b4326b4_12 (e : Evidence) :
    review check_a6fb4b4326b4_12 e = .missing ↔ gap check_a6fb4b4326b4_12 e :=
  gap_iff check_a6fb4b4326b4_12 e
example : tests check_a6fb4b4326b4_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十五条（节选）　设区的市人民政府住房城乡建设主管部门应当根据国家、省有关规定和市场价格变化，定期发布工程材料市场价格信息及其价格指数，
根据实际情况办理
-/
def check_7e4076edc1b0_25 : Rule := ⟨"设区的市人民政府住房城乡建设主管部门", .circumstance, "根据国家、省有关规定和市场价格变化", "定期发布工程材料市场价格信息及其价格指数"⟩
theorem rule_7e4076edc1b0_25 (e : Evidence) :
    review check_7e4076edc1b0_25 e = .missing ↔ gap check_7e4076edc1b0_25 e :=
  gap_iff check_7e4076edc1b0_25 e
example : tests check_7e4076edc1b0_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第八条（节选）　各级财政、税务、审计、人事、公安、物价、技术监督等行政管理部门，应当按照各自的职责，协同做好技术市场管理工作。
依明示要求办理
-/
def check_ddacd40fa304_8 : Rule := ⟨"各级财政、税务、审计、人事、公安、物价、技术监督等行政管理部门，", .instruction, "按照各自的职责", "协同做好技术市场管理工作"⟩
theorem rule_ddacd40fa304_8 (e : Evidence) :
    review check_ddacd40fa304_8 e = .missing ↔ gap check_ddacd40fa304_8 e :=
  gap_iff check_ddacd40fa304_8 e
example : tests check_ddacd40fa304_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第九条（节选）　无线电管理机构应当根据国家有关无线电频率管理的规定和本省无线电事业发展规划，编制无线电频率使用专项规划。
依明示要求办理
-/
def check_679c8df46a00_9 : Rule := ⟨"无线电管理机构", .instruction, "根据国家有关无线电频率管理的规定和本省无线电事业发展规划", "编制无线电频率使用专项规划"⟩
theorem rule_679c8df46a00_9 (e : Evidence) :
    review check_679c8df46a00_9 e = .missing ↔ gap check_679c8df46a00_9 e :=
  gap_iff check_679c8df46a00_9 e
example : tests check_679c8df46a00_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十条（节选）　设置、使用业余无线电台，应当按照国家有关业余无线电台（站）管理的规定，办理设台审批手续，
依明示要求办理
-/
def check_679c8df46a00_20 : Rule := ⟨"设置、使用业余无线电台，", .instruction, "按照国家有关业余无线电台（站）管理的规定", "办理设台审批手续"⟩
theorem rule_679c8df46a00_20 (e : Evidence) :
    review check_679c8df46a00_20 e = .missing ↔ gap check_679c8df46a00_20 e :=
  gap_iff check_679c8df46a00_20 e
example : tests check_679c8df46a00_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十一条（节选）　设置、使用列入国家规定的电磁辐射建设项目和设备名录的无线电台（站），其设置、使用者应当按照国家有关建设项目生态环境保护管理的规定，进行电磁辐射环境影响评价，
依明示要求办理
-/
def check_679c8df46a00_31 : Rule := ⟨"设置、使用列入国家规定的电磁辐射建设项目和设备名录的无线电台（站），其设置、使用者", .instruction, "按照国家有关建设项目生态环境保护管理的规定", "进行电磁辐射环境影响评价"⟩
theorem rule_679c8df46a00_31 (e : Evidence) :
    review check_679c8df46a00_31 e = .missing ↔ gap check_679c8df46a00_31 e :=
  gap_iff check_679c8df46a00_31 e
example : tests check_679c8df46a00_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第十三条（节选）　成员单位应当依照各自职责，加强林业资源保护管理，
依明示要求办理
-/
def check_9cdf638a6ef6_13 : Rule := ⟨"成员单位", .instruction, "依照各自职责", "加强林业资源保护管理"⟩
theorem rule_9cdf638a6ef6_13 (e : Evidence) :
    review check_9cdf638a6ef6_13 e = .missing ↔ gap check_9cdf638a6ef6_13 e :=
  gap_iff check_9cdf638a6ef6_13 e
example : tests check_9cdf638a6ef6_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第六条（节选）　依法成立的水路运输行业组织，应当依照法律、法规和章程的规定，制定行业经营规范和服务标准，
依明示要求办理
-/
def check_ecdabc431c35_6 : Rule := ⟨"依法成立的水路运输行业组织，", .instruction, "依照法律、法规和章程的规定", "制定行业经营规范和服务标准"⟩
theorem rule_ecdabc431c35_6 (e : Evidence) :
    review check_ecdabc431c35_6 e = .missing ↔ gap check_ecdabc431c35_6 e :=
  gap_iff check_ecdabc431c35_6 e
example : tests check_ecdabc431c35_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第七条（节选）　机关、团体、企业、事业等单位应当结合自身特点，做好消防安全工作，
结合特定情况办理
-/
def check_797aea3f5e44_7 : Rule := ⟨"机关、团体、企业、事业等单位", .consider, "结合自身特点", "做好消防安全工作"⟩
theorem rule_797aea3f5e44_7 (e : Evidence) :
    review check_797aea3f5e44_7 e = .missing ↔ gap check_797aea3f5e44_7 e :=
  gap_iff check_797aea3f5e44_7 e
example : tests check_797aea3f5e44_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十六条（节选）　人员密集场所室内外装修、装饰，应当按照消防技术标准的要求，使用不燃、难燃材料；
依明示要求办理
-/
def check_797aea3f5e44_36 : Rule := ⟨"人员密集场所室内外装修、装饰，", .instruction, "按照消防技术标准的要求", "使用不燃、难燃材料"⟩
theorem rule_797aea3f5e44_36 (e : Evidence) :
    review check_797aea3f5e44_36 e = .missing ↔ gap check_797aea3f5e44_36 e :=
  gap_iff check_797aea3f5e44_36 e
example : tests check_797aea3f5e44_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十条（节选）　爱卫会应当按照分级管理要求，加强对卫生（健康）城镇、卫生（健康）村和卫生（健康）单位的日常监督管理并定期复查；
依明示要求办理
-/
def check_e5f7a5454c9e_40 : Rule := ⟨"爱卫会", .instruction, "按照分级管理要求", "加强对卫生（健康）城镇、卫生（健康）村和卫生（健康）单位的日常监督管理并定期复查"⟩
theorem rule_e5f7a5454c9e_40 (e : Evidence) :
    review check_e5f7a5454c9e_40 e = .missing ↔ gap check_e5f7a5454c9e_40 e :=
  gap_iff check_e5f7a5454c9e_40 e
example : tests check_e5f7a5454c9e_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十一条（节选）　省发展改革、住房和城乡建设部门应当根据本省人口、地域、生活垃圾产生量、处理目标等情况，组织编制全省生活垃圾处理专项规划，
根据实际情况办理
-/
def check_10eb88f5813f_11 : Rule := ⟨"省发展改革、住房和城乡建设部门", .circumstance, "根据本省人口、地域、生活垃圾产生量、处理目标等情况", "组织编制全省生活垃圾处理专项规划"⟩
theorem rule_10eb88f5813f_11 (e : Evidence) :
    review check_10eb88f5813f_11 e = .missing ↔ gap check_10eb88f5813f_11 e :=
  gap_iff check_10eb88f5813f_11 e
example : tests check_10eb88f5813f_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十一条（节选）　省人民政府教育、市场监督管理（知识产权）、科技部门应当按照国家规定，推动高等学校实施专利申请前评估制度。
依明示要求办理
-/
def check_ba9d82092c0d_21 : Rule := ⟨"省人民政府教育、市场监督管理（知识产权）、科技部门", .instruction, "按照国家规定", "推动高等学校实施专利申请前评估制度"⟩
theorem rule_ba9d82092c0d_21 (e : Evidence) :
    review check_ba9d82092c0d_21 e = .missing ↔ gap check_ba9d82092c0d_21 e :=
  gap_iff check_ba9d82092c0d_21 e
example : tests check_ba9d82092c0d_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十五条（节选）　工会、共青团、妇联等群众团体应当结合各自工作对象的特点，组织开展禁毒宣传教育。
结合特定情况办理
-/
def check_5438c35b5889_15 : Rule := ⟨"工会、共青团、妇联等群众团体", .consider, "结合各自工作对象的特点", "组织开展禁毒宣传教育"⟩
theorem rule_5438c35b5889_15 (e : Evidence) :
    review check_5438c35b5889_15 e = .missing ↔ gap check_5438c35b5889_15 e :=
  gap_iff check_5438c35b5889_15 e
example : tests check_5438c35b5889_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体应当结合各自联系对象的特点，组织开展科普活动。
结合特定情况办理
-/
def check_253f3f6f4997_27 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体", .consider, "结合各自联系对象的特点", "组织开展科普活动"⟩
theorem rule_253f3f6f4997_27 (e : Evidence) :
    review check_253f3f6f4997_27 e = .missing ↔ gap check_253f3f6f4997_27 e :=
  gap_iff check_253f3f6f4997_27 e
example : tests check_253f3f6f4997_27 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十八条（节选）　行业协会、企业事业单位、民办非企业单位和其他社会组织应当结合本行业、本单位的实际，组织开展以提高技术水平和创新能力为重点的科普活动，
结合特定情况办理
-/
def check_253f3f6f4997_28 : Rule := ⟨"行业协会、企业事业单位、民办非企业单位和其他社会组织", .consider, "结合本行业、本单位的实际", "组织开展以提高技术水平和创新能力为重点的科普活动"⟩
theorem rule_253f3f6f4997_28 (e : Evidence) :
    review check_253f3f6f4997_28 e = .missing ↔ gap check_253f3f6f4997_28 e :=
  gap_iff check_253f3f6f4997_28 e
example : tests check_253f3f6f4997_28 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四十四条（节选）　县级以上人民政府及有关部门、红色资源相关单位应当根据实际需要，加快红色资源保护和传承的领军人才、科技人才、技能人才、复合型管理人才培养，
根据实际情况办理
-/
def check_e62c607305a7_44 : Rule := ⟨"县级以上人民政府及有关部门、红色资源相关单位", .circumstance, "根据实际需要", "加快红色资源保护和传承的领军人才、科技人才、技能人才、复合型管理人才培养"⟩
theorem rule_e62c607305a7_44 (e : Evidence) :
    review check_e62c607305a7_44 e = .missing ↔ gap check_e62c607305a7_44 e :=
  gap_iff check_e62c607305a7_44 e
example : tests check_e62c607305a7_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第三十八条（节选）　设区的市、县级人民政府应当按照国务院和省人民政府关于合理调整产业结构、企业结构、产品结构和能源消费结构的有关要求，推进节能技术进步，
依明示要求办理
-/
def check_2b082d3eb167_38 : Rule := ⟨"设区的市、县级人民政府", .instruction, "按照国务院和省人民政府关于合理调整产业结构、企业结构、产品结构和能源消费结构的有关要求", "推进节能技术进步"⟩
theorem rule_2b082d3eb167_38 (e : Evidence) :
    review check_2b082d3eb167_38 e = .missing ↔ gap check_2b082d3eb167_38 e :=
  gap_iff check_2b082d3eb167_38 e
example : tests check_2b082d3eb167_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第八条（节选）　铁路监管部门、铁路运输企业应当按照规定，制定突发事件应急预案，
依明示要求办理
-/
def check_312269b9ddcc_8 : Rule := ⟨"铁路监管部门、铁路运输企业", .instruction, "按照规定", "制定突发事件应急预案"⟩
theorem rule_312269b9ddcc_8 (e : Evidence) :
    review check_312269b9ddcc_8 e = .missing ↔ gap check_312269b9ddcc_8 e :=
  gap_iff check_312269b9ddcc_8 e
example : tests check_312269b9ddcc_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十四条（节选）　县级以上各级人民政府及其有关部门、铁路运输企业应当依照地质灾害防治法律法规的规定，做好铁路沿线地质灾害的预防、隐患治理和应急处理等工作。
依明示要求办理
-/
def check_312269b9ddcc_34 : Rule := ⟨"县级以上各级人民政府及其有关部门、铁路运输企业", .instruction, "依照地质灾害防治法律法规的规定", "做好铁路沿线地质灾害的预防、隐患治理和应急处理等工作"⟩
theorem rule_312269b9ddcc_34 (e : Evidence) :
    review check_312269b9ddcc_34 e = .missing ↔ gap check_312269b9ddcc_34 e :=
  gap_iff check_312269b9ddcc_34 e
example : tests check_312269b9ddcc_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四十九条（节选）　铁路沿线设区的市、县级人民政府与铁路运输企业应当按照国家及省有关规定，建立铁路沿线安全环境管理双段长工作责任制。
依明示要求办理
-/
def check_312269b9ddcc_49 : Rule := ⟨"铁路沿线设区的市、县级人民政府与铁路运输企业", .instruction, "按照国家及省有关规定", "建立铁路沿线安全环境管理双段长工作责任制"⟩
theorem rule_312269b9ddcc_49 (e : Evidence) :
    review check_312269b9ddcc_49 e = .missing ↔ gap check_312269b9ddcc_49 e :=
  gap_iff check_312269b9ddcc_49 e
example : tests check_312269b9ddcc_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十九条（节选）　沿江设区的市、县（市、区）人民政府应当根据港口发展要求，制定港口岸电设施、船舶受电设施建设和改造计划并组织实施，
依明示要求办理
-/
def check_a0207cd7bf41_29 : Rule := ⟨"沿江设区的市、县（市、区）人民政府", .instruction, "根据港口发展要求", "制定港口岸电设施、船舶受电设施建设和改造计划并组织实施"⟩
theorem rule_a0207cd7bf41_29 (e : Evidence) :
    review check_a0207cd7bf41_29 e = .missing ↔ gap check_a0207cd7bf41_29 e :=
  gap_iff check_a0207cd7bf41_29 e
example : tests check_a0207cd7bf41_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第二十五条（节选）　非煤矿山尾矿库应当按照国家和省的规定，安装使用在线监控系统，
依明示要求办理
-/
def check_9a6a6185dab3_25 : Rule := ⟨"非煤矿山尾矿库", .instruction, "按照国家和省的规定", "安装使用在线监控系统"⟩
theorem rule_9a6a6185dab3_25 (e : Evidence) :
    review check_9a6a6185dab3_25 e = .missing ↔ gap check_9a6a6185dab3_25 e :=
  gap_iff check_9a6a6185dab3_25 e
example : tests check_9a6a6185dab3_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第十二条（节选）　单一水源供水的市、县应当按照国家和省规定，建设备用饮用水水源，
依明示要求办理
-/
def check_18b619e11c8a_12 : Rule := ⟨"单一水源供水的市、县", .instruction, "按照国家和省规定", "建设备用饮用水水源"⟩
theorem rule_18b619e11c8a_12 (e : Evidence) :
    review check_18b619e11c8a_12 e = .missing ↔ gap check_18b619e11c8a_12 e :=
  gap_iff check_18b619e11c8a_12 e
example : tests check_18b619e11c8a_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
