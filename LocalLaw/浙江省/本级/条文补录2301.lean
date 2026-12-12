import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第十二条（节选）　省人民政府和乌溪江流域的市、县、区人民政府应当增加乌溪江流域环境保护的投入，加强乌溪江流域生态环境建设，改善生态环境，并建立科学、合理的补偿机制，
并列行为核对
-/
def check_dd9aa989e981_12 : Rule := ⟨"省人民政府和乌溪江流域的市、县、区人民政府", "增加乌溪江流域环境保护的投入，加强乌溪江流域生态环境建设，改善生态环境", .none, "建立科学、合理的补偿机制"⟩
theorem rule_dd9aa989e981_12 (e : Evidence) :
    review check_dd9aa989e981_12 e = .met ↔ fulfilled check_dd9aa989e981_12 e :=
  met_iff check_dd9aa989e981_12 e
example : tests check_dd9aa989e981_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十四条（节选）　发生事故时，应当按照预案启动应急响应，组织有关力量进行救援，并按照规定报告有关部门。
并列行为核对
-/
def check_a0174035763a_14 : Rule := ⟨"发生事故时，", "按照预案启动应急响应，组织有关力量进行救援", .none, "按照规定报告有关部门"⟩
theorem rule_a0174035763a_14 (e : Evidence) :
    review check_a0174035763a_14 e = .met ↔ fulfilled check_a0174035763a_14 e :=
  met_iff check_a0174035763a_14 e
example : tests check_a0174035763a_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十二条（节选）　正职领导人因特殊情况不能到会作说明的，应当说明原因，并委托副职领导人到会代作说明。
并列行为核对
-/
def check_17a953c60732_12 : Rule := ⟨"正职领导人因特殊情况不能到会作说明的，", "说明原因", .none, "委托副职领导人到会代作说明"⟩
theorem rule_17a953c60732_12 (e : Evidence) :
    review check_17a953c60732_12 e = .met ↔ fulfilled check_17a953c60732_12 e :=
  met_iff check_17a953c60732_12 e
example : tests check_17a953c60732_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第二十八条（节选）　接受指定的价格监测定点单位应当根据价格主管部门的要求报送相关信息，并确保报送的信息真实、准确、完整。
并列行为核对
-/
def check_f86e7cb33047_28 : Rule := ⟨"接受指定的价格监测定点单位", "根据价格主管部门的要求报送相关信息", .none, "确保报送的信息真实、准确、完整"⟩
theorem rule_f86e7cb33047_28 (e : Evidence) :
    review check_f86e7cb33047_28 e = .met ↔ fulfilled check_f86e7cb33047_28 e :=
  met_iff check_f86e7cb33047_28 e
example : tests check_f86e7cb33047_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十七条（节选）　嘉善县人民政府组织编制国民经济和社会发展规划纲要，应当体现示范区一体化高质量发展要求，并征求执委会的意见。
并列行为核对
-/
def check_e6b96dfa6709_17 : Rule := ⟨"嘉善县人民政府组织编制国民经济和社会发展规划纲要，", "体现示范区一体化高质量发展要求", .none, "征求执委会的意见"⟩
theorem rule_e6b96dfa6709_17 (e : Evidence) :
    review check_e6b96dfa6709_17 e = .met ↔ fulfilled check_e6b96dfa6709_17 e :=
  met_iff check_e6b96dfa6709_17 e
example : tests check_e6b96dfa6709_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第七条（节选）　体育彩票公益金用于全民健身事业的情况应当接受审计等部门的监督，并定期向社会公布。
并列时效核对
-/
def check_b7d210d21da6_7 : Rule := ⟨"体育彩票公益金用于全民健身事业的情况", "接受审计等部门的监督", .timing "定期", "向社会公布"⟩
theorem rule_b7d210d21da6_7 (e : Evidence) :
    review check_b7d210d21da6_7 e = .met ↔ fulfilled check_b7d210d21da6_7 e :=
  met_iff check_b7d210d21da6_7 e
example : tests check_b7d210d21da6_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第三十五条（节选）　公园和具有晨练场地的景点，应当向公众晨练活动开放，并公示开放时间。
并列行为核对
-/
def check_b7d210d21da6_35 : Rule := ⟨"公园和具有晨练场地的景点，", "向公众晨练活动开放", .none, "公示开放时间"⟩
theorem rule_b7d210d21da6_35 (e : Evidence) :
    review check_b7d210d21da6_35 e = .met ↔ fulfilled check_b7d210d21da6_35 e :=
  met_iff check_b7d210d21da6_35 e
example : tests check_b7d210d21da6_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第八条（节选）　设区的市、县（市、区）人民政府应当根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合当地经济社会发展水平和文化特色，制定公布本行政区域公共文化服务目录并组织实施。
并列行为核对
-/
def check_32640ccc1c9a_8 : Rule := ⟨"设区的市、县（市、区）人民政府", "根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合当地经济社会发展水平和文化特色，制定公布本行政区域公共文化服务目录", .none, "组织实施"⟩
theorem rule_32640ccc1c9a_8 (e : Evidence) :
    review check_32640ccc1c9a_8 e = .met ↔ fulfilled check_32640ccc1c9a_8 e :=
  met_iff check_32640ccc1c9a_8 e
example : tests check_32640ccc1c9a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第十条（节选）　招聘辅警应当遵循公开、平等、竞争、择优的原则，统一招聘标准和程序，严格选拔聘用，并接受社会监督。
并列行为核对
-/
def check_27ae4f0e088d_10 : Rule := ⟨"招聘辅警", "遵循公开、平等、竞争、择优的原则，统一招聘标准和程序，严格选拔聘用", .none, "接受社会监督"⟩
theorem rule_27ae4f0e088d_10 (e : Evidence) :
    review check_27ae4f0e088d_10 e = .met ↔ fulfilled check_27ae4f0e088d_10 e :=
  met_iff check_27ae4f0e088d_10 e
example : tests check_27ae4f0e088d_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第六条（节选）　县（市、区）人民政府应当依照国家和省的有关规定，组织划定公益林范围，并将公益林建设规模逐级报送至省林业行政主管部门。
并列行为核对
-/
def check_2aee70f4b30d_6 : Rule := ⟨"县（市、区）人民政府", "依照国家和省的有关规定，组织划定公益林范围", .none, "将公益林建设规模逐级报送至省林业行政主管部门"⟩
theorem rule_2aee70f4b30d_6 (e : Evidence) :
    review check_2aee70f4b30d_6 e = .met ↔ fulfilled check_2aee70f4b30d_6 e :=
  met_iff check_2aee70f4b30d_6 e
