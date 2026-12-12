import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十一条（节选）　列入常务委员会会议议程的法规案，在交付表决前提案人要求撤回的，提案人应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_56ec4f7d4708_61 : Rule := ⟨"列入常务委员会会议议程的法规案，在交付表决前提案人要求撤回的，提案人", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_56ec4f7d4708_61 (e : Evidence) :
    review check_56ec4f7d4708_61 e = .met ↔ fulfilled check_56ec4f7d4708_61 e :=
  met_iff check_56ec4f7d4708_61 e
example : tests check_56ec4f7d4708_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，应当将会议日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案及有关材料发给代表。
并列行为核对
-/
def check_812790524f39_10 : Rule := ⟨"省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，", "将会议日期和建议会议讨论的主要事项通知代表", .none, "将准备提请会议审议的法规草案及有关材料发给代表"⟩
theorem rule_812790524f39_10 (e : Evidence) :
    review check_812790524f39_10 e = .met ↔ fulfilled check_812790524f39_10 e :=
  met_iff check_812790524f39_10 e
example : tests check_812790524f39_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三十五条（节选）　数据交易平台应当建立安全、可信、可控、可追溯的数据交易环境，制定数据交易、信息披露、自律监管等规则，并采取有效措施依法保护个人数据、商业秘密和国家规定的重要数据。
并列行为核对
-/
def check_c60da1b0126d_35 : Rule := ⟨"数据交易平台", "建立安全、可信、可控、可追溯的数据交易环境，制定数据交易、信息披露、自律监管等规则", .none, "采取有效措施依法保护个人数据、商业秘密和国家规定的重要数据"⟩
theorem rule_c60da1b0126d_35 (e : Evidence) :
    review check_c60da1b0126d_35 e = .met ↔ fulfilled check_c60da1b0126d_35 e :=
  met_iff check_c60da1b0126d_35 e
example : tests check_c60da1b0126d_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十四条（节选）　发生数据安全事件时，应当依法启动应急预案，采取相应的应急处置措施，并按照规定向有关主管部门报告；
并列行为核对
-/
def check_c60da1b0126d_64 : Rule := ⟨"发生数据安全事件时，", "依法启动应急预案，采取相应的应急处置措施", .none, "按照规定向有关主管部门报告"⟩
theorem rule_c60da1b0126d_64 (e : Evidence) :
    review check_c60da1b0126d_64 e = .met ↔ fulfilled check_c60da1b0126d_64 e :=
  met_iff check_c60da1b0126d_64 e
example : tests check_c60da1b0126d_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第三条（节选）　发展散装水泥应当坚持限制袋装、鼓励散装的原则,并通过应用、推广预拌混凝土和预拌砂浆，
并列行为核对
-/
def check_7511d632e827_3 : Rule := ⟨"发展散装水泥", "坚持限制袋装、鼓励散装的原则,", .none, "通过应用、推广预拌混凝土和预拌砂浆"⟩
theorem rule_7511d632e827_3 (e : Evidence) :
    review check_7511d632e827_3 e = .met ↔ fulfilled check_7511d632e827_3 e :=
  met_iff check_7511d632e827_3 e
example : tests check_7511d632e827_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第十六条（节选）　景区、度假区、旅游线路沿线、旅游街区、乡村旅游点等应当建设符合国家标准的旅游厕所，并确保其数量充足、干净卫生、实用免费。
并列行为核对
-/
def check_1d49744e4d96_16 : Rule := ⟨"景区、度假区、旅游线路沿线、旅游街区、乡村旅游点等", "建设符合国家标准的旅游厕所", .none, "确保其数量充足、干净卫生、实用免费"⟩
theorem rule_1d49744e4d96_16 (e : Evidence) :
    review check_1d49744e4d96_16 e = .met ↔ fulfilled check_1d49744e4d96_16 e :=
  met_iff check_1d49744e4d96_16 e
example : tests check_1d49744e4d96_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十九条（节选）　农村可再生能源产品的生产经营者，应当对产品的质量负责，并对已销售的产品提供使用技术和售后服务。
并列行为核对
-/
def check_fbffbd5cd8bd_19 : Rule := ⟨"农村可再生能源产品的生产经营者，", "对产品的质量负责", .none, "对已销售的产品提供使用技术和售后服务"⟩
theorem rule_fbffbd5cd8bd_19 (e : Evidence) :
    review check_fbffbd5cd8bd_19 e = .met ↔ fulfilled check_fbffbd5cd8bd_19 e :=
  met_iff check_fbffbd5cd8bd_19 e
example : tests check_fbffbd5cd8bd_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十条（节选）　对残疾人、享受当地最低生活保障待遇的人员、退出现役的军人和随军家属等特殊服务对象的求职，应当给予优先照顾，并督促用人单位遵守有关法律、法规、规章，
并列行为核对
-/
def check_84da2867285b_30 : Rule := ⟨"对残疾人、享受当地最低生活保障待遇的人员、退出现役的军人和随军家属等特殊服务对象的求职，", "给予优先照顾", .none, "督促用人单位遵守有关法律、法规、规章"⟩
theorem rule_84da2867285b_30 (e : Evidence) :
    review check_84da2867285b_30 e = .met ↔ fulfilled check_84da2867285b_30 e :=
  met_iff check_84da2867285b_30 e
