import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第四条（节选）　省人民政府林业行政主管部门应当根据土地利用总体规划和流域生态环境保护的需要，
遵照依据核对
-/
def check_d858a1088755_4 : Rule := ⟨"省人民政府林业行政主管部门", .source, "根据", "土地利用总体规划和流域生态环境", "保护的需要"⟩
theorem rule_d858a1088755_4 (e : Evidence) :
    review check_d858a1088755_4 e = .met ↔ fulfilled check_d858a1088755_4 e :=
  met_iff check_d858a1088755_4 e
example : tests check_d858a1088755_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第六条（节选）　代表提出建议、批评和意见应当采取书面形式，一事一议，
明示途径核对
-/
def check_a51730f02f87_6 : Rule := ⟨"代表提出建议、批评和意见", .means, "采取", "书面形式", "一事一议"⟩
theorem rule_a51730f02f87_6 (e : Evidence) :
    review check_a51730f02f87_6 e = .met ↔ fulfilled check_a51730f02f87_6 e :=
  met_iff check_a51730f02f87_6 e
example : tests check_a51730f02f87_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十七条（节选）　省人大常委会法制工作机构应当根据情况向有关专门委员会、常委会有关工作机构、省人民政府有关部门及其他有关单位征求意见，对法规草案的合法性提出修改意见，
遵照依据核对
-/
def check_f96c7ddec92d_57 : Rule := ⟨"省人大常委会法制工作机构", .source, "根据", "情况向有关专门委员会、常委会有关工作机构、省人民政府有关部门及其他有关单位征求意见", "对法规草案的合法性提出修改意见"⟩
theorem rule_f96c7ddec92d_57 (e : Evidence) :
    review check_f96c7ddec92d_57 e = .met ↔ fulfilled check_f96c7ddec92d_57 e :=
  met_iff check_f96c7ddec92d_57 e
example : tests check_f96c7ddec92d_57 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十七条（节选）　日常养护责任人应当按照养护责任书的要求，对古树名木进行养护，
遵照依据核对
-/
def check_615757c8efba_17 : Rule := ⟨"日常养护责任人", .source, "按照", "养护责任书的要求", "对古树名木进行养护"⟩
theorem rule_615757c8efba_17 (e : Evidence) :
    review check_615757c8efba_17 e = .met ↔ fulfilled check_615757c8efba_17 e :=
  met_iff check_615757c8efba_17 e
example : tests check_615757c8efba_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第十三条（节选）　人民群众来信来访涉及少数民族的问题，还必须按照《中华人民共和国民族区域自治法》和其他法律、法规中有关民族问题的规定办理。
遵照依据核对
-/
def check_c556b32112ac_13 : Rule := ⟨"人民群众来信来访涉及少数民族的问题，还", .source, "按照", "《中华人民共和国民族区域自治法》和其他法律、法规中有关民族问题的规定", "办理"⟩
theorem rule_c556b32112ac_13 (e : Evidence) :
    review check_c556b32112ac_13 e = .met ↔ fulfilled check_c556b32112ac_13 e :=
  met_iff check_c556b32112ac_13 e
example : tests check_c556b32112ac_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第二十三条（节选）　供水单位与用户的权利义务应当通过合同方式予以明确。
明示途径核对
-/
def check_f50b929bac03_23 : Rule := ⟨"供水单位与用户的权利义务", .means, "通过", "合同方式", "予以明确"⟩
theorem rule_f50b929bac03_23 (e : Evidence) :
    review check_f50b929bac03_23 e = .met ↔ fulfilled check_f50b929bac03_23 e :=
  met_iff check_f50b929bac03_23 e
