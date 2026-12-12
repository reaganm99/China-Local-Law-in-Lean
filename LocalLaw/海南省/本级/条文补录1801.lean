import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十六条（节选）　相关市、县、自治县人民政府应当结合本行政区域实际，推动东坡文化与乡村振兴融合发展，
结合特定情况办理
-/
def check_bdd693a2f082_16 : Rule := ⟨"相关市、县、自治县人民政府", .consider, "结合本行政区域实际", "推动东坡文化与乡村振兴融合发展"⟩
theorem rule_bdd693a2f082_16 (e : Evidence) :
    review check_bdd693a2f082_16 e = .missing ↔ gap check_bdd693a2f082_16 e :=
  gap_iff check_bdd693a2f082_16 e
example : tests check_bdd693a2f082_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第九条（节选）　养老服务行业组织应当依照相关法律、法规的规定，制定行业规范，
依明示要求办理
-/
def check_0d894aa28dd8_9 : Rule := ⟨"养老服务行业组织", .instruction, "依照相关法律、法规的规定", "制定行业规范"⟩
theorem rule_0d894aa28dd8_9 (e : Evidence) :
    review check_0d894aa28dd8_9 e = .missing ↔ gap check_0d894aa28dd8_9 e :=
  gap_iff check_0d894aa28dd8_9 e
example : tests check_0d894aa28dd8_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十条（节选）　省人民政府和南繁所在地市、县、自治县人民政府应当按照海南省总体规划和南繁所在地市、县、自治县总体规划以及南繁规划等规划，遵循节约用地、相对集中、系统配套、公共服务的原则，
依明示要求办理
-/
def check_d9e6a14006ed_40 : Rule := ⟨"省人民政府和南繁所在地市、县、自治县人民政府", .instruction, "按照海南省总体规划和南繁所在地市、县、自治县总体规划以及南繁规划等规划", "遵循节约用地、相对集中、系统配套、公共服务的原则"⟩
theorem rule_d9e6a14006ed_40 (e : Evidence) :
    review check_d9e6a14006ed_40 e = .missing ↔ gap check_d9e6a14006ed_40 e :=
  gap_iff check_d9e6a14006ed_40 e
example : tests check_d9e6a14006ed_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第六条（节选）　市、县（区）、自治县地方志工作机构应当根据省地方志编纂总体工作规划，制定本级地方志编纂工作规划，
依明示要求办理
-/
def check_2cb58eb95cb1_6 : Rule := ⟨"市、县（区）、自治县地方志工作机构", .instruction, "根据省地方志编纂总体工作规划", "制定本级地方志编纂工作规划"⟩
theorem rule_2cb58eb95cb1_6 (e : Evidence) :
    review check_2cb58eb95cb1_6 e = .missing ↔ gap check_2cb58eb95cb1_6 e :=
  gap_iff check_2cb58eb95cb1_6 e
example : tests check_2cb58eb95cb1_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第二十四条（节选）　违反本规定，擅自将地方志书作为个人著作发表的，应当根据侵权情况，依法承担停止侵害、消除影响、赔礼道歉、赔偿损失等民事责任。
根据实际情况办理
-/
def check_2cb58eb95cb1_24 : Rule := ⟨"违反本规定，擅自将地方志书作为个人著作发表的，", .circumstance, "根据侵权情况", "依法承担停止侵害、消除影响、赔礼道歉、赔偿损失等民事责任"⟩
theorem rule_2cb58eb95cb1_24 (e : Evidence) :
    review check_2cb58eb95cb1_24 e = .missing ↔ gap check_2cb58eb95cb1_24 e :=
  gap_iff check_2cb58eb95cb1_24 e
example : tests check_2cb58eb95cb1_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第二十八条（节选）　市、县（区）、自治县人民政府应当根据相关规划和标准，确定公共厕所、垃圾中转站、生活垃圾收集场所、废弃物收集容器等公共环境卫生设施的布局，
依明示要求办理
-/
def check_062b51c15ee9_28 : Rule := ⟨"市、县（区）、自治县人民政府", .instruction, "根据相关规划和标准", "确定公共厕所、垃圾中转站、生活垃圾收集场所、废弃物收集容器等公共环境卫生设施的布局"⟩
theorem rule_062b51c15ee9_28 (e : Evidence) :
    review check_062b51c15ee9_28 e = .missing ↔ gap check_062b51c15ee9_28 e :=
  gap_iff check_062b51c15ee9_28 e