example : tests check_84da2867285b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第九条（节选）　县级以上人民政府有关部门、人民法院、人民检察院、妇女联合会等应当结合工作职责，做好涉及家庭暴力案件的信息登记、数据采集和分类统计工作，并将统计数据定期报送同级人民政府负责妇女儿童工作的机构。
并列行为核对
-/
def check_b1f945b5241f_9 : Rule := ⟨"县级以上人民政府有关部门、人民法院、人民检察院、妇女联合会等", "结合工作职责，做好涉及家庭暴力案件的信息登记、数据采集和分类统计工作", .none, "将统计数据定期报送同级人民政府负责妇女儿童工作的机构"⟩
theorem rule_b1f945b5241f_9 (e : Evidence) :
    review check_b1f945b5241f_9 e = .met ↔ fulfilled check_b1f945b5241f_9 e :=
  met_iff check_b1f945b5241f_9 e
example : tests check_b1f945b5241f_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第九条（节选）　司法鉴定行业协会应当依照协会章程开展活动，对会员进行行业自律管理，并接受司法行政部门的指导和监督。
并列行为核对
-/
def check_a7757cac9279_9 : Rule := ⟨"司法鉴定行业协会", "依照协会章程开展活动，对会员进行行业自律管理", .none, "接受司法行政部门的指导和监督"⟩
theorem rule_a7757cac9279_9 (e : Evidence) :
    review check_a7757cac9279_9 e = .met ↔ fulfilled check_a7757cac9279_9 e :=
  met_iff check_a7757cac9279_9 e
example : tests check_a7757cac9279_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第九条（节选）　建设产生、贮存、利用、处置固体废物的项目，应当符合生态环境分区管控要求，依法进行生态环境影响评价，并遵守国家有关建设项目环境保护管理的规定。
并列行为核对
-/
def check_9e85cf7fb87a_9 : Rule := ⟨"建设产生、贮存、利用、处置固体废物的项目，", "符合生态环境分区管控要求，依法进行生态环境影响评价", .none, "遵守国家有关建设项目环境保护管理的规定"⟩
theorem rule_9e85cf7fb87a_9 (e : Evidence) :
    review check_9e85cf7fb87a_9 e = .met ↔ fulfilled check_9e85cf7fb87a_9 e :=
  met_iff check_9e85cf7fb87a_9 e
example : tests check_9e85cf7fb87a_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十五条（节选）　有尾矿、粉煤灰、煤矸石等工业固体废物存量的单位，应当依法采取污染防治措施，制定计划，并采取综合利用等减量措施。
并列行为核对
-/
def check_9e85cf7fb87a_15 : Rule := ⟨"有尾矿、粉煤灰、煤矸石等工业固体废物存量的单位，", "依法采取污染防治措施，制定计划", .none, "采取综合利用等减量措施"⟩
theorem rule_9e85cf7fb87a_15 (e : Evidence) :
    review check_9e85cf7fb87a_15 e = .met ↔ fulfilled check_9e85cf7fb87a_15 e :=
  met_iff check_9e85cf7fb87a_15 e
example : tests check_9e85cf7fb87a_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十三条（节选）　从事土地开发利用活动，应当采取有效措施，防止、减少土壤污染，并确保建设用地符合土壤环境质量要求。
并列行为核对
-/
def check_c35184502caf_23 : Rule := ⟨"从事土地开发利用活动，", "采取有效措施，防止、减少土壤污染", .none, "确保建设用地符合土壤环境质量要求"⟩
theorem rule_c35184502caf_23 (e : Evidence) :
    review check_c35184502caf_23 e = .met ↔ fulfilled check_c35184502caf_23 e :=
  met_iff check_c35184502caf_23 e
example : tests check_c35184502caf_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四条（节选）　市、县人民政府应当优先发展热电联产和区域锅炉等集中供热方式，制定取消分散锅炉供热的计划，并按照城市供热专项规划逐年提高集中供热比例。
并列行为核对
-/
def check_4e963ceef32e_4 : Rule := ⟨"市、县人民政府", "优先发展热电联产和区域锅炉等集中供热方式，制定取消分散锅炉供热的计划", .none, "按照城市供热专项规划逐年提高集中供热比例"⟩
theorem rule_4e963ceef32e_4 (e : Evidence) :
    review check_4e963ceef32e_4 e = .met ↔ fulfilled check_4e963ceef32e_4 e :=
  met_iff check_4e963ceef32e_4 e
