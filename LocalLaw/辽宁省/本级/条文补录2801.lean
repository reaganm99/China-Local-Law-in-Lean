import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十二条（节选）　自贸试验区应当支持企业拓展融资租赁经营范围、融资渠道，
支持职责核对
-/
def check_717d784f77f3_32 : Rule := ⟨"自贸试验区", .assistance, "支持", "企业拓展融资租赁经营范围、融资渠道"⟩
theorem rule_717d784f77f3_32 (e : Evidence) :
    review check_717d784f77f3_32 e = .met ↔ fulfilled check_717d784f77f3_32 e :=
  met_iff check_717d784f77f3_32 e
example : tests check_717d784f77f3_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十三条（节选）　自贸试验区应当配合国家有关部门实施外商投资国家安全审查，
配合职责核对
-/
def check_717d784f77f3_53 : Rule := ⟨"自贸试验区", .assistance, "配合", "国家有关部门实施外商投资国家安全审查"⟩
theorem rule_717d784f77f3_53 (e : Evidence) :
    review check_717d784f77f3_53 e = .met ↔ fulfilled check_717d784f77f3_53 e :=
  met_iff check_717d784f77f3_53 e
example : tests check_717d784f77f3_53 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十五条（节选）　自贸试验区应当加强知识产权保护工作，
加强工作力度核对
-/
def check_717d784f77f3_55 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护工作"⟩
theorem rule_717d784f77f3_55 (e : Evidence) :
    review check_717d784f77f3_55 e = .met ↔ fulfilled check_717d784f77f3_55 e :=
  met_iff check_717d784f77f3_55 e
example : tests check_717d784f77f3_55 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第六条（节选）　专利管理、科学技术、教育、文化、新闻出版广电等部门以及社会团体、教育和科研机构、新闻媒体，应当加强专利法律、法规的宣传，
加强工作力度核对
-/
def check_c68baed0e66b_6 : Rule := ⟨"专利管理、科学技术、教育、文化、新闻出版广电等部门以及社会团体、教育和科研机构、新闻媒体，", .strengthen, "加强", "专利法律、法规的宣传"⟩
theorem rule_c68baed0e66b_6 (e : Evidence) :
    review check_c68baed0e66b_6 e = .met ↔ fulfilled check_c68baed0e66b_6 e :=
  met_iff check_c68baed0e66b_6 e
example : tests check_c68baed0e66b_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第五条（节选）　工程沿线市、县（含县级市、区，下同）人民政府应当加强本行政区域内的工程保护、配套设施建设和执法保障等相关工作。
加强工作力度核对
-/
def check_16a55e2d1ea0_5 : Rule := ⟨"工程沿线市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "本行政区域内的工程保护、配套设施建设和执法保障等相关工作"⟩
theorem rule_16a55e2d1ea0_5 (e : Evidence) :
    review check_16a55e2d1ea0_5 e = .met ↔ fulfilled check_16a55e2d1ea0_5 e :=
  met_iff check_16a55e2d1ea0_5 e
example : tests check_16a55e2d1ea0_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第十一条（节选）　各级人民政府应当推进主要农作物生产全程机械化，
推进职责核对
-/
def check_eb0bbe4c8b6d_11 : Rule := ⟨"各级人民政府", .promotion, "推进", "主要农作物生产全程机械化"⟩
theorem rule_eb0bbe4c8b6d_11 (e : Evidence) :
    review check_eb0bbe4c8b6d_11 e = .met ↔ fulfilled check_eb0bbe4c8b6d_11 e :=
  met_iff check_eb0bbe4c8b6d_11 e
example : tests check_eb0bbe4c8b6d_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十六条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_98337048664b_16 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_98337048664b_16 (e : Evidence) :
    review check_98337048664b_16 e = .met ↔ fulfilled check_98337048664b_16 e :=
  met_iff check_98337048664b_16 e
example : tests check_98337048664b_16 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_98337048664b_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_98337048664b_35 (e : Evidence) :
    review check_98337048664b_35 e = .met ↔ fulfilled check_98337048664b_35 e :=
  met_iff check_98337048664b_35 e
example : tests check_98337048664b_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十二条（节选）　涉及行政管理的地方性法规草案，应当征求利益相关方的意见；
征求职责核对
-/
def check_98337048664b_82 : Rule := ⟨"涉及行政管理的地方性法规草案，", .procedure, "征求", "利益相关方的意见"⟩
theorem rule_98337048664b_82 (e : Evidence) :
    review check_98337048664b_82 e = .met ↔ fulfilled check_98337048664b_82 e :=
  met_iff check_98337048664b_82 e
example : tests check_98337048664b_82 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第五条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对价格监督检查工作的领导。
加强工作力度核对
-/
def check_74eb9f6ab263_5 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对价格监督检查工作的领导"⟩
theorem rule_74eb9f6ab263_5 (e : Evidence) :
    review check_74eb9f6ab263_5 e = .met ↔ fulfilled check_74eb9f6ab263_5 e :=
  met_iff check_74eb9f6ab263_5 e
example : tests check_74eb9f6ab263_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第六条（节选）　地方总工会、产业工会应当指导和帮助企业工会和职工依法开展企业民主管理活动，
指导帮助职责核对
-/
def check_4b53a8c74d37_6 : Rule := ⟨"地方总工会、产业工会", .combined, "指导和帮助", "企业工会和职工依法开展企业民主管理活动"⟩
theorem rule_4b53a8c74d37_6 (e : Evidence) :
    review check_4b53a8c74d37_6 e = .met ↔ fulfilled check_4b53a8c74d37_6 e :=
  met_iff check_4b53a8c74d37_6 e