example : tests check_2aee70f4b30d_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府应当统筹规划建设动物和动物产品无害化处理公共设施，合理布局收集转运点，建立收集转运网络，并将无害化处理场所和收集转运点的运营单位名称、位置、服务范围、联系方式等向社会公布。
并列行为核对
-/
def check_9948e00ffb02_25 : Rule := ⟨"设区的市、县（市、区）人民政府", "统筹规划建设动物和动物产品无害化处理公共设施，合理布局收集转运点，建立收集转运网络", .none, "将无害化处理场所和收集转运点的运营单位名称、位置、服务范围、联系方式等向社会公布"⟩
theorem rule_9948e00ffb02_25 (e : Evidence) :
    review check_9948e00ffb02_25 e = .met ↔ fulfilled check_9948e00ffb02_25 e :=
  met_iff check_9948e00ffb02_25 e
example : tests check_9948e00ffb02_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十六条（节选）　为了公共利益需要，征收华侨私有房屋及其附属物、宅基地的，应当符合法律规定，并依法按照当地村（居）民补偿和安置标准给予补偿和安置。
并列依据核对
-/
def check_eeb3a9097f59_26 : Rule := ⟨"为了公共利益需要，征收华侨私有房屋及其附属物、宅基地的，", "符合法律规定", .legalBasis "依法", "按照当地村（居）民补偿和安置标准给予补偿和安置"⟩
theorem rule_eeb3a9097f59_26 (e : Evidence) :
    review check_eeb3a9097f59_26 e = .met ↔ fulfilled check_eeb3a9097f59_26 e :=
  met_iff check_eeb3a9097f59_26 e
example : tests check_eeb3a9097f59_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十四条（节选）　城市、县人民政府应当对公布的历史建筑设置保护标志，依照国务院《历史文化名城名镇名村保护条例》规定的要求建立历史建筑档案，并报省城乡建设主管部门和省文物主管部门备案。
并列行为核对
-/
def check_40b7dda35bc5_34 : Rule := ⟨"城市、县人民政府", "对公布的历史建筑设置保护标志，依照国务院《历史文化名城名镇名村保护条例》规定的要求建立历史建筑档案", .none, "报省城乡建设主管部门和省文物主管部门备案"⟩
theorem rule_40b7dda35bc5_34 (e : Evidence) :
    review check_40b7dda35bc5_34 e = .met ↔ fulfilled check_40b7dda35bc5_34 e :=
  met_iff check_40b7dda35bc5_34 e
example : tests check_40b7dda35bc5_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第二十条（节选）　人民代表大会常务委员会讨论、决定重大事项的有关情况，应当向本级人民代表大会代表通报，并向社会公布。
并列公开核对
-/
def check_3c66e5e410a9_20 : Rule := ⟨"人民代表大会常务委员会讨论、决定重大事项的有关情况，", "向本级人民代表大会代表通报", .audience "向社会", "公布"⟩
theorem rule_3c66e5e410a9_20 (e : Evidence) :
    review check_3c66e5e410a9_20 e = .met ↔ fulfilled check_3c66e5e410a9_20 e :=
  met_iff check_3c66e5e410a9_20 e
example : tests check_3c66e5e410a9_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十六条（节选）　因上级国土空间规划修改，国家标准、行业标准发生变化对设施配置规模和空间布局产生重大影响等情形确需修改国土空间专项规划的，应当开展修改必要性评估，并按照国家和省规定的权限和程序组织修改、报批。
并列行为核对
-/
def check_60cad60d0f0b_26 : Rule := ⟨"因上级国土空间规划修改，国家标准、行业标准发生变化对设施配置规模和空间布局产生重大影响等情形确需修改国土空间专项规划的，", "开展修改必要性评估", .none, "按照国家和省规定的权限和程序组织修改、报批"⟩
theorem rule_60cad60d0f0b_26 (e : Evidence) :
    review check_60cad60d0f0b_26 e = .met ↔ fulfilled check_60cad60d0f0b_26 e :=
  met_iff check_60cad60d0f0b_26 e
example : tests check_60cad60d0f0b_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十九条（节选）　土地使用权人应当根据核定的规划条件，重新取得规划许可，并依法补缴土地使用权出让金。
并列依据核对
-/
def check_60cad60d0f0b_49 : Rule := ⟨"土地使用权人", "根据核定的规划条件，重新取得规划许可", .legalBasis "依法", "补缴土地使用权出让金"⟩
theorem rule_60cad60d0f0b_49 (e : Evidence) :
    review check_60cad60d0f0b_49 e = .met ↔ fulfilled check_60cad60d0f0b_49 e :=
  met_iff check_60cad60d0f0b_49 e
example : tests check_60cad60d0f0b_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十二条（节选）　国防教育委员会办公室应当会同有关部门，做好国防教育教员的选聘、培训和管理工作，并建立国防教育培训师资库，
并列行为核对
-/
def check_f85d4123949c_22 : Rule := ⟨"国防教育委员会办公室", "会同有关部门，做好国防教育教员的选聘、培训和管理工作", .none, "建立国防教育培训师资库"⟩
theorem rule_f85d4123949c_22 (e : Evidence) :
    review check_f85d4123949c_22 e = .met ↔ fulfilled check_f85d4123949c_22 e :=
  met_iff check_f85d4123949c_22 e
example : tests check_f85d4123949c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十九条（节选）　采用货币方式补偿的，应当评估宅基地和住宅的价值，一并作出补偿。
并列行为核对
-/
def check_e17812b3f9ad_49 : Rule := ⟨"采用货币方式补偿的，", "评估宅基地和住宅的价值，一", .none, "作出补偿"⟩
theorem rule_e17812b3f9ad_49 (e : Evidence) :
    review check_e17812b3f9ad_49 e = .met ↔ fulfilled check_e17812b3f9ad_49 e :=
  met_iff check_e17812b3f9ad_49 e
example : tests check_e17812b3f9ad_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c36d7bfedabb_50 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c36d7bfedabb_50 (e : Evidence) :
    review check_c36d7bfedabb_50 e = .met ↔ fulfilled check_c36d7bfedabb_50 e :=
  met_iff check_c36d7bfedabb_50 e
example : tests check_c36d7bfedabb_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十五条（节选）　地方金融组织应当按照国家和省有关规定，向省地方金融监督管理部门报送财务会计报告、经营报告、注册会计师出具的年度审计报告等材料，并报告主要股东经营困难、主要负责人失联、发生流动性风险等严重影响经营的重大事项。
并列行为核对
-/
def check_2aa226d2ee0f_15 : Rule := ⟨"地方金融组织", "按照国家和省有关规定，向省地方金融监督管理部门报送财务会计报告、经营报告、注册会计师出具的年度审计报告等材料", .none, "报告主要股东经营困难、主要负责人失联、发生流动性风险等严重影响经营的重大事项"⟩
theorem rule_2aa226d2ee0f_15 (e : Evidence) :
    review check_2aa226d2ee0f_15 e = .met ↔ fulfilled check_2aa226d2ee0f_15 e :=
  met_iff check_2aa226d2ee0f_15 e