example : tests check_4e963ceef32e_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十一条（节选）　在建筑物、构筑物、广告设施以及道路、广场、绿地等处设置霓虹灯、射灯等景观灯光设施的，设置单位应当加强维护和管理，保持设施完好，并按规定的时间开启和关闭。
并列行为核对
-/
def check_0de4efdd2590_21 : Rule := ⟨"在建筑物、构筑物、广告设施以及道路、广场、绿地等处设置霓虹灯、射灯等景观灯光设施的，设置单位", "加强维护和管理，保持设施完好", .none, "按规定的时间开启和关闭"⟩
theorem rule_0de4efdd2590_21 (e : Evidence) :
    review check_0de4efdd2590_21 e = .met ↔ fulfilled check_0de4efdd2590_21 e :=
  met_iff check_0de4efdd2590_21 e
example : tests check_0de4efdd2590_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第九条（节选）　气象主管机构所属的气象台（站）应当负责加强灾害性降雪的预测预报，并向城市清除冰雪主管部门提供相关气象信息。
并列行为核对
-/
def check_b7c3712e1ee0_9 : Rule := ⟨"气象主管机构所属的气象台（站）", "负责加强灾害性降雪的预测预报", .none, "向城市清除冰雪主管部门提供相关气象信息"⟩
theorem rule_b7c3712e1ee0_9 (e : Evidence) :
    review check_b7c3712e1ee0_9 e = .met ↔ fulfilled check_b7c3712e1ee0_9 e :=
  met_iff check_b7c3712e1ee0_9 e
example : tests check_b7c3712e1ee0_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十七条（节选）　市、县燃气管理部门应当会同城乡规划等有关部门，按照国家有关标准和规定划定燃气设施保护范围，向社会公布，并在燃气设施保护范围周边显著位置设置保护范围标志。
并列行为核对
-/
def check_0a5e361c8c30_37 : Rule := ⟨"市、县燃气管理部门", "会同城乡规划等有关部门，按照国家有关标准和规定划定燃气设施保护范围，向社会公布", .none, "在燃气设施保护范围周边显著位置设置保护范围标志"⟩
theorem rule_0a5e361c8c30_37 (e : Evidence) :
    review check_0a5e361c8c30_37 e = .met ↔ fulfilled check_0a5e361c8c30_37 e :=
  met_iff check_0a5e361c8c30_37 e
example : tests check_0a5e361c8c30_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十三条（节选）　未达到国家大气环境质量标准的地区所在设区的市级、县级人民政府，应当按照国家和省大气污染防治目标要求和区域大气环境质量状况，及时编制大气环境质量限期达标规划，并采取有效措施，
并列行为核对
-/
def check_97badc8bd6e7_13 : Rule := ⟨"未达到国家大气环境质量标准的地区所在设区的市级、县级人民政府，", "按照国家和省大气污染防治目标要求和区域大气环境质量状况，及时编制大气环境质量限期达标规划", .none, "采取有效措施"⟩
theorem rule_97badc8bd6e7_13 (e : Evidence) :
    review check_97badc8bd6e7_13 e = .met ↔ fulfilled check_97badc8bd6e7_13 e :=
  met_iff check_97badc8bd6e7_13 e
example : tests check_97badc8bd6e7_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第十三条（节选）　设立宗教院校，应当符合国家规定的条件，并按照国家有关规定办理。
并列行为核对
-/
def check_38e54e2cbd06_13 : Rule := ⟨"设立宗教院校，", "符合国家规定的条件", .none, "按照国家有关规定办理"⟩
theorem rule_38e54e2cbd06_13 (e : Evidence) :
    review check_38e54e2cbd06_13 e = .met ↔ fulfilled check_38e54e2cbd06_13 e :=
  met_iff check_38e54e2cbd06_13 e
example : tests check_38e54e2cbd06_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十五条（节选）　省人民政府应当在本行政区域建立取用水总量控制指标体系，实行用水总量控制，并将国务院分配的用水总量控制指标分解到市、县级人民政府。
并列行为核对
-/
def check_abb45b412ec9_15 : Rule := ⟨"省人民政府", "在本行政区域建立取用水总量控制指标体系，实行用水总量控制", .none, "将国务院分配的用水总量控制指标分解到市、县级人民政府"⟩
theorem rule_abb45b412ec9_15 (e : Evidence) :
    review check_abb45b412ec9_15 e = .met ↔ fulfilled check_abb45b412ec9_15 e :=
  met_iff check_abb45b412ec9_15 e
example : tests check_abb45b412ec9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十一条（节选）　经批准的水功能区划应当向社会公告，并在水功能区的边界设立标志。
并列行为核对
-/
def check_abb45b412ec9_21 : Rule := ⟨"经批准的水功能区划", "向社会公告", .none, "在水功能区的边界设立标志"⟩
theorem rule_abb45b412ec9_21 (e : Evidence) :
    review check_abb45b412ec9_21 e = .met ↔ fulfilled check_abb45b412ec9_21 e :=
  met_iff check_abb45b412ec9_21 e