example : tests check_4b53a8c74d37_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第七条（节选）　广播电台、电视台、报刊和互联网站等媒体应当加强对全民健身活动的宣传，
加强工作力度核对
-/
def check_8524f5f043c9_7 : Rule := ⟨"广播电台、电视台、报刊和互联网站等媒体", .strengthen, "加强", "对全民健身活动的宣传"⟩
theorem rule_8524f5f043c9_7 (e : Evidence) :
    review check_8524f5f043c9_7 e = .met ↔ fulfilled check_8524f5f043c9_7 e :=
  met_iff check_8524f5f043c9_7 e
example : tests check_8524f5f043c9_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强辅警管理工作的组织领导，
加强工作力度核对
-/
def check_5a79a9060513_4 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "辅警管理工作的组织领导"⟩
theorem rule_5a79a9060513_4 (e : Evidence) :
    review check_5a79a9060513_4 e = .met ↔ fulfilled check_5a79a9060513_4 e :=
  met_iff check_5a79a9060513_4 e
example : tests check_5a79a9060513_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十二条（节选）　乡（镇）人民政府和村民委员会应当配合公路管理机构做好路政管理工作。
配合职责核对
-/
def check_fd7c93069473_22 : Rule := ⟨"乡（镇）人民政府和村民委员会", .assistance, "配合", "公路管理机构做好路政管理工作"⟩
theorem rule_fd7c93069473_22 (e : Evidence) :
    review check_fd7c93069473_22 e = .met ↔ fulfilled check_fd7c93069473_22 e :=
  met_iff check_fd7c93069473_22 e
example : tests check_fd7c93069473_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强养老服务公益宣传，
加强工作力度核对
-/
def check_a83ad8cdf931_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "养老服务公益宣传"⟩
theorem rule_a83ad8cdf931_7 (e : Evidence) :
    review check_a83ad8cdf931_7 e = .met ↔ fulfilled check_a83ad8cdf931_7 e :=
  met_iff check_a83ad8cdf931_7 e
example : tests check_a83ad8cdf931_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十七条（节选）　省、市、县人民政府及其有关部门应当推进医院、公园、商场、体育馆等公共场所以及城乡道路、公共交通设施、居住建筑、居住区的无障碍建设和适老化改造，
推进职责核对
-/
def check_a83ad8cdf931_17 : Rule := ⟨"省、市、县人民政府及其有关部门", .promotion, "推进", "医院、公园、商场、体育馆等公共场所以及城乡道路、公共交通设施、居住建筑、居住区的无障碍建设和适老化改造"⟩
theorem rule_a83ad8cdf931_17 (e : Evidence) :
    review check_a83ad8cdf931_17 e = .met ↔ fulfilled check_a83ad8cdf931_17 e :=
  met_iff check_a83ad8cdf931_17 e
example : tests check_a83ad8cdf931_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十一条（节选）　卫生健康、民政等部门应当支持医疗卫生机构按照规定设立养老机构、建设养老服务设施，
支持职责核对
-/
def check_a83ad8cdf931_41 : Rule := ⟨"卫生健康、民政等部门", .assistance, "支持", "医疗卫生机构按照规定设立养老机构、建设养老服务设施"⟩
theorem rule_a83ad8cdf931_41 (e : Evidence) :
    review check_a83ad8cdf931_41 e = .met ↔ fulfilled check_a83ad8cdf931_41 e :=
  met_iff check_a83ad8cdf931_41 e
example : tests check_a83ad8cdf931_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十二条（节选）　卫生健康、民政、医疗保障等部门应当推动养老机构与医疗卫生机构开展签约合作，
推动职责核对
-/
def check_a83ad8cdf931_42 : Rule := ⟨"卫生健康、民政、医疗保障等部门", .promotion, "推动", "养老机构与医疗卫生机构开展签约合作"⟩
theorem rule_a83ad8cdf931_42 (e : Evidence) :
    review check_a83ad8cdf931_42 e = .met ↔ fulfilled check_a83ad8cdf931_42 e :=
  met_iff check_a83ad8cdf931_42 e
example : tests check_a83ad8cdf931_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十八条（节选）　省、市、县人民政府应当统筹整合养老服务信息资源，
统筹职责核对
-/
def check_a83ad8cdf931_68 : Rule := ⟨"省、市、县人民政府", .coordination, "统筹", "整合养老服务信息资源"⟩
theorem rule_a83ad8cdf931_68 (e : Evidence) :
    review check_a83ad8cdf931_68 e = .met ↔ fulfilled check_a83ad8cdf931_68 e :=
  met_iff check_a83ad8cdf931_68 e
example : tests check_a83ad8cdf931_68 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第七条（节选）　其他有关行政管理部门应当协助做好农业承包合同的监督、检查和管理工作。
协助职责核对
-/
def check_77494c24e603_7 : Rule := ⟨"其他有关行政管理部门", .assistance, "协助", "做好农业承包合同的监督、检查和管理工作"⟩
theorem rule_77494c24e603_7 (e : Evidence) :
    review check_77494c24e603_7 e = .met ↔ fulfilled check_77494c24e603_7 e :=
  met_iff check_77494c24e603_7 e