example : tests check_2aa226d2ee0f_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第二十一条（节选）　母婴室应当布局合理、通风良好，配备哺乳椅、尿布台等必要设备，并设置明显标识。
并列行为核对
-/
def check_a5c2b52a8d2a_21 : Rule := ⟨"母婴室", "布局合理、通风良好，配备哺乳椅、尿布台等必要设备", .none, "设置明显标识"⟩
theorem rule_a5c2b52a8d2a_21 (e : Evidence) :
    review check_a5c2b52a8d2a_21 e = .met ↔ fulfilled check_a5c2b52a8d2a_21 e :=
  met_iff check_a5c2b52a8d2a_21 e
example : tests check_a5c2b52a8d2a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十八条（节选）　设立公办幼儿园，应当按照国家和省规定的条件和程序，经教育行政部门和机构编制管理部门批准，并办理法人登记手续。
并列行为核对
-/
def check_0c1cdcfae74b_18 : Rule := ⟨"设立公办幼儿园，", "按照国家和省规定的条件和程序，经教育行政部门和机构编制管理部门批准", .none, "办理法人登记手续"⟩
theorem rule_0c1cdcfae74b_18 (e : Evidence) :
    review check_0c1cdcfae74b_18 e = .met ↔ fulfilled check_0c1cdcfae74b_18 e :=
  met_iff check_0c1cdcfae74b_18 e
example : tests check_0c1cdcfae74b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十二条（节选）　宗教教职人员以外的其他人员主持宗教活动的，应当符合该宗教规定要求，经有关宗教团体同意，并报设区的市宗教事务部门备案。
并列行为核对
-/
def check_438661073c0e_22 : Rule := ⟨"宗教教职人员以外的其他人员主持宗教活动的，", "符合该宗教规定要求，经有关宗教团体同意", .none, "报设区的市宗教事务部门备案"⟩
theorem rule_438661073c0e_22 (e : Evidence) :
    review check_438661073c0e_22 e = .met ↔ fulfilled check_438661073c0e_22 e :=
  met_iff check_438661073c0e_22 e
example : tests check_438661073c0e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十五条（节选）　公共体育设施应当向社会开放，并公布日常开放时间，
并列行为核对
-/
def check_f0cabe18ee21_15 : Rule := ⟨"公共体育设施", "向社会开放", .none, "公布日常开放时间"⟩
theorem rule_f0cabe18ee21_15 (e : Evidence) :
    review check_f0cabe18ee21_15 e = .met ↔ fulfilled check_f0cabe18ee21_15 e :=
  met_iff check_f0cabe18ee21_15 e
example : tests check_f0cabe18ee21_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三十三条（节选）　县级以上的地方各级人民代表大会常务委员会，各级人民政府和人民法院、人民检察院，应当适时向本级人民代表大会代表通报重要工作情况、本行政区域内的重大事项，并提供信息资料，
并列行为核对
-/
def check_476f77a6b93b_33 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会，各级人民政府和人民法院、人民检察院，", "适时向本级人民代表大会代表通报重要工作情况、本行政区域内的重大事项", .none, "提供信息资料"⟩
theorem rule_476f77a6b93b_33 (e : Evidence) :
    review check_476f77a6b93b_33 e = .met ↔ fulfilled check_476f77a6b93b_33 e :=
  met_iff check_476f77a6b93b_33 e
example : tests check_476f77a6b93b_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第九条（节选）　农场、林场、牧场、渔场的农业技术推广机构，应当认真做好本场农业技术推广工作，并加强与当地农业技术推广机构的协作，
并列行为核对
-/
def check_f05d2daff2d5_9 : Rule := ⟨"农场、林场、牧场、渔场的农业技术推广机构，", "认真做好本场农业技术推广工作", .none, "加强与当地农业技术推广机构的协作"⟩
theorem rule_f05d2daff2d5_9 (e : Evidence) :
    review check_f05d2daff2d5_9 e = .met ↔ fulfilled check_f05d2daff2d5_9 e :=
  met_iff check_f05d2daff2d5_9 e
example : tests check_f05d2daff2d5_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十一条（节选）　归侨、侨眷投资开发经营荒山、荒地、滩涂，从事农业、林业、牧业、渔业、副业生产的，各级人民政府和有关部门应当给予支持和鼓励，并按照有关规定在资金、技术等方面给予扶助。
并列行为核对
-/
def check_964c4b0f9b44_11 : Rule := ⟨"归侨、侨眷投资开发经营荒山、荒地、滩涂，从事农业、林业、牧业、渔业、副业生产的，各级人民政府和有关部门", "给予支持和鼓励", .none, "按照有关规定在资金、技术等方面给予扶助"⟩
theorem rule_964c4b0f9b44_11 (e : Evidence) :
    review check_964c4b0f9b44_11 e = .met ↔ fulfilled check_964c4b0f9b44_11 e :=
  met_iff check_964c4b0f9b44_11 e
example : tests check_964c4b0f9b44_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第八条（节选）　省人民政府民政部门应当会同财政、税务部门，根据慈善组织注册登记和开展慈善活动、信用记录、日常监督检查结果等情况，及时更新具有出具公益性捐赠税前扣除票据资格的慈善组织名单，并向社会公告。
并列公开核对
-/
def check_1d33ab4920b9_8 : Rule := ⟨"省人民政府民政部门", "会同财政、税务部门，根据慈善组织注册登记和开展慈善活动、信用记录、日常监督检查结果等情况，及时更新具有出具公益性捐赠税前扣除票据资格的慈善组织名单", .audience "向社会", "公告"⟩
theorem rule_1d33ab4920b9_8 (e : Evidence) :
    review check_1d33ab4920b9_8 e = .met ↔ fulfilled check_1d33ab4920b9_8 e :=
  met_iff check_1d33ab4920b9_8 e
example : tests check_1d33ab4920b9_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第十五条（节选）　国务院民政部门指定的互联网公开募捐服务平台在提供公开募捐服务时，应当查验慈善组织的登记证书、公开募捐资格证书，在显著位置公布慈善组织名称、公开募捐资格证书、募捐方案、联系方式、募捐信息查询方法等，并按照国家有关规定记录和保存慈善组织在其平台上发布的有关信息，
并列行为核对
-/
def check_1d33ab4920b9_15 : Rule := ⟨"国务院民政部门指定的互联网公开募捐服务平台在提供公开募捐服务时，", "查验慈善组织的登记证书、公开募捐资格证书，在显著位置公布慈善组织名称、公开募捐资格证书、募捐方案、联系方式、募捐信息查询方法等", .none, "按照国家有关规定记录和保存慈善组织在其平台上发布的有关信息"⟩
theorem rule_1d33ab4920b9_15 (e : Evidence) :
    review check_1d33ab4920b9_15 e = .met ↔ fulfilled check_1d33ab4920b9_15 e :=
  met_iff check_1d33ab4920b9_15 e