example : tests check_abb45b412ec9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第三十条（节选）　建设工程发生重大质量事故，勘察、设计单位应当参加事故原因调查，并参与提出处理方案。
并列行为核对
-/
def check_c2c080fa5a85_30 : Rule := ⟨"建设工程发生重大质量事故，勘察、设计单位", "参加事故原因调查", .none, "参与提出处理方案"⟩
theorem rule_c2c080fa5a85_30 (e : Evidence) :
    review check_c2c080fa5a85_30 e = .met ↔ fulfilled check_c2c080fa5a85_30 e :=
  met_iff check_c2c080fa5a85_30 e
example : tests check_c2c080fa5a85_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十八条（节选）　地基基础、主体结构的关键部位和关键工序的施工阶段应当实行全过程无间断旁站监理，并留存影像资料。
并列行为核对
-/
def check_751d72f078e2_18 : Rule := ⟨"地基基础、主体结构的关键部位和关键工序的施工阶段", "实行全过程无间断旁站监理", .none, "留存影像资料"⟩
theorem rule_751d72f078e2_18 (e : Evidence) :
    review check_751d72f078e2_18 e = .met ↔ fulfilled check_751d72f078e2_18 e :=
  met_iff check_751d72f078e2_18 e
example : tests check_751d72f078e2_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十二条（节选）　施工单位通过自检认定建设工程项目达到竣工条件的，应当向建设单位提交建设工程竣工报告，同时送交建设工程质量控制资料和建设工程技术资料，并在建设工程竣工验收合格后出具《建设工程质量保修书》。
并列行为核对
-/
def check_751d72f078e2_22 : Rule := ⟨"施工单位通过自检认定建设工程项目达到竣工条件的，", "向建设单位提交建设工程竣工报告，同时送交建设工程质量控制资料和建设工程技术资料", .none, "在建设工程竣工验收合格后出具《建设工程质量保修书》"⟩
theorem rule_751d72f078e2_22 (e : Evidence) :
    review check_751d72f078e2_22 e = .met ↔ fulfilled check_751d72f078e2_22 e :=
  met_iff check_751d72f078e2_22 e
example : tests check_751d72f078e2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十八条（节选）　市场监督管理部门以及其他有关部门、机构应当将企业获评文明单位情况依法计入企业信用信息公示系统，作为提高信用等级的重要参考因素，并向社会公布；
并列公开核对
-/
def check_199f3cada03f_28 : Rule := ⟨"市场监督管理部门以及其他有关部门、机构", "将企业获评文明单位情况依法计入企业信用信息公示系统，作为提高信用等级的重要参考因素", .audience "向社会", "公布"⟩
theorem rule_199f3cada03f_28 (e : Evidence) :
    review check_199f3cada03f_28 e = .met ↔ fulfilled check_199f3cada03f_28 e :=
  met_iff check_199f3cada03f_28 e
example : tests check_199f3cada03f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十二条（节选）　森林防火期内，通过森林防火区和在森林防火区内作业的机动车辆、机械等，应当安装防火装置，配备灭火器材，并采取有效措施，
并列行为核对
-/
def check_ca5fde6b4452_22 : Rule := ⟨"森林防火期内，通过森林防火区和在森林防火区内作业的机动车辆、机械等，", "安装防火装置，配备灭火器材", .none, "采取有效措施"⟩
theorem rule_ca5fde6b4452_22 (e : Evidence) :
    review check_ca5fde6b4452_22 e = .met ↔ fulfilled check_ca5fde6b4452_22 e :=
  met_iff check_ca5fde6b4452_22 e
example : tests check_ca5fde6b4452_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十二条（节选）　不宜生育的严重遗传性疾病应当由省卫生和计划生育行政部门指定的医疗保健机构负责最终诊断，并出具诊断证明书。
并列行为核对
-/
def check_2faecfb8e650_12 : Rule := ⟨"不宜生育的严重遗传性疾病", "由省卫生和计划生育行政部门指定的医疗保健机构负责最终诊断", .none, "出具诊断证明书"⟩
theorem rule_2faecfb8e650_12 (e : Evidence) :
    review check_2faecfb8e650_12 e = .met ↔ fulfilled check_2faecfb8e650_12 e :=
  met_iff check_2faecfb8e650_12 e
example : tests check_2faecfb8e650_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十三条（节选）　对医疗保健机构出具的婚前医学检查、遗传病诊断和产前诊断结果持有异议的当事人，应当在接到检查、诊断结果15日内向当地母婴保健医学技术鉴定委员会提出医学鉴定的书面申请，同时提供有关资料，并按规定交纳鉴定费用。
并列行为核对
-/
def check_2faecfb8e650_33 : Rule := ⟨"对医疗保健机构出具的婚前医学检查、遗传病诊断和产前诊断结果持有异议的当事人，", "在接到检查、诊断结果15日内向当地母婴保健医学技术鉴定委员会提出医学鉴定的书面申请，同时提供有关资料", .none, "按规定交纳鉴定费用"⟩
theorem rule_2faecfb8e650_33 (e : Evidence) :
    review check_2faecfb8e650_33 e = .met ↔ fulfilled check_2faecfb8e650_33 e :=
  met_iff check_2faecfb8e650_33 e