example : tests check_77494c24e603_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第十三条（节选）　街道人大工委应当加强制度建设，
加强工作力度核对
-/
def check_d6cbd0c27456_13 : Rule := ⟨"街道人大工委", .strengthen, "加强", "制度建设"⟩
theorem rule_d6cbd0c27456_13 (e : Evidence) :
    review check_d6cbd0c27456_13 e = .met ↔ fulfilled check_d6cbd0c27456_13 e :=
  met_iff check_d6cbd0c27456_13 e
example : tests check_d6cbd0c27456_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第六条（节选）　省、市人民政府应当统筹规划司法鉴定行业发展，
统筹职责核对
-/
def check_bd4bf52e716e_6 : Rule := ⟨"省、市人民政府", .coordination, "统筹", "规划司法鉴定行业发展"⟩
theorem rule_bd4bf52e716e_6 (e : Evidence) :
    review check_bd4bf52e716e_6 e = .met ↔ fulfilled check_bd4bf52e716e_6 e :=
  met_iff check_bd4bf52e716e_6 e
example : tests check_bd4bf52e716e_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十条（节选）　市、县人民政府应当推动农村生活垃圾处置设施建设，
推动职责核对
-/
def check_4ccffeecb6d9_30 : Rule := ⟨"市、县人民政府", .promotion, "推动", "农村生活垃圾处置设施建设"⟩
theorem rule_4ccffeecb6d9_30 (e : Evidence) :
    review check_4ccffeecb6d9_30 e = .met ↔ fulfilled check_4ccffeecb6d9_30 e :=
  met_iff check_4ccffeecb6d9_30 e
example : tests check_4ccffeecb6d9_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十九条（节选）　省、市人民政府应当推进城市信息模型（CIM）基础平台建设，
推进职责核对
-/
def check_5989b6e871b5_19 : Rule := ⟨"省、市人民政府", .promotion, "推进", "城市信息模型（CIM）基础平台建设"⟩
theorem rule_5989b6e871b5_19 (e : Evidence) :
    review check_5989b6e871b5_19 e = .met ↔ fulfilled check_5989b6e871b5_19 e :=
  met_iff check_5989b6e871b5_19 e
example : tests check_5989b6e871b5_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第二十一条（节选）　省、市、县人民政府应当组织全省工业企业，
组织职责核对
-/
def check_7cf02a14d973_21 : Rule := ⟨"省、市、县人民政府", .coordination, "组织", "全省工业企业"⟩
theorem rule_7cf02a14d973_21 (e : Evidence) :
    review check_7cf02a14d973_21 e = .met ↔ fulfilled check_7cf02a14d973_21 e :=
  met_iff check_7cf02a14d973_21 e
example : tests check_7cf02a14d973_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第二十六条（节选）　产业聚集区应当统筹网络基础设施建设，
统筹职责核对
-/
def check_7cf02a14d973_26 : Rule := ⟨"产业聚集区", .coordination, "统筹", "网络基础设施建设"⟩
theorem rule_7cf02a14d973_26 (e : Evidence) :
    review check_7cf02a14d973_26 e = .met ↔ fulfilled check_7cf02a14d973_26 e :=
  met_iff check_7cf02a14d973_26 e
example : tests check_7cf02a14d973_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十三条（节选）　省大数据主管部门应当统筹建设全省公共数据灾备体系；
统筹职责核对
-/
def check_7cf02a14d973_43 : Rule := ⟨"省大数据主管部门", .coordination, "统筹", "建设全省公共数据灾备体系"⟩
theorem rule_7cf02a14d973_43 (e : Evidence) :
    review check_7cf02a14d973_43 e = .met ↔ fulfilled check_7cf02a14d973_43 e :=
  met_iff check_7cf02a14d973_43 e
example : tests check_7cf02a14d973_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十一条（节选）　不能满足儿童入园需求的区域，市、县人民政府应当统筹中小学闲置校舍和其他富余公共资源，
统筹职责核对
-/
def check_c9f258317277_11 : Rule := ⟨"不能满足儿童入园需求的区域，市、县人民政府", .coordination, "统筹", "中小学闲置校舍和其他富余公共资源"⟩
theorem rule_c9f258317277_11 (e : Evidence) :
    review check_c9f258317277_11 e = .met ↔ fulfilled check_c9f258317277_11 e :=
  met_iff check_c9f258317277_11 e
example : tests check_c9f258317277_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十一条（节选）　省、市、县人民政府应当组织有关部门制定本行政区域内生产安全事故应急救援预案，
组织职责核对
-/
def check_bc112a34703f_51 : Rule := ⟨"省、市、县人民政府", .coordination, "组织", "有关部门制定本行政区域内生产安全事故应急救援预案"⟩
theorem rule_bc112a34703f_51 (e : Evidence) :
    review check_bc112a34703f_51 e = .met ↔ fulfilled check_bc112a34703f_51 e :=
  met_iff check_bc112a34703f_51 e
example : tests check_bc112a34703f_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十七条（节选）　县级以上的地方各级人民代表大会代表应当参加本级人民代表大会常务委员会组织的履职学习培训。
参加职责核对
-/
def check_fb49ccef8641_27 : Rule := ⟨"县级以上的地方各级人民代表大会代表", .procedure, "参加", "本级人民代表大会常务委员会组织的履职学习培训"⟩
theorem rule_fb49ccef8641_27 (e : Evidence) :
    review check_fb49ccef8641_27 e = .met ↔ fulfilled check_fb49ccef8641_27 e :=
  met_iff check_fb49ccef8641_27 e