example : tests check_1d33ab4920b9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十四条（节选）　矿山企业关闭坑口，必须对闭坑后可能产生的危害采取预防措施，并依法履行审批手续。
并列依据核对
-/
def check_faaa796157c7_24 : Rule := ⟨"矿山企业关闭坑口，", "对闭坑后可能产生的危害采取预防措施", .legalBasis "依法", "履行审批手续"⟩
theorem rule_faaa796157c7_24 (e : Evidence) :
    review check_faaa796157c7_24 e = .met ↔ fulfilled check_faaa796157c7_24 e :=
  met_iff check_faaa796157c7_24 e
example : tests check_faaa796157c7_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第十九条（节选）　提供居间介绍服务的家政服务中介机构，应当在其经营场所的显著位置（电子商务经营者的首页显著位置）持续公示其中介身份，并在家政服务合同、委托合同中明确表明其中介身份。
并列行为核对
-/
def check_78ffd45f68da_19 : Rule := ⟨"提供居间介绍服务的家政服务中介机构，", "在其经营场所的显著位置（电子商务经营者的首页显著位置）持续公示其中介身份", .none, "在家政服务合同、委托合同中明确表明其中介身份"⟩
theorem rule_78ffd45f68da_19 (e : Evidence) :
    review check_78ffd45f68da_19 e = .met ↔ fulfilled check_78ffd45f68da_19 e :=
  met_iff check_78ffd45f68da_19 e
example : tests check_78ffd45f68da_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第十九条（节选）　对居住在偏僻山区等生产生活条件恶劣地方的少数民族居民，所在地人民政府应当在群众自愿的基础上，有计划地帮助其搬迁，并在资金、建房用地、物资等方面给予重点帮助和扶持。
并列行为核对
-/
def check_adda88e9c657_19 : Rule := ⟨"对居住在偏僻山区等生产生活条件恶劣地方的少数民族居民，所在地人民政府", "在群众自愿的基础上，有计划地帮助其搬迁", .none, "在资金、建房用地、物资等方面给予重点帮助和扶持"⟩
theorem rule_adda88e9c657_19 (e : Evidence) :
    review check_adda88e9c657_19 e = .met ↔ fulfilled check_adda88e9c657_19 e :=
  met_iff check_adda88e9c657_19 e
example : tests check_adda88e9c657_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十一条（节选）　在本省行政区域内居住的少数民族流动人口，有关部门、单位和乡（镇）人民政府、街道办事处应当按照规定及时为其办理居住登记申报和居住证申领等有关手续，并提供教育、就业、卫生和计划生育等方面的基本公共服务和便利。
并列行为核对
-/
def check_adda88e9c657_31 : Rule := ⟨"在本省行政区域内居住的少数民族流动人口，有关部门、单位和乡（镇）人民政府、街道办事处", "按照规定及时为其办理居住登记申报和居住证申领等有关手续", .none, "提供教育、就业、卫生和计划生育等方面的基本公共服务和便利"⟩
theorem rule_adda88e9c657_31 (e : Evidence) :
    review check_adda88e9c657_31 e = .met ↔ fulfilled check_adda88e9c657_31 e :=
  met_iff check_adda88e9c657_31 e
example : tests check_adda88e9c657_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第十五条（节选）　税务、财政等部门应当落实就业创业税费优惠政策，对符合条件的用人单位和劳动者按照规定缓征、减征、免征相关税费，并依法给予其他税费优惠。
并列依据核对
-/
def check_14fe127ce9b8_15 : Rule := ⟨"税务、财政等部门", "落实就业创业税费优惠政策，对符合条件的用人单位和劳动者按照规定缓征、减征、免征相关税费", .legalBasis "依法", "给予其他税费优惠"⟩
theorem rule_14fe127ce9b8_15 (e : Evidence) :
    review check_14fe127ce9b8_15 e = .met ↔ fulfilled check_14fe127ce9b8_15 e :=
  met_iff check_14fe127ce9b8_15 e
example : tests check_14fe127ce9b8_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第十七条（节选）　企业事业单位、基层群众性自治组织和其他社会组织应当依法开展社会风险隐患排查，定期排查、及时消除社会风险隐患，并按照规定及时向相关管理部门报告。
并列行为核对
-/
def check_444d655d7443_17 : Rule := ⟨"企业事业单位、基层群众性自治组织和其他社会组织", "依法开展社会风险隐患排查，定期排查、及时消除社会风险隐患", .none, "按照规定及时向相关管理部门报告"⟩
theorem rule_444d655d7443_17 (e : Evidence) :
    review check_444d655d7443_17 e = .met ↔ fulfilled check_444d655d7443_17 e :=
  met_iff check_444d655d7443_17 e
example : tests check_444d655d7443_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十五条（节选）　平安建设组织协调机构应当组织协调人民法院、司法行政等单位，建立健全诉讼与非诉讼的分流机制，并在程序、效力和执行等方面加强衔接。
并列行为核对
-/
def check_444d655d7443_45 : Rule := ⟨"平安建设组织协调机构", "组织协调人民法院、司法行政等单位，建立健全诉讼与非诉讼的分流机制", .none, "在程序、效力和执行等方面加强衔接"⟩
theorem rule_444d655d7443_45 (e : Evidence) :
    review check_444d655d7443_45 e = .met ↔ fulfilled check_444d655d7443_45 e :=
  met_iff check_444d655d7443_45 e
example : tests check_444d655d7443_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十四条（节选）　责工程初步设计文件审查的部门，应当严格审查，并承担相应责任。
并列行为核对
-/
def check_9a4dde59e5ff_24 : Rule := ⟨"责工程初步设计文件审查的部门，", "严格审查", .none, "承担相应责任"⟩
theorem rule_9a4dde59e5ff_24 (e : Evidence) :
    review check_9a4dde59e5ff_24 e = .met ↔ fulfilled check_9a4dde59e5ff_24 e :=
  met_iff check_9a4dde59e5ff_24 e
example : tests check_9a4dde59e5ff_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十二条（节选）　对暂未剥离的社会事务管理职能，应当制定清单并向社会公布。
并列公开核对
-/
def check_5c1378a6bab0_12 : Rule := ⟨"对暂未剥离的社会事务管理职能，", "制定清单", .audience "向社会", "公布"⟩
theorem rule_5c1378a6bab0_12 (e : Evidence) :
    review check_5c1378a6bab0_12 e = .met ↔ fulfilled check_5c1378a6bab0_12 e :=
  met_iff check_5c1378a6bab0_12 e