example : tests check_f50b929bac03_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十一条（节选）　市、县（区）、自治县人民政府应当采取奖励、补助等措施，鼓励在农村建设集中式污水处理设施、沼气池等，
明示途径核对
-/
def check_062b51c15ee9_51 : Rule := ⟨"市、县（区）、自治县人民政府", .means, "采取", "奖励、补助等措施", "鼓励在农村建设集中式污水处理设施、沼气池等"⟩
theorem rule_062b51c15ee9_51 (e : Evidence) :
    review check_062b51c15ee9_51 e = .met ↔ fulfilled check_062b51c15ee9_51 e :=
  met_iff check_062b51c15ee9_51 e
example : tests check_062b51c15ee9_51 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第七条（节选）　大型市政设施工程的设计、施工应当采用公开竞标方式确定设计方案和施工单位。
明示途径核对
-/
def check_814bb514de71_7 : Rule := ⟨"大型市政设施工程的设计、施工", .means, "采用", "公开竞标方式", "确定设计方案和施工单位"⟩
theorem rule_814bb514de71_7 (e : Evidence) :
    review check_814bb514de71_7 e = .met ↔ fulfilled check_814bb514de71_7 e :=
  met_iff check_814bb514de71_7 e
example : tests check_814bb514de71_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第十条（节选）　教师应当根据教育行政部门和学校安排，参加规定学时的培训，
遵照依据核对
-/
def check_bc78baa2e6bb_10 : Rule := ⟨"教师", .source, "根据", "教育行政部门和学校安排", "参加规定学时的培训"⟩
theorem rule_bc78baa2e6bb_10 (e : Evidence) :
    review check_bc78baa2e6bb_10 e = .met ↔ fulfilled check_bc78baa2e6bb_10 e :=
  met_iff check_bc78baa2e6bb_10 e
example : tests check_bc78baa2e6bb_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第十九条（节选）　有条件的市、县、自治县应当通过公办、民办公助等形式，建立专门的残疾人托养照料机构，
明示途径核对
-/
def check_557cbf929148_19 : Rule := ⟨"有条件的市、县、自治县", .means, "通过", "公办、民办公助等形式", "建立专门的残疾人托养照料机构"⟩
theorem rule_557cbf929148_19 (e : Evidence) :
    review check_557cbf929148_19 e = .met ↔ fulfilled check_557cbf929148_19 e :=
  met_iff check_557cbf929148_19 e
example : tests check_557cbf929148_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十八条（节选）　监狱和劳动教养管理单位应当根据不同情况，对罪犯、劳动教养人员进行文化教育和职业技术教育。
遵照依据核对
-/
def check_467d15cffff0_18 : Rule := ⟨"监狱和劳动教养管理单位", .source, "根据", "不同情况", "对罪犯、劳动教养人员进行文化教育和职业技术教育"⟩
theorem rule_467d15cffff0_18 (e : Evidence) :
    review check_467d15cffff0_18 e = .met ↔ fulfilled check_467d15cffff0_18 e :=
  met_iff check_467d15cffff0_18 e
example : tests check_467d15cffff0_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十八条（节选）　省教育、劳动、财政和价格行政主管部门应当根据专业情况、人均培养成本和社会承受能力等因素，拟订和调整各级各类职业教育机构收费的项目和标准，
遵照依据核对
-/
def check_467d15cffff0_28 : Rule := ⟨"省教育、劳动、财政和价格行政主管部门", .source, "根据", "专业情况、人均培养成本和社会承受能力等因素", "拟订和调整各级各类职业教育机构收费的项目和标准"⟩
theorem rule_467d15cffff0_28 (e : Evidence) :
    review check_467d15cffff0_28 e = .met ↔ fulfilled check_467d15cffff0_28 e :=
  met_iff check_467d15cffff0_28 e
example : tests check_467d15cffff0_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十八条（节选）　志愿服务活动的组织者为志愿者安排志愿服务活动，应当与志愿者的年龄、身体等条件相适应，
适应关系核对
-/
def check_6f1dcee04ca7_18 : Rule := ⟨"志愿服务活动的组织者为志愿者安排志愿服务活动，", .relation, "与", "志愿者的年龄、身体等条件", "相适应"⟩
theorem rule_6f1dcee04ca7_18 (e : Evidence) :
    review check_6f1dcee04ca7_18 e = .met ↔ fulfilled check_6f1dcee04ca7_18 e :=
  met_iff check_6f1dcee04ca7_18 e