example : tests check_fb49ccef8641_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第四条（节选）　省、设区的市（以下简称市）、县（含县级市、区，下同）人民政府应当加强对农民专业合作社工作的领导，
加强工作力度核对
-/
def check_7ce4974ab7a9_4 : Rule := ⟨"省、设区的市（以下简称市）、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对农民专业合作社工作的领导"⟩
theorem rule_7ce4974ab7a9_4 (e : Evidence) :
    review check_7ce4974ab7a9_4 e = .met ↔ fulfilled check_7ce4974ab7a9_4 e :=
  met_iff check_7ce4974ab7a9_4 e
example : tests check_7ce4974ab7a9_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第八条（节选）　市场监督管理等政府有关部门应当支持在个体工商户用工集中的场所组建工会组织。
支持职责核对
-/
def check_d70e081f13f4_8 : Rule := ⟨"市场监督管理等政府有关部门", .assistance, "支持", "在个体工商户用工集中的场所组建工会组织"⟩
theorem rule_d70e081f13f4_8 (e : Evidence) :
    review check_d70e081f13f4_8 e = .met ↔ fulfilled check_d70e081f13f4_8 e :=
  met_iff check_d70e081f13f4_8 e
example : tests check_d70e081f13f4_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十六条（节选）　国有企业、集体企业及其控股企业工会应当组织职工积极参与厂务公开活动，
组织职责核对
-/
def check_d70e081f13f4_16 : Rule := ⟨"国有企业、集体企业及其控股企业工会", .coordination, "组织", "职工积极参与厂务公开活动"⟩
theorem rule_d70e081f13f4_16 (e : Evidence) :
    review check_d70e081f13f4_16 e = .met ↔ fulfilled check_d70e081f13f4_16 e :=
  met_iff check_d70e081f13f4_16 e
example : tests check_d70e081f13f4_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十二条（节选）　用人单位与工会在平等协商签订集体合同过程中发生争议，协商解决不成的，人力资源社会保障行政部门应当会同同级工会协调处理。
会同职责核对
-/
def check_d70e081f13f4_22 : Rule := ⟨"用人单位与工会在平等协商签订集体合同过程中发生争议，协商解决不成的，人力资源社会保障行政部门", .coordination, "会同", "同级工会协调处理"⟩
theorem rule_d70e081f13f4_22 (e : Evidence) :
    review check_d70e081f13f4_22 e = .met ↔ fulfilled check_d70e081f13f4_22 e :=
  met_iff check_d70e081f13f4_22 e
example : tests check_d70e081f13f4_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十三条（节选）　企业工会应当支持企业的生产、经营活动，
支持职责核对
-/
def check_d70e081f13f4_23 : Rule := ⟨"企业工会", .assistance, "支持", "企业的生产、经营活动"⟩
theorem rule_d70e081f13f4_23 (e : Evidence) :
    review check_d70e081f13f4_23 e = .met ↔ fulfilled check_d70e081f13f4_23 e :=
  met_iff check_d70e081f13f4_23 e
example : tests check_d70e081f13f4_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第五条（节选）　省、市、县人民政府应当组织有关部门建立健全以社区为基础、以一级预防为重点的三级残疾预防体系，
组织职责核对
-/
def check_2bc7a145b9b5_5 : Rule := ⟨"省、市、县人民政府", .coordination, "组织", "有关部门建立健全以社区为基础、以一级预防为重点的三级残疾预防体系"⟩
theorem rule_2bc7a145b9b5_5 (e : Evidence) :
    review check_2bc7a145b9b5_5 e = .met ↔ fulfilled check_2bc7a145b9b5_5 e :=
  met_iff check_2bc7a145b9b5_5 e
example : tests check_2bc7a145b9b5_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十六条（节选）　省、市的文化、财政等有关部门应当加大资金投入，
加强工作力度核对
-/
def check_4d8ffbd0de34_26 : Rule := ⟨"省、市的文化、财政等有关部门", .strengthen, "加大", "资金投入"⟩
theorem rule_4d8ffbd0de34_26 (e : Evidence) :
    review check_4d8ffbd0de34_26 e = .met ↔ fulfilled check_4d8ffbd0de34_26 e :=
  met_iff check_4d8ffbd0de34_26 e
example : tests check_4d8ffbd0de34_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十四条（节选）　各级人民政府应当组织水行政主管部门和有关部门加固堤防和水库，
组织职责核对
-/
def check_74cae7631d21_14 : Rule := ⟨"各级人民政府", .coordination, "组织", "水行政主管部门和有关部门加固堤防和水库"⟩
theorem rule_74cae7631d21_14 (e : Evidence) :
    review check_74cae7631d21_14 e = .met ↔ fulfilled check_74cae7631d21_14 e :=
  met_iff check_74cae7631d21_14 e
example : tests check_74cae7631d21_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第八条（节选）　建设、勘察设计、施工、建设监理、建设工程质量检测、建筑材料、构配件生产及设备供应等单位，必须加强质量管理，
加强工作力度核对
-/
def check_9b8b0c46fd08_8 : Rule := ⟨"建设、勘察设计、施工、建设监理、建设工程质量检测、建筑材料、构配件生产及设备供应等单位，", .strengthen, "加强", "质量管理"⟩
theorem rule_9b8b0c46fd08_8 (e : Evidence) :
    review check_9b8b0c46fd08_8 e = .met ↔ fulfilled check_9b8b0c46fd08_8 e :=
  met_iff check_9b8b0c46fd08_8 e