example : tests check_5c1378a6bab0_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第三十三条（节选）　国家机关、企业事业单位和共产主义青年团、工会、妇女联合会、红十字会、残疾人联合会、科学技术协会、慈善行业组织等团体、组织，应当鼓励本单位、本系统的人员参加志愿服务活动，并提供必要的支持。
并列行为核对
-/
def check_9333a2f21fd9_33 : Rule := ⟨"国家机关、企业事业单位和共产主义青年团、工会、妇女联合会、红十字会、残疾人联合会、科学技术协会、慈善行业组织等团体、组织，", "鼓励本单位、本系统的人员参加志愿服务活动", .none, "提供必要的支持"⟩
theorem rule_9333a2f21fd9_33 (e : Evidence) :
    review check_9333a2f21fd9_33 e = .met ↔ fulfilled check_9333a2f21fd9_33 e :=
  met_iff check_9333a2f21fd9_33 e
example : tests check_9333a2f21fd9_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第十三条（节选）　在技术交易活动中，卖方应当是所提供技术的合法拥有者，并保证其技术的真实性；
并列行为核对
-/
def check_ab5d506e1e08_13 : Rule := ⟨"在技术交易活动中，卖方", "是所提供技术的合法拥有者", .none, "保证其技术的真实性"⟩
theorem rule_ab5d506e1e08_13 (e : Evidence) :
    review check_ab5d506e1e08_13 e = .met ↔ fulfilled check_ab5d506e1e08_13 e :=
  met_iff check_ab5d506e1e08_13 e
example : tests check_ab5d506e1e08_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十条（节选）　公民和文物收藏单位以外的组织依法收藏文物，应当妥善保管，并接受文物行政部门的指导与监督；
并列行为核对
-/
def check_50e39c7537f2_50 : Rule := ⟨"公民和文物收藏单位以外的组织依法收藏文物，", "妥善保管", .none, "接受文物行政部门的指导与监督"⟩
theorem rule_50e39c7537f2_50 (e : Evidence) :
    review check_50e39c7537f2_50 e = .met ↔ fulfilled check_50e39c7537f2_50 e :=
  met_iff check_50e39c7537f2_50 e
example : tests check_50e39c7537f2_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十三条（节选）　运送、邮寄、携带文物出境，应当在文物出境前依法经国务院文物行政部门指定的文物进出境审核机构审核、许可，并标明文物出境标识。
并列行为核对
-/
def check_50e39c7537f2_53 : Rule := ⟨"运送、邮寄、携带文物出境，", "在文物出境前依法经国务院文物行政部门指定的文物进出境审核机构审核、许可", .none, "标明文物出境标识"⟩
theorem rule_50e39c7537f2_53 (e : Evidence) :
    review check_50e39c7537f2_53 e = .met ↔ fulfilled check_50e39c7537f2_53 e :=
  met_iff check_50e39c7537f2_53 e
example : tests check_50e39c7537f2_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十六条（节选）　省无线电管理机构在设区的市设立的派出机构应当会同发展改革、自然资源、生态环境等有关部门，根据全省无线电管理技术设施建设规划，明确本行政区域内固定无线电监测台（站）的布局和保护要求，并依法纳入有关国土空间规划。
并列依据核对
-/
def check_733d5bc98035_16 : Rule := ⟨"省无线电管理机构在设区的市设立的派出机构", "会同发展改革、自然资源、生态环境等有关部门，根据全省无线电管理技术设施建设规划，明确本行政区域内固定无线电监测台（站）的布局和保护要求", .legalBasis "依法", "纳入有关国土空间规划"⟩
theorem rule_733d5bc98035_16 (e : Evidence) :
    review check_733d5bc98035_16 e = .met ↔ fulfilled check_733d5bc98035_16 e :=
  met_iff check_733d5bc98035_16 e
example : tests check_733d5bc98035_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十七条（节选）　学校、幼儿园应当协助有关部门建立困境未成年人、留守未成年人和流动未成年人信息档案，了解其监护、抚养与身心健康情况，并定期将信息报送县（市、区）教育行政部门。
并列时效核对
-/
def check_ccccba7c81f0_17 : Rule := ⟨"学校、幼儿园", "协助有关部门建立困境未成年人、留守未成年人和流动未成年人信息档案，了解其监护、抚养与身心健康情况", .timing "定期", "将信息报送县（市、区）教育行政部门"⟩
theorem rule_ccccba7c81f0_17 (e : Evidence) :
    review check_ccccba7c81f0_17 e = .met ↔ fulfilled check_ccccba7c81f0_17 e :=
  met_iff check_ccccba7c81f0_17 e
example : tests check_ccccba7c81f0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第十四条（节选）　各级机关应当提高公务用车运行效益和保障效率，对公务用车的使用情况实行单车核算和公示，并落实卫星定位系统安装、标识管理、使用登记、指定地点停放、节假日封存等措施。
并列行为核对
-/
def check_85e494e48f28_14 : Rule := ⟨"各级机关", "提高公务用车运行效益和保障效率，对公务用车的使用情况实行单车核算和公示", .none, "落实卫星定位系统安装、标识管理、使用登记、指定地点停放、节假日封存等措施"⟩
theorem rule_85e494e48f28_14 (e : Evidence) :
    review check_85e494e48f28_14 e = .met ↔ fulfilled check_85e494e48f28_14 e :=
  met_iff check_85e494e48f28_14 e
example : tests check_85e494e48f28_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十五条（节选）　村经济合作社应当执行农村集体经济组织财务、会计制度，并遵守有关财经法律、法规、规章。
并列行为核对
-/
def check_edb23f184acc_35 : Rule := ⟨"村经济合作社", "执行农村集体经济组织财务、会计制度", .none, "遵守有关财经法律、法规、规章"⟩
theorem rule_edb23f184acc_35 (e : Evidence) :
    review check_edb23f184acc_35 e = .met ↔ fulfilled check_edb23f184acc_35 e :=
  met_iff check_edb23f184acc_35 e
example : tests check_edb23f184acc_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十一条（节选）　国家档案馆应当加强档案公共服务和基础设施建设，设置专门的档案利用接待场所，并配备相应的设施、设备。
并列行为核对
-/
def check_d499ecdbddb1_31 : Rule := ⟨"国家档案馆", "加强档案公共服务和基础设施建设，设置专门的档案利用接待场所", .none, "配备相应的设施、设备"⟩
theorem rule_d499ecdbddb1_31 (e : Evidence) :
    review check_d499ecdbddb1_31 e = .met ↔ fulfilled check_d499ecdbddb1_31 e :=
  met_iff check_d499ecdbddb1_31 e