example : tests check_6f1dcee04ca7_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十九条（节选）　志愿服务活动的组织者应当根据所开展志愿服务活动的需要，对志愿者进行相关知识和技能的培训。
遵照依据核对
-/
def check_6f1dcee04ca7_19 : Rule := ⟨"志愿服务活动的组织者", .source, "根据", "所开展志愿服务活动的需要", "对志愿者进行相关知识和技能的培训"⟩
theorem rule_6f1dcee04ca7_19 (e : Evidence) :
    review check_6f1dcee04ca7_19 e = .met ↔ fulfilled check_6f1dcee04ca7_19 e :=
  met_iff check_6f1dcee04ca7_19 e
example : tests check_6f1dcee04ca7_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十五条（节选）　文物行政部门、文物收藏单位等应当通过举办展览、开放参观、科学研究等方式，推动水下考古科技创新、水下文化遗产研究阐释、历史文化展示传播、海上丝绸之路文化交流。
明示途径核对
-/
def check_de2f62edfbfe_15 : Rule := ⟨"文物行政部门、文物收藏单位等", .means, "通过", "举办展览、开放参观、科学研究等方式", "推动水下考古科技创新、水下文化遗产研究阐释、历史文化展示传播、海上丝绸之路文化交流"⟩
theorem rule_de2f62edfbfe_15 (e : Evidence) :
    review check_de2f62edfbfe_15 e = .met ↔ fulfilled check_de2f62edfbfe_15 e :=
  met_iff check_de2f62edfbfe_15 e
example : tests check_de2f62edfbfe_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十条（节选）　新建的无障碍设施应当与周边的无障碍设施相衔接。
衔接关系核对
-/
def check_a5a87b670d7f_10 : Rule := ⟨"新建的无障碍设施", .relation, "与", "周边的无障碍设施", "相衔接"⟩
theorem rule_a5a87b670d7f_10 (e : Evidence) :
    review check_a5a87b670d7f_10 e = .met ↔ fulfilled check_a5a87b670d7f_10 e :=
  met_iff check_a5a87b670d7f_10 e
example : tests check_a5a87b670d7f_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十九条（节选）　网络服务提供者应当通过实名验证、人脸识别、人工审核等方式，对网络付费游戏、网络直播实行实名制管理，
明示途径核对
-/
def check_211c1696d7b9_29 : Rule := ⟨"网络服务提供者", .means, "通过", "实名验证、人脸识别、人工审核等方式", "对网络付费游戏、网络直播实行实名制管理"⟩
theorem rule_211c1696d7b9_29 (e : Evidence) :
    review check_211c1696d7b9_29 e = .met ↔ fulfilled check_211c1696d7b9_29 e :=
  met_iff check_211c1696d7b9_29 e
example : tests check_211c1696d7b9_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第十条（节选）　市、县、自治县人民政府应当根据本行政区域的森林面积、火灾发生情况以及扑救难易程度等因素确定森林防火经费。
遵照依据核对
-/
def check_e9152350f818_10 : Rule := ⟨"市、县、自治县人民政府", .source, "根据", "本行政区域的森林面积、火灾发生情况以及扑救难易程度等因素", "确定森林防火经费"⟩
theorem rule_e9152350f818_10 (e : Evidence) :
    review check_e9152350f818_10 e = .met ↔ fulfilled check_e9152350f818_10 e :=
  met_iff check_e9152350f818_10 e