example : tests check_9b8b0c46fd08_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十四条（节选）　省、市、县人民政府应当支持旅游院校和旅游专业建设，
支持职责核对
-/
def check_590508e1bd80_14 : Rule := ⟨"省、市、县人民政府", .assistance, "支持", "旅游院校和旅游专业建设"⟩
theorem rule_590508e1bd80_14 (e : Evidence) :
    review check_590508e1bd80_14 e = .met ↔ fulfilled check_590508e1bd80_14 e :=
  met_iff check_590508e1bd80_14 e
example : tests check_590508e1bd80_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三十四条（节选）　省、市、县人民政府应当组织建立和完善旅游食品安全、车辆、消防、卫生、设备设施等旅游安全综合监管及救援保障体系。
组织职责核对
-/
def check_590508e1bd80_34 : Rule := ⟨"省、市、县人民政府", .coordination, "组织", "建立和完善旅游食品安全、车辆、消防、卫生、设备设施等旅游安全综合监管及救援保障体系"⟩
theorem rule_590508e1bd80_34 (e : Evidence) :
    review check_590508e1bd80_34 e = .met ↔ fulfilled check_590508e1bd80_34 e :=
  met_iff check_590508e1bd80_34 e
example : tests check_590508e1bd80_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十一条（节选）　省、市、县档案主管部门，档案馆和机关、团体、企业事业单位以及其他组织应当加强高素质、专业化档案人才培养和队伍建设，
加强工作力度核对
-/
def check_d721387f8041_11 : Rule := ⟨"省、市、县档案主管部门，档案馆和机关、团体、企业事业单位以及其他组织", .strengthen, "加强", "高素质、专业化档案人才培养和队伍建设"⟩
theorem rule_d721387f8041_11 (e : Evidence) :
    review check_d721387f8041_11 e = .met ↔ fulfilled check_d721387f8041_11 e :=
  met_iff check_d721387f8041_11 e
example : tests check_d721387f8041_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十五条（节选）　省、市、县档案主管部门应当会同相关主管部门、档案馆建立健全重大活动和突发事件档案的收集、整理、保护和利用工作机制。
会同职责核对
-/
def check_d721387f8041_15 : Rule := ⟨"省、市、县档案主管部门", .coordination, "会同", "相关主管部门、档案馆建立健全重大活动和突发事件档案的收集、整理、保护和利用工作机制"⟩
theorem rule_d721387f8041_15 (e : Evidence) :
    review check_d721387f8041_15 e = .met ↔ fulfilled check_d721387f8041_15 e :=
  met_iff check_d721387f8041_15 e
example : tests check_d721387f8041_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对气象灾害防御工作的组织领导，
加强工作力度核对
-/
def check_bb2b6795256d_4 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对气象灾害防御工作的组织领导"⟩
theorem rule_bb2b6795256d_4 (e : Evidence) :
    review check_bb2b6795256d_4 e = .met ↔ fulfilled check_bb2b6795256d_4 e :=
  met_iff check_bb2b6795256d_4 e
example : tests check_bb2b6795256d_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对水利工程建设、运行、管理和保护工作的领导，
加强工作力度核对
-/
def check_9e757a629462_3 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对水利工程建设、运行、管理和保护工作的领导"⟩
theorem rule_9e757a629462_3 (e : Evidence) :
    review check_9e757a629462_3 e = .met ↔ fulfilled check_9e757a629462_3 e :=
  met_iff check_9e757a629462_3 e
example : tests check_9e757a629462_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对水土保持工作的统一领导，
加强工作力度核对
-/
def check_f7223c0aa50d_4 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对水土保持工作的统一领导"⟩
theorem rule_f7223c0aa50d_4 (e : Evidence) :
    review check_f7223c0aa50d_4 e = .met ↔ fulfilled check_f7223c0aa50d_4 e :=
  met_iff check_f7223c0aa50d_4 e
example : tests check_f7223c0aa50d_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十六条（节选）　省、市、县人民政府应当组织水文、气象等部门建立健全洪水、旱情灾害监测系统和预警预报系统。
组织职责核对
-/
def check_5448d1d67fce_16 : Rule := ⟨"省、市、县人民政府", .coordination, "组织", "水文、气象等部门建立健全洪水、旱情灾害监测系统和预警预报系统"⟩
theorem rule_5448d1d67fce_16 (e : Evidence) :
    review check_5448d1d67fce_16 e = .met ↔ fulfilled check_5448d1d67fce_16 e :=
  met_iff check_5448d1d67fce_16 e
example : tests check_5448d1d67fce_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对河道管理工作的领导，
加强工作力度核对
-/
def check_5f86fcfe0080_3 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对河道管理工作的领导"⟩
theorem rule_5f86fcfe0080_3 (e : Evidence) :
    review check_5f86fcfe0080_3 e = .met ↔ fulfilled check_5f86fcfe0080_3 e :=
  met_iff check_5f86fcfe0080_3 e
example : tests check_5f86fcfe0080_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第五条（节选）　省、市、县人民政府及其有关部门应当鼓励测绘地理信息科学技术的创新和进步，
鼓励职责核对
-/
def check_fa85c2912a87_5 : Rule := ⟨"省、市、县人民政府及其有关部门", .promotion, "鼓励", "测绘地理信息科学技术的创新和进步"⟩
theorem rule_fa85c2912a87_5 (e : Evidence) :
    review check_fa85c2912a87_5 e = .met ↔ fulfilled check_fa85c2912a87_5 e :=
  met_iff check_fa85c2912a87_5 e