example : tests check_d499ecdbddb1_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十一条（节选）　穿越林区的高压电缆、电线，业主单位应当采取防火措施，并定期进行线路检查。
并列时效核对
-/
def check_d5c92af4539d_21 : Rule := ⟨"穿越林区的高压电缆、电线，业主单位", "采取防火措施", .timing "定期", "进行线路检查"⟩
theorem rule_d5c92af4539d_21 (e : Evidence) :
    review check_d5c92af4539d_21 e = .met ↔ fulfilled check_d5c92af4539d_21 e :=
  met_iff check_d5c92af4539d_21 e
example : tests check_d5c92af4539d_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十五条（节选）　车站、港口、码头、商场、宾馆等公共场所传播气象信息的，信息内容应当适时、完整、准确，并标明信息来源。
并列行为核对
-/
def check_7934e130489a_15 : Rule := ⟨"车站、港口、码头、商场、宾馆等公共场所传播气象信息的，信息内容", "适时、完整、准确", .none, "标明信息来源"⟩
theorem rule_7934e130489a_15 (e : Evidence) :
    review check_7934e130489a_15 e = .met ↔ fulfilled check_7934e130489a_15 e :=
  met_iff check_7934e130489a_15 e
example : tests check_7934e130489a_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十八条（节选）　易受气象灾害危害地区的社区、村庄以及车站、港口、码头、学校、医院等公共场所，应当建设完善灾害性天气警报信息的接收、播发设施，并保证设施的正常运转。
并列行为核对
-/
def check_7934e130489a_18 : Rule := ⟨"易受气象灾害危害地区的社区、村庄以及车站、港口、码头、学校、医院等公共场所，", "建设完善灾害性天气警报信息的接收、播发设施", .none, "保证设施的正常运转"⟩
theorem rule_7934e130489a_18 (e : Evidence) :
    review check_7934e130489a_18 e = .met ↔ fulfilled check_7934e130489a_18 e :=
  met_iff check_7934e130489a_18 e
example : tests check_7934e130489a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第十二条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处应当保障管辖区域内的公益性乡镇渡口建设维护、渡船更新维修等费用，并逐步提高和改善渡工的待遇；
并列行为核对
-/
def check_b99909327e05_12 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处", "保障管辖区域内的公益性乡镇渡口建设维护、渡船更新维修等费用", .none, "逐步提高和改善渡工的待遇"⟩
theorem rule_b99909327e05_12 (e : Evidence) :
    review check_b99909327e05_12 e = .met ↔ fulfilled check_b99909327e05_12 e :=
  met_iff check_b99909327e05_12 e
example : tests check_b99909327e05_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第六条（节选）　各级人民政府应当按照安全管理责任制的规定，对本行政区域内水利工程安全负责，明确并公布水利工程安全管理责任人，
并列行为核对
-/
def check_5235ea733c1f_6 : Rule := ⟨"各级人民政府", "按照安全管理责任制的规定，对本行政区域内水利工程安全负责，明确", .none, "公布水利工程安全管理责任人"⟩
theorem rule_5235ea733c1f_6 (e : Evidence) :
    review check_5235ea733c1f_6 e = .met ↔ fulfilled check_5235ea733c1f_6 e :=
  met_iff check_5235ea733c1f_6 e
example : tests check_5235ea733c1f_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第十六条（节选）　广播、电视、报纸、网站等媒体应当按照国家有关规定和水行政主管部门要求播发、刊登水文情报预报，并标明发布机构名称和发布时间。
并列行为核对
-/
def check_611dfddf80fa_16 : Rule := ⟨"广播、电视、报纸、网站等媒体", "按照国家有关规定和水行政主管部门要求播发、刊登水文情报预报", .none, "标明发布机构名称和发布时间"⟩
theorem rule_611dfddf80fa_16 (e : Evidence) :
    review check_611dfddf80fa_16 e = .met ↔ fulfilled check_611dfddf80fa_16 e :=
  met_iff check_611dfddf80fa_16 e
example : tests check_611dfddf80fa_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十三条（节选）　制定海域使用权招标、拍卖、挂牌出让方案，应当对拟出让的海域使用权进行价值评估，并确定出让底价。
并列行为核对
-/
def check_9f30a973ea2c_23 : Rule := ⟨"制定海域使用权招标、拍卖、挂牌出让方案，", "对拟出让的海域使用权进行价值评估", .none, "确定出让底价"⟩
theorem rule_9f30a973ea2c_23 (e : Evidence) :
    review check_9f30a973ea2c_23 e = .met ↔ fulfilled check_9f30a973ea2c_23 e :=
  met_iff check_9f30a973ea2c_23 e
example : tests check_9f30a973ea2c_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十二条（节选）　港口主管部门接到报告后应当在规定时间内作出是否同意作业的决定，通知报告人，并通报海事管理机构。
并列行为核对
-/
def check_8c2858cb0fb8_32 : Rule := ⟨"港口主管部门接到报告后", "在规定时间内作出是否同意作业的决定，通知报告人", .none, "通报海事管理机构"⟩
theorem rule_8c2858cb0fb8_32 (e : Evidence) :
    review check_8c2858cb0fb8_32 e = .met ↔ fulfilled check_8c2858cb0fb8_32 e :=
  met_iff check_8c2858cb0fb8_32 e
example : tests check_8c2858cb0fb8_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第二十六条（节选）　燃气经营单位和个人应当在经营场所公示服务项目和收费标准，按照规定标准收取费用，并向燃气用户出具票据。
并列行为核对
-/
def check_f8c3d578aea2_26 : Rule := ⟨"燃气经营单位和个人", "在经营场所公示服务项目和收费标准，按照规定标准收取费用", .none, "向燃气用户出具票据"⟩
theorem rule_f8c3d578aea2_26 (e : Evidence) :
    review check_f8c3d578aea2_26 e = .met ↔ fulfilled check_f8c3d578aea2_26 e :=
  met_iff check_f8c3d578aea2_26 e
example : tests check_f8c3d578aea2_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三十五条（节选）　国家机关、医院、学校等应当做好控制吸烟工作，并参与爱卫会组织的创建无烟单位活动。
并列行为核对
-/
def check_798d0aa54709_35 : Rule := ⟨"国家机关、医院、学校等", "做好控制吸烟工作", .none, "参与爱卫会组织的创建无烟单位活动"⟩
theorem rule_798d0aa54709_35 (e : Evidence) :
    review check_798d0aa54709_35 e = .met ↔ fulfilled check_798d0aa54709_35 e :=
  met_iff check_798d0aa54709_35 e