example : tests check_2faecfb8e650_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十五条（节选）　记录备份应当至少保存60日，并在有关部门依法查询时予以提供。
并列行为核对
-/
def check_c50aadf5543a_25 : Rule := ⟨"记录备份", "至少保存60日", .none, "在有关部门依法查询时予以提供"⟩
theorem rule_c50aadf5543a_25 (e : Evidence) :
    review check_c50aadf5543a_25 e = .met ↔ fulfilled check_c50aadf5543a_25 e :=
  met_iff check_c50aadf5543a_25 e
example : tests check_c50aadf5543a_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十条（节选）　险情发生水域附近的船舶、浮动设施上的人员获悉水上险情信息时，在不危及自身安全的情况下，应当尽力救助遇险人员，并且将有关情况及时向遇险地水上搜救指挥中心报告。
并列行为核对
-/
def check_918676760e8d_20 : Rule := ⟨"险情发生水域附近的船舶、浮动设施上的人员获悉水上险情信息时，在不危及自身安全的情况下，", "尽力救助遇险人员", .none, "将有关情况及时向遇险地水上搜救指挥中心报告"⟩
theorem rule_918676760e8d_20 (e : Evidence) :
    review check_918676760e8d_20 e = .met ↔ fulfilled check_918676760e8d_20 e :=
  met_iff check_918676760e8d_20 e
example : tests check_918676760e8d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第十六条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、工业园区建设、旅游开发等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级水行政主管部门的意见。
并列行为核对
-/
def check_6a7349b3b443_16 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、工业园区建设、旅游开发等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关", "在规划中提出水土流失预防和治理的对策和措施", .none, "在规划报请审批前征求本级水行政主管部门的意见"⟩
theorem rule_6a7349b3b443_16 (e : Evidence) :
    review check_6a7349b3b443_16 e = .met ↔ fulfilled check_6a7349b3b443_16 e :=
  met_iff check_6a7349b3b443_16 e
example : tests check_6a7349b3b443_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第二十六条（节选）　工业园区等区域应当依法配套建设相应的污水集中处理设施，按照规定安装自动监测设备，与生态环境主管部门的监控设备联网，并保证监测设备正常运行。
并列行为核对
-/
def check_2c25f6946a96_26 : Rule := ⟨"工业园区等区域", "依法配套建设相应的污水集中处理设施，按照规定安装自动监测设备，与生态环境主管部门的监控设备联网", .none, "保证监测设备正常运行"⟩
theorem rule_2c25f6946a96_26 (e : Evidence) :
    review check_2c25f6946a96_26 e = .met ↔ fulfilled check_2c25f6946a96_26 e :=
  met_iff check_2c25f6946a96_26 e
example : tests check_2c25f6946a96_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十九条（节选）　从事惊险娱乐服务行业的经营者，应当提供保障消费者人身安全的技术条件、服务设备和必要的救护设施，并制定应急预案。
并列行为核对
-/
def check_5f56872ff003_19 : Rule := ⟨"从事惊险娱乐服务行业的经营者，", "提供保障消费者人身安全的技术条件、服务设备和必要的救护设施", .none, "制定应急预案"⟩
theorem rule_5f56872ff003_19 (e : Evidence) :
    review check_5f56872ff003_19 e = .met ↔ fulfilled check_5f56872ff003_19 e :=
  met_iff check_5f56872ff003_19 e
example : tests check_5f56872ff003_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十条（节选）　商品交易市场经营者和柜台、场地出租者，应当核验场内经营者、承租者的营业执照、许可证件等资料，保存复印件，并向查询上述情况的消费者提供真实信息。
并列行为核对
-/
def check_5f56872ff003_40 : Rule := ⟨"商品交易市场经营者和柜台、场地出租者，", "核验场内经营者、承租者的营业执照、许可证件等资料，保存复印件", .none, "向查询上述情况的消费者提供真实信息"⟩
theorem rule_5f56872ff003_40 (e : Evidence) :
    review check_5f56872ff003_40 e = .met ↔ fulfilled check_5f56872ff003_40 e :=
  met_iff check_5f56872ff003_40 e
example : tests check_5f56872ff003_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第十四条（节选）　市（地）人民政府（行署）应当将其确定的畜禽定点屠宰厂（场）名单及时向社会公布，并报省人民政府备案。
并列行为核对
-/
def check_3ad135230c5a_14 : Rule := ⟨"市（地）人民政府（行署）", "将其确定的畜禽定点屠宰厂（场）名单及时向社会公布", .none, "报省人民政府备案"⟩
theorem rule_3ad135230c5a_14 (e : Evidence) :
    review check_3ad135230c5a_14 e = .met ↔ fulfilled check_3ad135230c5a_14 e :=
  met_iff check_3ad135230c5a_14 e