example : tests check_fa85c2912a87_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第三条（节选）　省、沿海地区市、县（含县级市、区，下同）人民政府应当加强对海洋渔业船舶安全工作的领导，
加强工作力度核对
-/
def check_5b40b9fb44f8_3 : Rule := ⟨"省、沿海地区市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对海洋渔业船舶安全工作的领导"⟩
theorem rule_5b40b9fb44f8_3 (e : Evidence) :
    review check_5b40b9fb44f8_3 e = .met ↔ fulfilled check_5b40b9fb44f8_3 e :=
  met_iff check_5b40b9fb44f8_3 e
example : tests check_5b40b9fb44f8_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第四条（节选）　省、产煤地区市、县（含县级市、区，下同）人民政府应当加强煤矿安全管理工作，
加强工作力度核对
-/
def check_80cae21d12f7_4 : Rule := ⟨"省、产煤地区市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "煤矿安全管理工作"⟩
theorem rule_80cae21d12f7_4 (e : Evidence) :
    review check_80cae21d12f7_4 e = .met ↔ fulfilled check_80cae21d12f7_4 e :=
  met_iff check_80cae21d12f7_4 e
example : tests check_80cae21d12f7_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十一条（节选）　在城市应当加强卫生基础设施建设，
加强工作力度核对
-/
def check_e67428e3329d_11 : Rule := ⟨"在城市", .strengthen, "加强", "卫生基础设施建设"⟩
theorem rule_e67428e3329d_11 (e : Evidence) :
    review check_e67428e3329d_11 e = .met ↔ fulfilled check_e67428e3329d_11 e :=
  met_iff check_e67428e3329d_11 e
example : tests check_e67428e3329d_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第十五条（节选）　省、朝阳市和牛河梁遗址所在地县级人民政府应当支持牛河梁国家考古遗址公园建设，
支持职责核对
-/
def check_0d324779ffc9_15 : Rule := ⟨"省、朝阳市和牛河梁遗址所在地县级人民政府", .assistance, "支持", "牛河梁国家考古遗址公园建设"⟩
theorem rule_0d324779ffc9_15 (e : Evidence) :
    review check_0d324779ffc9_15 e = .met ↔ fulfilled check_0d324779ffc9_15 e :=
  met_iff check_0d324779ffc9_15 e
example : tests check_0d324779ffc9_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三十六条（节选）　省市场监督管理部门应当督促电梯安全管理服务平台的运行管理机构建立完善运行管理规则，
督促职责核对
-/
def check_e5f1bc90fe6c_36 : Rule := ⟨"省市场监督管理部门", .procedure, "督促", "电梯安全管理服务平台的运行管理机构建立完善运行管理规则"⟩
theorem rule_e5f1bc90fe6c_36 (e : Evidence) :
    review check_e5f1bc90fe6c_36 e = .met ↔ fulfilled check_e5f1bc90fe6c_36 e :=
  met_iff check_e5f1bc90fe6c_36 e
example : tests check_e5f1bc90fe6c_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第五条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对知识产权保护工作的领导，
加强工作力度核对
-/
def check_250f920bf3a6_5 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对知识产权保护工作的领导"⟩
theorem rule_250f920bf3a6_5 (e : Evidence) :
    review check_250f920bf3a6_5 e = .met ↔ fulfilled check_250f920bf3a6_5 e :=
  met_iff check_250f920bf3a6_5 e
example : tests check_250f920bf3a6_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十一条（节选）　人民法院应当推进知识产权司法鉴定规范化建设，
推进职责核对
-/
def check_250f920bf3a6_21 : Rule := ⟨"人民法院", .promotion, "推进", "知识产权司法鉴定规范化建设"⟩
theorem rule_250f920bf3a6_21 (e : Evidence) :
    review check_250f920bf3a6_21 e = .met ↔ fulfilled check_250f920bf3a6_21 e :=
  met_iff check_250f920bf3a6_21 e
example : tests check_250f920bf3a6_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十九条（节选）　展会主办方应当加强对参展方有关知识产权的保护和参展项目知识产权状况的审查。
加强工作力度核对
-/
def check_250f920bf3a6_29 : Rule := ⟨"展会主办方", .strengthen, "加强", "对参展方有关知识产权的保护和参展项目知识产权状况的审查"⟩
theorem rule_250f920bf3a6_29 (e : Evidence) :
    review check_250f920bf3a6_29 e = .met ↔ fulfilled check_250f920bf3a6_29 e :=
  met_iff check_250f920bf3a6_29 e
example : tests check_250f920bf3a6_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三条（节选）　矿产资源属于国家所有，各级人民政府应当加强对本行政区域内矿产资源的保护工作。
加强工作力度核对
-/
def check_4d35f96b8c0c_3 : Rule := ⟨"矿产资源属于国家所有，各级人民政府", .strengthen, "加强", "对本行政区域内矿产资源的保护工作"⟩
theorem rule_4d35f96b8c0c_3 (e : Evidence) :
    review check_4d35f96b8c0c_3 e = .met ↔ fulfilled check_4d35f96b8c0c_3 e :=
  met_iff check_4d35f96b8c0c_3 e
example : tests check_4d35f96b8c0c_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第八条（节选）　勘查、开采矿产资源应当加强地质和矿山环境保护，
加强工作力度核对
-/
def check_4d35f96b8c0c_8 : Rule := ⟨"勘查、开采矿产资源", .strengthen, "加强", "地质和矿山环境保护"⟩
theorem rule_4d35f96b8c0c_8 (e : Evidence) :
    review check_4d35f96b8c0c_8 e = .met ↔ fulfilled check_4d35f96b8c0c_8 e :=
  met_iff check_4d35f96b8c0c_8 e