example : tests check_798d0aa54709_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十条（节选）　物业服务人确需临时占用、挖掘道路、场地、绿地及其他共用部位、共用设施设备的，应当征求直接利害关系人的意见，征得业主委员会同意，事先在物业管理区域内公告，并依法办理相关手续。
并列依据核对
-/
def check_5c9164b4ade8_40 : Rule := ⟨"物业服务人确需临时占用、挖掘道路、场地、绿地及其他共用部位、共用设施设备的，", "征求直接利害关系人的意见，征得业主委员会同意，事先在物业管理区域内公告", .legalBasis "依法", "办理相关手续"⟩
theorem rule_5c9164b4ade8_40 (e : Evidence) :
    review check_5c9164b4ade8_40 e = .met ↔ fulfilled check_5c9164b4ade8_40 e :=
  met_iff check_5c9164b4ade8_40 e
example : tests check_5c9164b4ade8_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第十九条（节选）　电子商务、快递、外卖等行业经营者，应当优先使用经过绿色认证的电子运单、胶带、包装箱（袋）等包装产品，提供可循环利用包装袋，主动回收利用包装物，并建立和运用积分、计价优惠等制度，
并列行为核对
-/
def check_8356279fe0f8_19 : Rule := ⟨"电子商务、快递、外卖等行业经营者，", "优先使用经过绿色认证的电子运单、胶带、包装箱（袋）等包装产品，提供可循环利用包装袋，主动回收利用包装物", .none, "建立和运用积分、计价优惠等制度"⟩
theorem rule_8356279fe0f8_19 (e : Evidence) :
    review check_8356279fe0f8_19 e = .met ↔ fulfilled check_8356279fe0f8_19 e :=
  met_iff check_8356279fe0f8_19 e
example : tests check_8356279fe0f8_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十八条（节选）　通信、广播电视等线路设施与电力线路设施之间确需交叉跨越、搭挂的，后建方应当征得先建方的同意，并采取安全措施，
并列行为核对
-/
def check_db3c70e51283_68 : Rule := ⟨"通信、广播电视等线路设施与电力线路设施之间确需交叉跨越、搭挂的，后建方", "征得先建方的同意", .none, "采取安全措施"⟩
theorem rule_db3c70e51283_68 (e : Evidence) :
    review check_db3c70e51283_68 e = .met ↔ fulfilled check_db3c70e51283_68 e :=
  met_iff check_db3c70e51283_68 e
example : tests check_db3c70e51283_68 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十七条（节选）　管道企业应当按照临时用地合同约定的土地复垦质量要求，在临时用地期限届满前完成土地复垦，并依法向土地所在地县（市、区）自然资源主管部门申请验收。
并列依据核对
-/
def check_2076f8be197a_17 : Rule := ⟨"管道企业", "按照临时用地合同约定的土地复垦质量要求，在临时用地期限届满前完成土地复垦", .legalBasis "依法", "向土地所在地县（市、区）自然资源主管部门申请验收"⟩
theorem rule_2076f8be197a_17 (e : Evidence) :
    review check_2076f8be197a_17 e = .met ↔ fulfilled check_2076f8be197a_17 e :=
  met_iff check_2076f8be197a_17 e
example : tests check_2076f8be197a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第九条（节选）　矿产资源规划应当划定本行政区域的规划禁采区、规划限采区和规划开采区的具体范围，并予以公告。
并列行为核对
-/
def check_92bb65534183_9 : Rule := ⟨"矿产资源规划", "划定本行政区域的规划禁采区、规划限采区和规划开采区的具体范围", .none, "予以公告"⟩
theorem rule_92bb65534183_9 (e : Evidence) :
    review check_92bb65534183_9 e = .met ↔ fulfilled check_92bb65534183_9 e :=
  met_iff check_92bb65534183_9 e
example : tests check_92bb65534183_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十五条（节选）　申请就业救助，应当向户籍所在地乡镇（街道）、社区（村）公共就业服务机构提出，公共就业服务机构核实后予以登记，并免费提供就业岗位信息、职业介绍、职业指导等就业服务。
并列行为核对
-/
def check_f99aa438d81a_35 : Rule := ⟨"申请就业救助，", "向户籍所在地乡镇（街道）、社区（村）公共就业服务机构提出，公共就业服务机构核实后予以登记", .none, "免费提供就业岗位信息、职业介绍、职业指导等就业服务"⟩
theorem rule_f99aa438d81a_35 (e : Evidence) :
    review check_f99aa438d81a_35 e = .met ↔ fulfilled check_f99aa438d81a_35 e :=
  met_iff check_f99aa438d81a_35 e
example : tests check_f99aa438d81a_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第五十二条（节选）　省科学技术主管部门应当会同省有关部门采取措施，支持大型科学仪器、设施开放共享，并对开放共享情况进行分类考核和评估，
并列行为核对
-/
def check_84498656d85e_52 : Rule := ⟨"省科学技术主管部门", "会同省有关部门采取措施，支持大型科学仪器、设施开放共享", .none, "对开放共享情况进行分类考核和评估"⟩
theorem rule_84498656d85e_52 (e : Evidence) :
    review check_84498656d85e_52 e = .met ↔ fulfilled check_84498656d85e_52 e :=
  met_iff check_84498656d85e_52 e
example : tests check_84498656d85e_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十二条（节选）　县级以上红十字会应当加强对下级红十字会的财务监督和工作督查，并加强对委托第三方机构开展的社会公益项目的实施、资金使用等情况的过程监督和绩效评估。
并列行为核对
-/
def check_2f95ac4c9517_42 : Rule := ⟨"县级以上红十字会", "加强对下级红十字会的财务监督和工作督查", .none, "加强对委托第三方机构开展的社会公益项目的实施、资金使用等情况的过程监督和绩效评估"⟩
theorem rule_2f95ac4c9517_42 (e : Evidence) :
    review check_2f95ac4c9517_42 e = .met ↔ fulfilled check_2f95ac4c9517_42 e :=
  met_iff check_2f95ac4c9517_42 e
example : tests check_2f95ac4c9517_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第二十五条（节选）　由于不可抗力原因，需要使用孵化率等检验指标低于质量标准的蚕种的，应当由当地县（市、区）农业农村主管部门报经本级人民政府批准，并报省农业农村主管部门备案。
并列行为核对
-/
def check_ea62e8493e30_25 : Rule := ⟨"由于不可抗力原因，需要使用孵化率等检验指标低于质量标准的蚕种的，", "由当地县（市、区）农业农村主管部门报经本级人民政府批准", .none, "报省农业农村主管部门备案"⟩
theorem rule_ea62e8493e30_25 (e : Evidence) :
    review check_ea62e8493e30_25 e = .met ↔ fulfilled check_ea62e8493e30_25 e :=
  met_iff check_ea62e8493e30_25 e