example : tests check_e9152350f818_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十六条（节选）　森林防火期内，无民事行为能力人和限制民事行为能力人的监护人，应当采取措施，履行监护责任，
明示途径核对
-/
def check_e9152350f818_36 : Rule := ⟨"森林防火期内，无民事行为能力人和限制民事行为能力人的监护人，", .means, "采取", "措施", "履行监护责任"⟩
theorem rule_e9152350f818_36 (e : Evidence) :
    review check_e9152350f818_36 e = .met ↔ fulfilled check_e9152350f818_36 e :=
  met_iff check_e9152350f818_36 e
example : tests check_e9152350f818_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十八条（节选）　各级人民政府、有关部门和单位应当根据旱情灾害的特点和风险评估结果，因地制宜修建中小型蓄水、引水、提水和雨水集蓄利用等抗旱工程，
遵照依据核对
-/
def check_8dff7c4621df_18 : Rule := ⟨"各级人民政府、有关部门和单位", .source, "根据", "旱情灾害的特点和风险评估结果", "因地制宜修建中小型蓄水、引水、提水和雨水集蓄利用等抗旱工程"⟩
theorem rule_8dff7c4621df_18 (e : Evidence) :
    review check_8dff7c4621df_18 e = .met ↔ fulfilled check_8dff7c4621df_18 e :=
  met_iff check_8dff7c4621df_18 e
example : tests check_8dff7c4621df_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十二条（节选）　发生持续暴雨灾害，相关部门和单位应当根据情况加强堤防水库巡护查险，
遵照依据核对
-/
def check_8dff7c4621df_42 : Rule := ⟨"发生持续暴雨灾害，相关部门和单位", .source, "根据", "情况", "加强堤防水库巡护查险"⟩
theorem rule_8dff7c4621df_42 (e : Evidence) :
    review check_8dff7c4621df_42 e = .met ↔ fulfilled check_8dff7c4621df_42 e :=
  met_iff check_8dff7c4621df_42 e
example : tests check_8dff7c4621df_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二十六条（节选）　市、县（区）、自治县人民政府应当采取控源截污、垃圾清理、清淤疏浚、生态修复等措施，整治黑臭水体，
明示途径核对
-/
def check_92329498e39f_26 : Rule := ⟨"市、县（区）、自治县人民政府", .means, "采取", "控源截污、垃圾清理、清淤疏浚、生态修复等措施", "整治黑臭水体"⟩
theorem rule_92329498e39f_26 (e : Evidence) :
    review check_92329498e39f_26 e = .met ↔ fulfilled check_92329498e39f_26 e :=
  met_iff check_92329498e39f_26 e
example : tests check_92329498e39f_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当按照法制宣传教育规划和年度计划要求，将法制宣传教育列入工作计划，
遵照依据核对
-/
def check_5f1c1849c1ef_8 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .source, "按照", "法制宣传教育规划和年度计划要求", "将法制宣传教育列入工作计划"⟩
theorem rule_5f1c1849c1ef_8 (e : Evidence) :
    review check_5f1c1849c1ef_8 e = .met ↔ fulfilled check_5f1c1849c1ef_8 e :=
  met_iff check_5f1c1849c1ef_8 e
example : tests check_5f1c1849c1ef_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十三条（节选）　工业和信息、工商行政管理、旅游、质量监督、国有资产监督管理和农业等部门应当按照各自职责，对个体工商户，
遵照依据核对
-/
def check_5f1c1849c1ef_13 : Rule := ⟨"工业和信息、工商行政管理、旅游、质量监督、国有资产监督管理和农业等部门", .source, "按照", "各自职责", "对个体工商户"⟩
theorem rule_5f1c1849c1ef_13 (e : Evidence) :
    review check_5f1c1849c1ef_13 e = .met ↔ fulfilled check_5f1c1849c1ef_13 e :=
  met_iff check_5f1c1849c1ef_13 e
example : tests check_5f1c1849c1ef_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十四条（节选）　县级以上人民政府应当采取措施保护湿地水资源，
明示途径核对
-/
def check_5ff4e28f3b90_14 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "保护湿地水资源"⟩
theorem rule_5ff4e28f3b90_14 (e : Evidence) :
    review check_5ff4e28f3b90_14 e = .met ↔ fulfilled check_5ff4e28f3b90_14 e :=
  met_iff check_5ff4e28f3b90_14 e