example : tests check_3ad135230c5a_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第十条（节选）　国家机关，工会、共产主义青年团、妇女联合会等社会团体，企业事业单位及其他组织应当参与社会性禁毒教育工作，并对本单位工作人员开展禁毒宣传教育。
并列行为核对
-/
def check_f2c9fc2b78f2_10 : Rule := ⟨"国家机关，工会、共产主义青年团、妇女联合会等社会团体，企业事业单位及其他组织", "参与社会性禁毒教育工作", .none, "对本单位工作人员开展禁毒宣传教育"⟩
theorem rule_f2c9fc2b78f2_10 (e : Evidence) :
    review check_f2c9fc2b78f2_10 e = .met ↔ fulfilled check_f2c9fc2b78f2_10 e :=
  met_iff check_f2c9fc2b78f2_10 e
example : tests check_f2c9fc2b78f2_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当支持城市社区建立日间照料中心、居家养老服务中心等养老服务设施，并通过政府购买服务等方式支持企业和社会组织，
并列行为核对
-/
def check_73a0691bbe17_30 : Rule := ⟨"县级以上人民政府及其有关部门", "支持城市社区建立日间照料中心、居家养老服务中心等养老服务设施", .none, "通过政府购买服务等方式支持企业和社会组织"⟩
theorem rule_73a0691bbe17_30 (e : Evidence) :
    review check_73a0691bbe17_30 e = .met ↔ fulfilled check_73a0691bbe17_30 e :=
  met_iff check_73a0691bbe17_30 e
example : tests check_73a0691bbe17_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第三十四条（节选）　向耕地使用者出让作为肥料的垃圾、污泥、污水、畜禽粪便的，出让方应当按照相关标准进行无害化处理，并提供有资质的检测机构出具的检测报告。
并列行为核对
-/
def check_cb770fcd9e39_34 : Rule := ⟨"向耕地使用者出让作为肥料的垃圾、污泥、污水、畜禽粪便的，出让方", "按照相关标准进行无害化处理", .none, "提供有资质的检测机构出具的检测报告"⟩
theorem rule_cb770fcd9e39_34 (e : Evidence) :
    review check_cb770fcd9e39_34 e = .met ↔ fulfilled check_cb770fcd9e39_34 e :=
  met_iff check_cb770fcd9e39_34 e
example : tests check_cb770fcd9e39_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第九条（节选）　航道建设应当符合航运发展规划和航道技术等级，并遵守国家有关法律、法规和基本建设程序的规定。
并列行为核对
-/
def check_05babb19b552_9 : Rule := ⟨"航道建设", "符合航运发展规划和航道技术等级", .none, "遵守国家有关法律、法规和基本建设程序的规定"⟩
theorem rule_05babb19b552_9 (e : Evidence) :
    review check_05babb19b552_9 e = .met ↔ fulfilled check_05babb19b552_9 e :=
  met_iff check_05babb19b552_9 e
example : tests check_05babb19b552_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十三条（节选）　房地产开发企业在销售房屋时，应当向购买人明示所售房屋的能源消耗指标、节能措施和保护要求、保温工程保修期等信息，在房屋买卖合同、质量保证书和使用说明书中载明，并对其真实性、准确性负责。
并列行为核对
-/
def check_bfb2189f743e_33 : Rule := ⟨"房地产开发企业在销售房屋时，", "向购买人明示所售房屋的能源消耗指标、节能措施和保护要求、保温工程保修期等信息，在房屋买卖合同、质量保证书和使用说明书中载明", .none, "对其真实性、准确性负责"⟩
theorem rule_bfb2189f743e_33 (e : Evidence) :
    review check_bfb2189f743e_33 e = .met ↔ fulfilled check_bfb2189f743e_33 e :=
  met_iff check_bfb2189f743e_33 e
example : tests check_bfb2189f743e_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十三条（节选）　实施有限自然资源开发利用、公共资源配置的行政许可，行政机关应当通过招标、拍卖、挂牌等公平竞争的方式作出决定，并在依法建立的统一交易平台实施。
并列行为核对
-/
def check_5c0b07f7e66c_23 : Rule := ⟨"实施有限自然资源开发利用、公共资源配置的行政许可，行政机关", "通过招标、拍卖、挂牌等公平竞争的方式作出决定", .none, "在依法建立的统一交易平台实施"⟩
theorem rule_5c0b07f7e66c_23 (e : Evidence) :
    review check_5c0b07f7e66c_23 e = .met ↔ fulfilled check_5c0b07f7e66c_23 e :=
  met_iff check_5c0b07f7e66c_23 e
example : tests check_5c0b07f7e66c_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第九条（节选）　县级以上司法行政部门应当分类建立并向社会公开调解组织和调解员名册，
并列公开核对
-/
def check_018ffe94b876_9 : Rule := ⟨"县级以上司法行政部门", "分类建立", .audience "向社会", "公开调解组织和调解员名册"⟩
theorem rule_018ffe94b876_9 (e : Evidence) :
    review check_018ffe94b876_9 e = .met ↔ fulfilled check_018ffe94b876_9 e :=
  met_iff check_018ffe94b876_9 e