example : tests check_4d35f96b8c0c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第六条（节选）　科协应当加强对科学技术工作者的思想政治引领，
加强工作力度核对
-/
def check_a273af02f0cb_6 : Rule := ⟨"科协", .strengthen, "加强", "对科学技术工作者的思想政治引领"⟩
theorem rule_a273af02f0cb_6 (e : Evidence) :
    review check_a273af02f0cb_6 e = .met ↔ fulfilled check_a273af02f0cb_6 e :=
  met_iff check_a273af02f0cb_6 e
example : tests check_a273af02f0cb_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十四条（节选）　科协应当推进科技人才队伍建设，
推进职责核对
-/
def check_a273af02f0cb_14 : Rule := ⟨"科协", .promotion, "推进", "科技人才队伍建设"⟩
theorem rule_a273af02f0cb_14 (e : Evidence) :
    review check_a273af02f0cb_14 e = .met ↔ fulfilled check_a273af02f0cb_14 e :=
  met_iff check_a273af02f0cb_14 e
example : tests check_a273af02f0cb_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十五条（节选）　科协应当组织科学技术工作者开展科技创新、攻克关键核心技术、加快科学技术成果转化应用。
组织职责核对
-/
def check_a273af02f0cb_15 : Rule := ⟨"科协", .coordination, "组织", "科学技术工作者开展科技创新、攻克关键核心技术、加快科学技术成果转化应用"⟩
theorem rule_a273af02f0cb_15 (e : Evidence) :
    review check_a273af02f0cb_15 e = .met ↔ fulfilled check_a273af02f0cb_15 e :=
  met_iff check_a273af02f0cb_15 e
example : tests check_a273af02f0cb_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十六条（节选）　科协应当组织开展学术交流，
组织开展职责核对
-/
def check_a273af02f0cb_16 : Rule := ⟨"科协", .combined, "组织开展", "学术交流"⟩
theorem rule_a273af02f0cb_16 (e : Evidence) :
    review check_a273af02f0cb_16 e = .met ↔ fulfilled check_a273af02f0cb_16 e :=
  met_iff check_a273af02f0cb_16 e
example : tests check_a273af02f0cb_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十七条（节选）　科协应当协助政府制定全民科学素质行动规划，
协助职责核对
-/
def check_a273af02f0cb_17 : Rule := ⟨"科协", .assistance, "协助", "政府制定全民科学素质行动规划"⟩
theorem rule_a273af02f0cb_17 (e : Evidence) :
    review check_a273af02f0cb_17 e = .met ↔ fulfilled check_a273af02f0cb_17 e :=
  met_iff check_a273af02f0cb_17 e
example : tests check_a273af02f0cb_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十八条（节选）　科协应当加强科学技术普及人才、科学技术志愿者等队伍建设，
加强工作力度核对
-/
def check_a273af02f0cb_18 : Rule := ⟨"科协", .strengthen, "加强", "科学技术普及人才、科学技术志愿者等队伍建设"⟩
theorem rule_a273af02f0cb_18 (e : Evidence) :
    review check_a273af02f0cb_18 e = .met ↔ fulfilled check_a273af02f0cb_18 e :=
  met_iff check_a273af02f0cb_18 e
example : tests check_a273af02f0cb_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十条（节选）　科协应当组织科学技术工作者参与科技战略、规划、布局、政策和法律法规的研究、咨询和制定，
组织职责核对
-/
def check_a273af02f0cb_20 : Rule := ⟨"科协", .coordination, "组织", "科学技术工作者参与科技战略、规划、布局、政策和法律法规的研究、咨询和制定"⟩
theorem rule_a273af02f0cb_20 (e : Evidence) :
    review check_a273af02f0cb_20 e = .met ↔ fulfilled check_a273af02f0cb_20 e :=
  met_iff check_a273af02f0cb_20 e
example : tests check_a273af02f0cb_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对科技创新工作的领导，
加强工作力度核对
-/
def check_7cb127f765c1_4 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对科技创新工作的领导"⟩
theorem rule_7cb127f765c1_4 (e : Evidence) :
    review check_7cb127f765c1_4 e = .met ↔ fulfilled check_7cb127f765c1_4 e :=
  met_iff check_7cb127f765c1_4 e
example : tests check_7cb127f765c1_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十三条（节选）　对处于特定时期、特定岗位的职工，应当组织专业人员给予心理辅导和援助。
组织职责核对
-/
def check_d502d5820df7_13 : Rule := ⟨"对处于特定时期、特定岗位的职工，", .coordination, "组织", "专业人员给予心理辅导和援助"⟩
theorem rule_d502d5820df7_13 (e : Evidence) :
    review check_d502d5820df7_13 e = .met ↔ fulfilled check_d502d5820df7_13 e :=
  met_iff check_d502d5820df7_13 e
example : tests check_d502d5820df7_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当推动绿色建筑发展，
推动职责核对
-/
def check_bed2fa4b6c06_3 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .promotion, "推动", "绿色建筑发展"⟩
theorem rule_bed2fa4b6c06_3 (e : Evidence) :
    review check_bed2fa4b6c06_3 e = .met ↔ fulfilled check_bed2fa4b6c06_3 e :=
  met_iff check_bed2fa4b6c06_3 e