example : tests check_062b51c15ee9_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第四十七条（节选）　市、县（区）、自治县人民政府应当根据国际旅游岛建设发展的需要，规划建设独具特色的旅游风情乡镇。
根据实际情况办理
-/
def check_062b51c15ee9_47 : Rule := ⟨"市、县（区）、自治县人民政府", .circumstance, "根据国际旅游岛建设发展的需要", "规划建设独具特色的旅游风情乡镇"⟩
theorem rule_062b51c15ee9_47 (e : Evidence) :
    review check_062b51c15ee9_47 e = .missing ↔ gap check_062b51c15ee9_47 e :=
  gap_iff check_062b51c15ee9_47 e
example : tests check_062b51c15ee9_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第九条（节选）　城镇规划行政主管部门在组织编制城镇控制性详细规划时，应当根据城镇总体规划，提出不同类型用地界线，
依明示要求办理
-/
def check_aeadc4615c3a_9 : Rule := ⟨"城镇规划行政主管部门在组织编制城镇控制性详细规划时，", .instruction, "根据城镇总体规划", "提出不同类型用地界线"⟩
theorem rule_aeadc4615c3a_9 (e : Evidence) :
    review check_aeadc4615c3a_9 e = .missing ↔ gap check_aeadc4615c3a_9 e :=
  gap_iff check_aeadc4615c3a_9 e
example : tests check_aeadc4615c3a_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十一条（节选）　人力资源和社会保障、卫生健康、自然资源和规划、农业农村、市场监督管理、民政、住房和城乡建设、生态环境、旅游和文化、教育、交通运输、退役军人事务等行政主管部门应当按照各自职责，依法开展行政调解、行政裁决工作，
依明示要求办理
-/
def check_efdd6ec6e3bf_11 : Rule := ⟨"人力资源和社会保障、卫生健康、自然资源和规划、农业农村、市场监督管理、民政、住房和城乡建设、生态环境、旅游和文化、教育、交通运输、退役军人事务等行政主管部门", .instruction, "按照各自职责", "依法开展行政调解、行政裁决工作"⟩
theorem rule_efdd6ec6e3bf_11 (e : Evidence) :
    review check_efdd6ec6e3bf_11 e = .missing ↔ gap check_efdd6ec6e3bf_11 e :=
  gap_iff check_efdd6ec6e3bf_11 e
example : tests check_efdd6ec6e3bf_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第十四条（节选）　政务部门应当按照国家和本省有关规定和标准，编制、注册登记、更新、维护政务信息资源目录，
依明示要求办理
-/
def check_9693e8ff41f2_14 : Rule := ⟨"政务部门", .instruction, "按照国家和本省有关规定和标准", "编制、注册登记、更新、维护政务信息资源目录"⟩
theorem rule_9693e8ff41f2_14 (e : Evidence) :
    review check_9693e8ff41f2_14 e = .missing ↔ gap check_9693e8ff41f2_14 e :=
  gap_iff check_9693e8ff41f2_14 e
example : tests check_9693e8ff41f2_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十一条（节选）　省和沿海市、县、自治县人民政府审批渔业养殖项目用海，应当根据国土空间规划合理布局，科学确定养殖密度，
根据实际情况办理
-/
def check_8cd26a304bbc_31 : Rule := ⟨"省和沿海市、县、自治县人民政府审批渔业养殖项目用海，", .circumstance, "根据国土空间规划合理布局", "科学确定养殖密度"⟩
theorem rule_8cd26a304bbc_31 (e : Evidence) :
    review check_8cd26a304bbc_31 e = .missing ↔ gap check_8cd26a304bbc_31 e :=
  gap_iff check_8cd26a304bbc_31 e