example : tests check_5ff4e28f3b90_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十四条（节选）　各级人民政府应当采取措施加强生活饮用水卫生设施建设和管理，
明示途径核对
-/
def check_1e8dbf9f5a46_14 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "加强生活饮用水卫生设施建设和管理"⟩
theorem rule_1e8dbf9f5a46_14 (e : Evidence) :
    review check_1e8dbf9f5a46_14 e = .met ↔ fulfilled check_1e8dbf9f5a46_14 e :=
  met_iff check_1e8dbf9f5a46_14 e
example : tests check_1e8dbf9f5a46_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十一条（节选）　电信设施建设应当与当地城乡建设风貌相协调。
协调关系核对
-/
def check_9cae984094d0_11 : Rule := ⟨"电信设施建设", .relation, "与", "当地城乡建设风貌", "相协调"⟩
theorem rule_9cae984094d0_11 (e : Evidence) :
    review check_9cae984094d0_11 e = .met ↔ fulfilled check_9cae984094d0_11 e :=
  met_iff check_9cae984094d0_11 e
example : tests check_9cae984094d0_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十五条（节选）　在公用电信网络已实现光纤传输的县级及以上城区，新建住宅区和住宅建筑的电信设施应当按照国家标准采用光纤到户方式建设；
遵照依据核对
-/
def check_9cae984094d0_15 : Rule := ⟨"在公用电信网络已实现光纤传输的县级及以上城区，新建住宅区和住宅建筑的电信设施", .source, "按照", "国家标准采用光纤到户方式", "建设"⟩
theorem rule_9cae984094d0_15 (e : Evidence) :
    review check_9cae984094d0_15 e = .met ↔ fulfilled check_9cae984094d0_15 e :=
  met_iff check_9cae984094d0_15 e
example : tests check_9cae984094d0_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十二条（节选）　既有建筑拆除时，应当采取拆除、建筑废弃物综合利用及清运一体化措施，对建筑垃圾实施减量化、资源化和无害化处理。
明示途径核对
-/
def check_6f95e019e52d_22 : Rule := ⟨"既有建筑拆除时，", .means, "采取", "拆除、建筑废弃物综合利用及清运一体化措施", "对建筑垃圾实施减量化、资源化和无害化处理"⟩
theorem rule_6f95e019e52d_22 (e : Evidence) :
    review check_6f95e019e52d_22 e = .met ↔ fulfilled check_6f95e019e52d_22 e :=
  met_iff check_6f95e019e52d_22 e
example : tests check_6f95e019e52d_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十五条（节选）　有关部门、单位应当按照应急预案的分工，服从海上搜救机构的统一组织协调，
遵照依据核对
-/
def check_3ea86ae5dc84_35 : Rule := ⟨"有关部门、单位", .source, "按照", "应急预案的分工", "服从海上搜救机构的统一组织协调"⟩
theorem rule_3ea86ae5dc84_35 (e : Evidence) :
    review check_3ea86ae5dc84_35 e = .met ↔ fulfilled check_3ea86ae5dc84_35 e :=
  met_iff check_3ea86ae5dc84_35 e
example : tests check_3ea86ae5dc84_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第八条（节选）　市、县、自治县人民政府应当按照省人民政府统一规划，推动院前医疗急救信息化建设，
遵照依据核对
-/
def check_8e86b1c274aa_8 : Rule := ⟨"市、县、自治县人民政府", .source, "按照", "省人民政府统一规划", "推动院前医疗急救信息化建设"⟩
theorem rule_8e86b1c274aa_8 (e : Evidence) :
    review check_8e86b1c274aa_8 e = .met ↔ fulfilled check_8e86b1c274aa_8 e :=
  met_iff check_8e86b1c274aa_8 e
example : tests check_8e86b1c274aa_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