example : tests check_ea62e8493e30_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第五条（节选）　县级人民代表大会常务委员会在街道设立的工作委员会（以下简称人大街道工委）应当在县级人民代表大会常务委员会和中国共产党街道工作委员会的领导下开展工作，并向县级人民代表大会常务委员会报告工作。
并列行为核对
-/
def check_ce53aa3e66e1_5 : Rule := ⟨"县级人民代表大会常务委员会在街道设立的工作委员会（以下简称人大街道工委）", "在县级人民代表大会常务委员会和中国共产党街道工作委员会的领导下开展工作", .none, "向县级人民代表大会常务委员会报告工作"⟩
theorem rule_ce53aa3e66e1_5 (e : Evidence) :
    review check_ce53aa3e66e1_5 e = .met ↔ fulfilled check_ce53aa3e66e1_5 e :=
  met_iff check_ce53aa3e66e1_5 e
example : tests check_ce53aa3e66e1_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十四条（节选）　人大街道工委应当于每年年底召开一次会议，总结本年度工作情况，研究制定下一年度工作计划，并向县级人民代表大会常务委员会报告。
并列行为核对
-/
def check_ce53aa3e66e1_14 : Rule := ⟨"人大街道工委", "于每年年底召开一次会议，总结本年度工作情况，研究制定下一年度工作计划", .none, "向县级人民代表大会常务委员会报告"⟩
theorem rule_ce53aa3e66e1_14 (e : Evidence) :
    review check_ce53aa3e66e1_14 e = .met ↔ fulfilled check_ce53aa3e66e1_14 e :=
  met_iff check_ce53aa3e66e1_14 e
example : tests check_ce53aa3e66e1_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第八条（节选）　向水体排放污染物的单位，必须依法取得排污许可证，并严格按照许可证规定的要求执行。
并列行为核对
-/
def check_d16b582efcd8_8 : Rule := ⟨"向水体排放污染物的单位，", "依法取得排污许可证", .none, "严格按照许可证规定的要求执行"⟩
theorem rule_d16b582efcd8_8 (e : Evidence) :
    review check_d16b582efcd8_8 e = .met ↔ fulfilled check_d16b582efcd8_8 e :=
  met_iff check_d16b582efcd8_8 e
example : tests check_d16b582efcd8_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十五条（节选）　铁路桥梁下的铁路用地用于群众休闲娱乐、体育健身、小型车辆停放等公益用途的，应当征得铁路运输企业同意，并采取安全防护措施，
并列行为核对
-/
def check_e87d283d2616_25 : Rule := ⟨"铁路桥梁下的铁路用地用于群众休闲娱乐、体育健身、小型车辆停放等公益用途的，", "征得铁路运输企业同意", .none, "采取安全防护措施"⟩
theorem rule_e87d283d2616_25 (e : Evidence) :
    review check_e87d283d2616_25 e = .met ↔ fulfilled check_e87d283d2616_25 e :=
  met_iff check_e87d283d2616_25 e
example : tests check_e87d283d2616_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十六条（节选）　集体协商双方应当在举行集体协商会议的七日前，将拟定协商的事项和参加协商的代表名单通知对方，并按照对方要求提供与集体协商有关的真实情况和资料。
并列行为核对
-/
def check_b368bf21137f_16 : Rule := ⟨"集体协商双方", "在举行集体协商会议的七日前，将拟定协商的事项和参加协商的代表名单通知对方", .none, "按照对方要求提供与集体协商有关的真实情况和资料"⟩
theorem rule_b368bf21137f_16 (e : Evidence) :
    review check_b368bf21137f_16 e = .met ↔ fulfilled check_b368bf21137f_16 e :=
  met_iff check_b368bf21137f_16 e
example : tests check_b368bf21137f_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十七条（节选）　确认和命名非物质文化遗产代表性传承人和代表性传承单位，应当组织有关专家评审，并向社会公示。
并列公开核对
-/
def check_27d97e437ab1_17 : Rule := ⟨"确认和命名非物质文化遗产代表性传承人和代表性传承单位，", "组织有关专家评审", .audience "向社会", "公示"⟩
theorem rule_27d97e437ab1_17 (e : Evidence) :
    review check_27d97e437ab1_17 e = .met ↔ fulfilled check_27d97e437ab1_17 e :=
  met_iff check_27d97e437ab1_17 e
example : tests check_27d97e437ab1_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会组成人员对审计工作报告和审计查出问题整改情况的报告提出的审议意见，本级人民政府应当研究处理，并按照要求向常务委员会提出研究处理情况报告。
并列行为核对
-/
def check_010f64d20836_40 : Rule := ⟨"县级以上人民代表大会常务委员会组成人员对审计工作报告和审计查出问题整改情况的报告提出的审议意见，本级人民政府", "研究处理", .none, "按照要求向常务委员会提出研究处理情况报告"⟩
theorem rule_010f64d20836_40 (e : Evidence) :
    review check_010f64d20836_40 e = .met ↔ fulfilled check_010f64d20836_40 e :=
  met_iff check_010f64d20836_40 e
example : tests check_010f64d20836_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第六条（节选）　省食品安全追溯系统应当方便食品和食用农产品生产经营者、消费者使用，具备追溯信息扫码录入和批量导入、库存管理、保质期预警、食品抽检意愿征集、抽检结果反馈、消费者投诉和举报等功能，并提供移动端和适老版。
并列行为核对
-/
def check_d3d79a263e8a_6 : Rule := ⟨"省食品安全追溯系统", "方便食品和食用农产品生产经营者、消费者使用，具备追溯信息扫码录入和批量导入、库存管理、保质期预警、食品抽检意愿征集、抽检结果反馈、消费者投诉和举报等功能", .none, "提供移动端和适老版"⟩
theorem rule_d3d79a263e8a_6 (e : Evidence) :
    review check_d3d79a263e8a_6 e = .met ↔ fulfilled check_d3d79a263e8a_6 e :=
  met_iff check_d3d79a263e8a_6 e
example : tests check_d3d79a263e8a_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第十六条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩从事接触直接入口食品工作的食品生产经营人员应当按照规定进行健康检查，持有有效健康证明，并在食品生产加工制作、传菜、销售过程中佩戴口罩。
并列行为核对
-/
def check_e8f2963ffbec_16 : Rule := ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩从事接触直接入口食品工作的食品生产经营人员", "按照规定进行健康检查，持有有效健康证明", .none, "在食品生产加工制作、传菜、销售过程中佩戴口罩"⟩
theorem rule_e8f2963ffbec_16 (e : Evidence) :
    review check_e8f2963ffbec_16 e = .met ↔ fulfilled check_e8f2963ffbec_16 e :=
  met_iff check_e8f2963ffbec_16 e
example : tests check_e8f2963ffbec_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