example : tests check_8cd26a304bbc_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第六条（节选）　少数民族地区各级各类学校应当根据实际，开展少数民族优秀文化教育活动。
根据实际情况办理
-/
def check_a301548b3d4d_6 : Rule := ⟨"少数民族地区各级各类学校", .circumstance, "根据实际", "开展少数民族优秀文化教育活动"⟩
theorem rule_a301548b3d4d_6 (e : Evidence) :
    review check_a301548b3d4d_6 e = .missing ↔ gap check_a301548b3d4d_6 e :=
  gap_iff check_a301548b3d4d_6 e
example : tests check_a301548b3d4d_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第九条（节选）　市、县（区）、自治县人民政府文物行政部门应当根据本行政区域内未定级不可移动文物保护管理现状和文物分布特点，制定保护措施。
根据实际情况办理
-/
def check_de2f62edfbfe_9 : Rule := ⟨"市、县（区）、自治县人民政府文物行政部门", .circumstance, "根据本行政区域内未定级不可移动文物保护管理现状和文物分布特点", "制定保护措施"⟩
theorem rule_de2f62edfbfe_9 (e : Evidence) :
    review check_de2f62edfbfe_9 e = .missing ↔ gap check_de2f62edfbfe_9 e :=
  gap_iff check_de2f62edfbfe_9 e
example : tests check_de2f62edfbfe_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第十一条（节选）　省人民政府无线电主管部门应当根据海南自由贸易试验区和中国特色自由贸易港建设需要，制定无线电先进技术频率使用方案，
根据实际情况办理
-/
def check_f42452526143_11 : Rule := ⟨"省人民政府无线电主管部门", .circumstance, "根据海南自由贸易试验区和中国特色自由贸易港建设需要", "制定无线电先进技术频率使用方案"⟩
theorem rule_f42452526143_11 (e : Evidence) :
    review check_f42452526143_11 e = .missing ↔ gap check_f42452526143_11 e :=
  gap_iff check_f42452526143_11 e
example : tests check_f42452526143_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十七条（节选）　松涛水库周边有关市、县、自治县人民政府应当根据省人民政府批准的城镇垃圾处理控制性规划，建设标准化垃圾处理厂，
依明示要求办理
-/
def check_112288aac7f6_27 : Rule := ⟨"松涛水库周边有关市、县、自治县人民政府", .instruction, "根据省人民政府批准的城镇垃圾处理控制性规划", "建设标准化垃圾处理厂"⟩
theorem rule_112288aac7f6_27 (e : Evidence) :
    review check_112288aac7f6_27 e = .missing ↔ gap check_112288aac7f6_27 e :=
  gap_iff check_112288aac7f6_27 e
example : tests check_112288aac7f6_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第十一条（节选）　副总林长应当按照分工，组织协调解决海南热带雨林国家公园与其所在区域在林业资源保护发展中的重大问题，
依明示要求办理
-/
def check_6da3d22aaf0e_11 : Rule := ⟨"副总林长", .instruction, "按照分工", "组织协调解决海南热带雨林国家公园与其所在区域在林业资源保护发展中的重大问题"⟩
theorem rule_6da3d22aaf0e_11 (e : Evidence) :
    review check_6da3d22aaf0e_11 e = .missing ↔ gap check_6da3d22aaf0e_11 e :=
  gap_iff check_6da3d22aaf0e_11 e
example : tests check_6da3d22aaf0e_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十九条（节选）　各级人民政府、有关部门和单位应当根据暴雨发生情况，加强河道、水库、堤防、闸坝、泵站等防洪设施建设，
根据实际情况办理
-/
def check_8dff7c4621df_19 : Rule := ⟨"各级人民政府、有关部门和单位", .circumstance, "根据暴雨发生情况", "加强河道、水库、堤防、闸坝、泵站等防洪设施建设"⟩
theorem rule_8dff7c4621df_19 (e : Evidence) :
    review check_8dff7c4621df_19 e = .missing ↔ gap check_8dff7c4621df_19 e :=
  gap_iff check_8dff7c4621df_19 e