example : tests check_018ffe94b876_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十六条（节选）　调解组织应当对调解协议的履行情况进行回访并记录在案，
并列行为核对
-/
def check_018ffe94b876_56 : Rule := ⟨"调解组织", "对调解协议的履行情况进行回访", .none, "记录在案"⟩
theorem rule_018ffe94b876_56 (e : Evidence) :
    review check_018ffe94b876_56 e = .met ↔ fulfilled check_018ffe94b876_56 e :=
  met_iff check_018ffe94b876_56 e
example : tests check_018ffe94b876_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十六条（节选）　省人民政府和边境所在地设区的市级、县级人民政府应当支持护边员队伍建设和管理，按照有关规定落实护边员补助政策，并保障必要生活设施，
并列行为核对
-/
def check_745591c921d2_26 : Rule := ⟨"省人民政府和边境所在地设区的市级、县级人民政府", "支持护边员队伍建设和管理，按照有关规定落实护边员补助政策", .none, "保障必要生活设施"⟩
theorem rule_745591c921d2_26 (e : Evidence) :
    review check_745591c921d2_26 e = .met ↔ fulfilled check_745591c921d2_26 e :=
  met_iff check_745591c921d2_26 e
example : tests check_745591c921d2_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十一条（节选）　因施工封闭半幅道路时，车辆需在对向车道通行的，道路施工单位应当划分双向车辆的通行路线范围，并设置标志和反光隔离设施。
并列行为核对
-/
def check_d3f68cd1e21b_51 : Rule := ⟨"因施工封闭半幅道路时，车辆需在对向车道通行的，道路施工单位", "划分双向车辆的通行路线范围", .none, "设置标志和反光隔离设施"⟩
theorem rule_d3f68cd1e21b_51 (e : Evidence) :
    review check_d3f68cd1e21b_51 e = .met ↔ fulfilled check_d3f68cd1e21b_51 e :=
  met_iff check_d3f68cd1e21b_51 e
example : tests check_d3f68cd1e21b_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十五条（节选）　城市道路两侧单位、居民区的机动车出入口，应当设置在交通流量相对较小的路段上，并设置让行的交通标志、标线、信号灯。
并列行为核对
-/
def check_d3f68cd1e21b_55 : Rule := ⟨"城市道路两侧单位、居民区的机动车出入口，", "设置在交通流量相对较小的路段上", .none, "设置让行的交通标志、标线、信号灯"⟩
theorem rule_d3f68cd1e21b_55 (e : Evidence) :
    review check_d3f68cd1e21b_55 e = .met ↔ fulfilled check_d3f68cd1e21b_55 e :=
  met_iff check_d3f68cd1e21b_55 e
example : tests check_d3f68cd1e21b_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十六条（节选）　公共汽（电）车、班线客运新增、变更、暂停、终止线路运营，变更站点、站名的，道路运输管理机构应当提前三十日征求社会公众意见，进行科学论证，并将意见采纳情况向社会公告。
并列行为核对
-/
def check_12453068b92d_16 : Rule := ⟨"公共汽（电）车、班线客运新增、变更、暂停、终止线路运营，变更站点、站名的，道路运输管理机构", "提前三十日征求社会公众意见，进行科学论证", .none, "将意见采纳情况向社会公告"⟩
theorem rule_12453068b92d_16 (e : Evidence) :
    review check_12453068b92d_16 e = .met ↔ fulfilled check_12453068b92d_16 e :=
  met_iff check_12453068b92d_16 e
example : tests check_12453068b92d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四十四条（节选）　机动车维修经营者应当按照有关技术规范维修车辆，建立并执行机动车维修质量保证期制度；
并列行为核对
-/
def check_12453068b92d_44 : Rule := ⟨"机动车维修经营者", "按照有关技术规范维修车辆，建立", .none, "执行机动车维修质量保证期制度"⟩
theorem rule_12453068b92d_44 (e : Evidence) :
    review check_12453068b92d_44 e = .met ↔ fulfilled check_12453068b92d_44 e :=
  met_iff check_12453068b92d_44 e
example : tests check_12453068b92d_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第六十七条（节选）　对举报投诉应当按照职责依法开展调查和处理，在三十日内作出处理决定并向举报人反馈。
并列行为核对
-/
def check_12453068b92d_67 : Rule := ⟨"对举报投诉", "按照职责依法开展调查和处理，在三十日内作出处理决定", .none, "向举报人反馈"⟩
theorem rule_12453068b92d_67 (e : Evidence) :
    review check_12453068b92d_67 e = .met ↔ fulfilled check_12453068b92d_67 e :=
  met_iff check_12453068b92d_67 e