example : tests check_bed2fa4b6c06_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十九条（节选）　省、市、县人民政府应当加大对老年教育的投入，
加强工作力度核对
-/
def check_02b3454c6206_49 : Rule := ⟨"省、市、县人民政府", .strengthen, "加大", "对老年教育的投入"⟩
theorem rule_02b3454c6206_49 (e : Evidence) :
    review check_02b3454c6206_49 e = .met ↔ fulfilled check_02b3454c6206_49 e :=
  met_iff check_02b3454c6206_49 e
example : tests check_02b3454c6206_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当配合有关部门做好节约用水工作。
配合职责核对
-/
def check_cb89febb3c18_5 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", .assistance, "配合", "有关部门做好节约用水工作"⟩
theorem rule_cb89febb3c18_5 (e : Evidence) :
    review check_cb89febb3c18_5 e = .met ↔ fulfilled check_cb89febb3c18_5 e :=
  met_iff check_cb89febb3c18_5 e
example : tests check_cb89febb3c18_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第七条（节选）　新闻媒体应当加强对节能的舆论引导和监督，
加强工作力度核对
-/
def check_4aae65160395_7 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对节能的舆论引导和监督"⟩
theorem rule_4aae65160395_7 (e : Evidence) :
    review check_4aae65160395_7 e = .met ↔ fulfilled check_4aae65160395_7 e :=
  met_iff check_4aae65160395_7 e
example : tests check_4aae65160395_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对中介服务的管理，
加强工作力度核对
-/
def check_01a393f85d34_4 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对中介服务的管理"⟩
theorem rule_01a393f85d34_4 (e : Evidence) :
    review check_01a393f85d34_4 e = .met ↔ fulfilled check_01a393f85d34_4 e :=
  met_iff check_01a393f85d34_4 e
example : tests check_01a393f85d34_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三十七条（节选）　省、市、县人民政府应当听取本级人民政治协商会议地方委员会及其常务委员会对行政执法机关及其行政执法人员从事行政执法活动的建议和批评。
听取职责核对
-/
def check_3c0159d4cd24_37 : Rule := ⟨"省、市、县人民政府", .procedure, "听取", "本级人民政治协商会议地方委员会及其常务委员会对行政执法机关及其行政执法人员从事行政执法活动的建议和批评"⟩
theorem rule_3c0159d4cd24_37 (e : Evidence) :
    review check_3c0159d4cd24_37 e = .met ↔ fulfilled check_3c0159d4cd24_37 e :=
  met_iff check_3c0159d4cd24_37 e
example : tests check_3c0159d4cd24_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第四条（节选）　省和边境、沿海地区市、县（含县级市、区，下同）人民政府应当加强对边防管理工作的领导，
加强工作力度核对
-/
def check_3f707828146f_4 : Rule := ⟨"省和边境、沿海地区市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对边防管理工作的领导"⟩
theorem rule_3f707828146f_4 (e : Evidence) :
    review check_3f707828146f_4 e = .met ↔ fulfilled check_3f707828146f_4 e :=
  met_iff check_3f707828146f_4 e
example : tests check_3f707828146f_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第六条（节选）　省、市、县人民政府应当鼓励和支持防震减灾科学技术研究，
鼓励支持职责核对
-/
def check_9b485d3d8e26_6 : Rule := ⟨"省、市、县人民政府", .combined, "鼓励和支持", "防震减灾科学技术研究"⟩
theorem rule_9b485d3d8e26_6 (e : Evidence) :
    review check_9b485d3d8e26_6 e = .met ↔ fulfilled check_9b485d3d8e26_6 e :=
  met_iff check_9b485d3d8e26_6 e
example : tests check_9b485d3d8e26_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第九条（节选）　防震减灾规划公布实施后，省、市、县人民政府应当组织地震、发展改革、住房和城乡建设、国土资源等有关部门做好防震减灾规划的实施工作，
组织职责核对
-/
def check_9b485d3d8e26_9 : Rule := ⟨"防震减灾规划公布实施后，省、市、县人民政府", .coordination, "组织", "地震、发展改革、住房和城乡建设、国土资源等有关部门做好防震减灾规划的实施工作"⟩
theorem rule_9b485d3d8e26_9 (e : Evidence) :
    review check_9b485d3d8e26_9 e = .met ↔ fulfilled check_9b485d3d8e26_9 e :=
  met_iff check_9b485d3d8e26_9 e
example : tests check_9b485d3d8e26_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十四条（节选）　市场监督管理、农业农村、卫生健康等部门以及海关应当加强食品安全信息化建设，
加强工作力度核对
-/
def check_7eb974fe22eb_64 : Rule := ⟨"市场监督管理、农业农村、卫生健康等部门以及海关", .strengthen, "加强", "食品安全信息化建设"⟩
theorem rule_7eb974fe22eb_64 (e : Evidence) :
    review check_7eb974fe22eb_64 e = .met ↔ fulfilled check_7eb974fe22eb_64 e :=
  met_iff check_7eb974fe22eb_64 e
example : tests check_7eb974fe22eb_64 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第十六条（节选）　省、市、县人民政府应当组织水行政、农业农村等部门优化水地资源配置，
组织职责核对
-/
def check_84b33b841b09_16 : Rule := ⟨"省、市、县人民政府", .coordination, "组织", "水行政、农业农村等部门优化水地资源配置"⟩
theorem rule_84b33b841b09_16 (e : Evidence) :
    review check_84b33b841b09_16 e = .met ↔ fulfilled check_84b33b841b09_16 e :=
  met_iff check_84b33b841b09_16 e
example : tests check_84b33b841b09_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