example : tests check_8dff7c4621df_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十一条（节选）　市、县、自治县人民政府应当根据流域水污染防治规划，组织制定本行政区域水污染防治规划。
依明示要求办理
-/
def check_92329498e39f_11 : Rule := ⟨"市、县、自治县人民政府", .instruction, "根据流域水污染防治规划", "组织制定本行政区域水污染防治规划"⟩
theorem rule_92329498e39f_11 (e : Evidence) :
    review check_92329498e39f_11 e = .missing ↔ gap check_92329498e39f_11 e :=
  gap_iff check_92329498e39f_11 e
example : tests check_92329498e39f_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十二条（节选）　市、县、自治县人民政府应当根据国家有关规定和当地实际情况，制定永久基本农田地力分等定级办法，
根据实际情况办理
-/
def check_64607af8c7d6_22 : Rule := ⟨"市、县、自治县人民政府", .circumstance, "根据国家有关规定和当地实际情况", "制定永久基本农田地力分等定级办法"⟩
theorem rule_64607af8c7d6_22 (e : Evidence) :
    review check_64607af8c7d6_22 e = .missing ↔ gap check_64607af8c7d6_22 e :=
  gap_iff check_64607af8c7d6_22 e
example : tests check_64607af8c7d6_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等组织应当根据自身工作特点，加强对职工、青少年、妇女、残疾人等群体的法制宣传教育。
根据实际情况办理
-/
def check_5f1c1849c1ef_16 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等组织", .circumstance, "根据自身工作特点", "加强对职工、青少年、妇女、残疾人等群体的法制宣传教育"⟩
theorem rule_5f1c1849c1ef_16 (e : Evidence) :
    review check_5f1c1849c1ef_16 e = .missing ↔ gap check_5f1c1849c1ef_16 e :=
  gap_iff check_5f1c1849c1ef_16 e
example : tests check_5f1c1849c1ef_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第九条（节选）　沿海市、县、自治县人民政府环境保护行政主管部门应当根据省人民政府制定的重点海域主要污染物排放总量控制指标和主要污染源排放控制数量分配方案，核定辖区内重点排污企业向海域排放污染物的控制指标。
依明示要求办理
-/
def check_cf28889c0d39_9 : Rule := ⟨"沿海市、县、自治县人民政府环境保护行政主管部门", .instruction, "根据省人民政府制定的重点海域主要污染物排放总量控制指标和主要污染源排放控制数量分配方案", "核定辖区内重点排污企业向海域排放污染物的控制指标"⟩
theorem rule_cf28889c0d39_9 (e : Evidence) :
    review check_cf28889c0d39_9 e = .missing ↔ gap check_cf28889c0d39_9 e :=
  gap_iff check_cf28889c0d39_9 e
example : tests check_cf28889c0d39_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第四条（节选）　县级以上人民政府发展改革、工业和信息化、公安、自然资源和规划、生态环境、住房和城乡建设、水务、农业农村、应急管理、交通运输、市场监督管理等部门应当按照各自职责，做好铁路安全管理相关工作。
依明示要求办理
-/
def check_bdadb3aadfc6_4 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化、公安、自然资源和规划、生态环境、住房和城乡建设、水务、农业农村、应急管理、交通运输、市场监督管理等部门", .instruction, "按照各自职责", "做好铁路安全管理相关工作"⟩
theorem rule_bdadb3aadfc6_4 (e : Evidence) :
    review check_bdadb3aadfc6_4 e = .missing ↔ gap check_bdadb3aadfc6_4 e :=
  gap_iff check_bdadb3aadfc6_4 e
example : tests check_bdadb3aadfc6_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十六条（节选）　县级以上人民政府环境保护等主管部门及饮用水水源保护区管理单位应当按照各自职责建立动态巡查制度，组织对饮用水水源保护区及相关设施进行巡查；
依明示要求办理
-/
def check_b5843ebd5bd0_36 : Rule := ⟨"县级以上人民政府环境保护等主管部门及饮用水水源保护区管理单位", .instruction, "按照各自职责建立动态巡查制度", "组织对饮用水水源保护区及相关设施进行巡查"⟩
theorem rule_b5843ebd5bd0_36 (e : Evidence) :
    review check_b5843ebd5bd0_36 e = .missing ↔ gap check_b5843ebd5bd0_36 e :=
  gap_iff check_b5843ebd5bd0_36 e
example : tests check_b5843ebd5bd0_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