example : tests check_12453068b92d_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第六十九条（节选）　县级以上人民政府及其交通运输主管部门，在做出影响公众和道路运输经营者重大利益的决策之前，应当开展听证和社会风险评估，并完善各类应急预案。
并列行为核对
-/
def check_12453068b92d_69 : Rule := ⟨"县级以上人民政府及其交通运输主管部门，在做出影响公众和道路运输经营者重大利益的决策之前，", "开展听证和社会风险评估", .none, "完善各类应急预案"⟩
theorem rule_12453068b92d_69 (e : Evidence) :
    review check_12453068b92d_69 e = .met ↔ fulfilled check_12453068b92d_69 e :=
  met_iff check_12453068b92d_69 e
example : tests check_12453068b92d_69 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十六条（节选）　地震灾害紧急救援队伍应当由专业搜救、医疗救护、工程技术和后勤保障等人员组成，并配备相应的装备和器材。
并列行为核对
-/
def check_8120980145dc_36 : Rule := ⟨"地震灾害紧急救援队伍", "由专业搜救、医疗救护、工程技术和后勤保障等人员组成", .none, "配备相应的装备和器材"⟩
theorem rule_8120980145dc_36 (e : Evidence) :
    review check_8120980145dc_36 e = .met ↔ fulfilled check_8120980145dc_36 e :=
  met_iff check_8120980145dc_36 e
example : tests check_8120980145dc_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十一条（节选）　人力资源和社会保障行政部门对用人单位报送的集体合同应当进行审查并出具审查意见书。
并列行为核对
-/
def check_13379cd1c1cf_41 : Rule := ⟨"人力资源和社会保障行政部门对用人单位报送的集体合同", "进行审查", .none, "出具审查意见书"⟩
theorem rule_13379cd1c1cf_41 (e : Evidence) :
    review check_13379cd1c1cf_41 e = .met ↔ fulfilled check_13379cd1c1cf_41 e :=
  met_iff check_13379cd1c1cf_41 e
example : tests check_13379cd1c1cf_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十九条（节选）　县级以上人民代表大会常务委员会在听取和审议本级人民政府关于审计查出问题整改情况的报告前，预算审查监督工作机构应当组织开展对审计查出突出问题整改情况的跟踪调研，提出跟踪调研报告，并在人民代表大会常务委员会会议期间印发人民代表大会常务委员会组成人员。
并列行为核对
-/
def check_8cc466d56f62_49 : Rule := ⟨"县级以上人民代表大会常务委员会在听取和审议本级人民政府关于审计查出问题整改情况的报告前，预算审查监督工作机构", "组织开展对审计查出突出问题整改情况的跟踪调研，提出跟踪调研报告", .none, "在人民代表大会常务委员会会议期间印发人民代表大会常务委员会组成人员"⟩
theorem rule_8cc466d56f62_49 (e : Evidence) :
    review check_8cc466d56f62_49 e = .met ↔ fulfilled check_8cc466d56f62_49 e :=
  met_iff check_8cc466d56f62_49 e
example : tests check_8cc466d56f62_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第二十八条（节选）　委托生产属于生产许可管理范畴的食品相关产品的，应当委托具有相应生产许可资质的生产者生产，并对其生产行为进行监督，
并列行为核对
-/
def check_0060519ef94d_28 : Rule := ⟨"委托生产属于生产许可管理范畴的食品相关产品的，", "委托具有相应生产许可资质的生产者生产", .none, "对其生产行为进行监督"⟩
theorem rule_0060519ef94d_28 (e : Evidence) :
    review check_0060519ef94d_28 e = .met ↔ fulfilled check_0060519ef94d_28 e :=
  met_iff check_0060519ef94d_28 e
example : tests check_0060519ef94d_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三十七条（节选）　食品、食品添加剂生产经营者对初次交易的食品供货者，应当查验其营业执照和生产经营许可证，并保存营业执照和许可证复印件，
并列行为核对
-/
def check_0060519ef94d_37 : Rule := ⟨"食品、食品添加剂生产经营者对初次交易的食品供货者，", "查验其营业执照和生产经营许可证", .none, "保存营业执照和许可证复印件"⟩
theorem rule_0060519ef94d_37 (e : Evidence) :
    review check_0060519ef94d_37 e = .met ↔ fulfilled check_0060519ef94d_37 e :=
  met_iff check_0060519ef94d_37 e
example : tests check_0060519ef94d_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第七条（节选）　北大荒集团及国有农场应当对其经营管理范围内的黑土地加强保护，充分发挥示范作用，并依法接受监督检查。
并列依据核对
-/
def check_66727f392d76_7 : Rule := ⟨"北大荒集团及国有农场", "对其经营管理范围内的黑土地加强保护，充分发挥示范作用", .legalBasis "依法", "接受监督检查"⟩
theorem rule_66727f392d76_7 (e : Evidence) :
    review check_66727f392d76_7 e = .met ↔ fulfilled check_66727f392d76_7 e :=
  met_iff check_66727f392d76_7 e
example : tests check_66727f392d76_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
