import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十六条（节选）　大型零售企业经营者、各类展会举办者应当建立产品专利保护制度，
同一记录办理事项核对
-/
def check_5516b293877e_36 : Rule :=
  ⟨"大型零售企业经营者、各类展会举办者应当", false, .actBuild, "产品专利保护制度"⟩
theorem rule_5516b293877e_36 (e : Evidence) :
    review check_5516b293877e_36 e = .matched ↔ backed check_5516b293877e_36 e :=
  matched_iff check_5516b293877e_36 e
example : tests check_5516b293877e_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十七条（节选）　专门委员会应当提出属于省人民代表大会及其常务委员会职权范围内与本委员会有关的年度讨论决定重大事项和项目的建议，
同一记录办理事项核对
-/
def check_d82efa15a255_17 : Rule :=
  ⟨"专门委员会应当", false, .actPropose, "属于省人民代表大会及其常务委员会职权范围内与本委员会有关的年度讨论决定重大事项和项目的建议"⟩
theorem rule_d82efa15a255_17 (e : Evidence) :
    review check_d82efa15a255_17 e = .matched ↔ backed check_d82efa15a255_17 e :=
  matched_iff check_d82efa15a255_17 e
example : tests check_d82efa15a255_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十三条（节选）　编制立法规划和立法计划，应当开展法规供给侧和需求侧梳理分析、调查研究，
同一记录办理事项核对
-/
def check_52bf21deac90_13 : Rule :=
  ⟨"编制立法规划和立法计划，应当", false, .actCarryOut, "法规供给侧和需求侧梳理分析、调查研究"⟩
theorem rule_52bf21deac90_13 (e : Evidence) :
    review check_52bf21deac90_13 e = .matched ↔ backed check_52bf21deac90_13 e :=
  matched_iff check_52bf21deac90_13 e
example : tests check_52bf21deac90_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第八十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_52bf21deac90_83 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_52bf21deac90_83 (e : Evidence) :
    review check_52bf21deac90_83 e = .matched ↔ backed check_52bf21deac90_83 e :=
  matched_iff check_52bf21deac90_83 e
example : tests check_52bf21deac90_83 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十八条（节选）　在投票选举常务委员会主任、副主任，省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长前，主席团可以组织正式候选人与代表见面等活动，
同一记录可选事项核对
-/
def check_84590a6880d3_48 : Rule :=
  ⟨"在投票选举常务委员会主任、副主任，省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长前，主席团可以", true, .actOrganize, "正式候选人与代表见面等活动"⟩
theorem rule_84590a6880d3_48 (e : Evidence) :
    review check_84590a6880d3_48 e = .matched ↔ backed check_84590a6880d3_48 e :=
  matched_iff check_84590a6880d3_48 e
example : tests check_84590a6880d3_48 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第三十条（节选）　举办、参加健身活动应当遵守道路交通安全、噪声污染防治等相关规定和健身活动场所的管理制度，
同一记录办理事项核对
-/
def check_6b7b02789fb2_30 : Rule :=
  ⟨"举办、参加健身活动应当", false, .actObserve, "道路交通安全、噪声污染防治等相关规定和健身活动场所的管理制度"⟩
theorem rule_6b7b02789fb2_30 (e : Evidence) :
    review check_6b7b02789fb2_30 e = .matched ↔ backed check_6b7b02789fb2_30 e :=
  matched_iff check_6b7b02789fb2_30 e
example : tests check_6b7b02789fb2_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第十二条（节选）　湖北省图书馆应当履行公共图书馆各项职能，
同一记录办理事项核对
-/
def check_50741d75a530_12 : Rule :=
  ⟨"湖北省图书馆应当", false, .actFulfill, "公共图书馆各项职能"⟩
theorem rule_50741d75a530_12 (e : Evidence) :
    review check_50741d75a530_12 e = .matched ↔ backed check_50741d75a530_12 e :=
  matched_iff check_50741d75a530_12 e
example : tests check_50741d75a530_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十三条（节选）　县级以上人民政府及文化、人力资源社会保障等主管部门，应当建立公共文化服务人才引进、培养和激励机制，
同一记录办理事项核对
-/
def check_944564c8d6fe_43 : Rule :=
  ⟨"县级以上人民政府及文化、人力资源社会保障等主管部门，应当", false, .actBuild, "公共文化服务人才引进、培养和激励机制"⟩
theorem rule_944564c8d6fe_43 (e : Evidence) :
    review check_944564c8d6fe_43 e = .matched ↔ backed check_944564c8d6fe_43 e :=
  matched_iff check_944564c8d6fe_43 e
example : tests check_944564c8d6fe_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第七条（节选）　制定或者修改涉及养老服务的法规、规章和其他规范性文件，应当征求老年人代表以及老年协会等老年人组织的意见。
同一记录办理事项核对
-/
def check_1fe3565e0c3c_7 : Rule :=
  ⟨"制定或者修改涉及养老服务的法规、规章和其他规范性文件，应当", false, .actSeek, "老年人代表以及老年协会等老年人组织的意见"⟩
theorem rule_1fe3565e0c3c_7 (e : Evidence) :
    review check_1fe3565e0c3c_7 e = .matched ↔ backed check_1fe3565e0c3c_7 e :=
  matched_iff check_1fe3565e0c3c_7 e
example : tests check_1fe3565e0c3c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十六条（节选）　农村公路建设施工现场应当设立质量责任公告牌，
同一记录办理事项核对
-/
def check_d1ff492bedb4_16 : Rule :=
  ⟨"农村公路建设施工现场应当", false, .actCreate, "质量责任公告牌"⟩
theorem rule_d1ff492bedb4_16 (e : Evidence) :
    review check_d1ff492bedb4_16 e = .matched ↔ backed check_d1ff492bedb4_16 e :=
  matched_iff check_d1ff492bedb4_16 e
example : tests check_d1ff492bedb4_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十一条（节选）　发包方、县级以上人民政府土地承包经营管理部门和乡级人民政府应当完善承包方案、承包合同、土地承包经营权证及其相关文件的登记、建档、保管和查询等工作。
同一记录办理事项核对
-/
def check_5f82e110aae9_21 : Rule :=
  ⟨"发包方、县级以上人民政府土地承包经营管理部门和乡级人民政府应当", false, .actImprove, "承包方案、承包合同、土地承包经营权证及其相关文件的登记、建档、保管和查询等工作"⟩
theorem rule_5f82e110aae9_21 (e : Evidence) :
    review check_5f82e110aae9_21 e = .matched ↔ backed check_5f82e110aae9_21 e :=
  matched_iff check_5f82e110aae9_21 e
example : tests check_5f82e110aae9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十五条（节选）　通过家庭承包取得的土地承包经营权可以采取转包、出租、互换、转让、股份合作等多种形式流转。
同一记录可选事项核对
-/
def check_5f82e110aae9_35 : Rule :=
  ⟨"通过家庭承包取得的土地承包经营权可以", true, .actTake, "转包、出租、互换、转让、股份合作等多种形式流转"⟩
theorem rule_5f82e110aae9_35 (e : Evidence) :
    review check_5f82e110aae9_35 e = .matched ↔ backed check_5f82e110aae9_35 e :=
  matched_iff check_5f82e110aae9_35 e
example : tests check_5f82e110aae9_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第五条（节选）　劳动和社会保障监察工作应当遵循合法、公正、公开以及教育与处罚相结合的原则，
同一记录办理事项核对
-/
def check_09dc49391441_5 : Rule :=
  ⟨"劳动和社会保障监察工作应当", false, .actFollow, "合法、公正、公开以及教育与处罚相结合的原则"⟩
theorem rule_09dc49391441_5 (e : Evidence) :
    review check_09dc49391441_5 e = .matched ↔ backed check_09dc49391441_5 e :=
  matched_iff check_09dc49391441_5 e
example : tests check_09dc49391441_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第三十条（节选）　华侨可以申报本省各类科技计划项目，
同一记录可选事项核对
-/
def check_e4b29cf23f13_30 : Rule :=
  ⟨"华侨可以", true, .actDeclare, "本省各类科技计划项目"⟩
theorem rule_e4b29cf23f13_30 (e : Evidence) :
    review check_e4b29cf23f13_30 e = .matched ↔ backed check_e4b29cf23f13_30 e :=
  matched_iff check_e4b29cf23f13_30 e
example : tests check_e4b29cf23f13_30 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十二条（节选）　对于已经当选为两个没有隶属关系的行政区域人民代表大会代表的，本人应当提出辞去其中一个代表职务，
同一记录办理事项核对
-/
def check_1baae04b3e56_52 : Rule :=
  ⟨"对于已经当选为两个没有隶属关系的行政区域人民代表大会代表的，本人应当", false, .actPropose, "辞去其中一个代表职务"⟩
theorem rule_1baae04b3e56_52 (e : Evidence) :
    review check_1baae04b3e56_52 e = .matched ↔ backed check_1baae04b3e56_52 e :=
  matched_iff check_1baae04b3e56_52 e
example : tests check_1baae04b3e56_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第四十九条（节选）　县级以上人民政府司法行政部门应当建立健全随机抽查机制，
同一记录办理事项核对
-/
def check_8d9affa2c75a_49 : Rule :=
  ⟨"县级以上人民政府司法行政部门应当", false, .actBuildAndImprove, "随机抽查机制"⟩
theorem rule_8d9affa2c75a_49 (e : Evidence) :
    review check_8d9affa2c75a_49 e = .matched ↔ backed check_8d9affa2c75a_49 e :=
  matched_iff check_8d9affa2c75a_49 e
example : tests check_8d9affa2c75a_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第七条（节选）　探矿权申请人申请国家出资勘查已经探明矿产地的区块，还应当缴纳经国家认可的评估机构评估的国家出资勘查所形成的探矿权价款，
同一记录办理事项核对
-/
def check_f9b96ddbc9d3_7 : Rule :=
  ⟨"探矿权申请人申请国家出资勘查已经探明矿产地的区块，还应当", false, .actPay, "经国家认可的评估机构评估的国家出资勘查所形成的探矿权价款"⟩
theorem rule_f9b96ddbc9d3_7 (e : Evidence) :
    review check_f9b96ddbc9d3_7 e = .matched ↔ backed check_f9b96ddbc9d3_7 e :=
  matched_iff check_f9b96ddbc9d3_7 e
example : tests check_f9b96ddbc9d3_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六条（节选）　乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等应当明确安全生产监督管理工作机构，
同一记录办理事项核对
-/
def check_aada10e7d458_6 : Rule :=
  ⟨"乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等应当", false, .actSpecify, "安全生产监督管理工作机构"⟩
theorem rule_aada10e7d458_6 (e : Evidence) :
    review check_aada10e7d458_6 e = .matched ↔ backed check_aada10e7d458_6 e :=
  matched_iff check_aada10e7d458_6 e
example : tests check_aada10e7d458_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第八条（节选）　生产经营单位制定或者修改有关安全生产的规章制度，应当听取工会的意见。
同一记录办理事项核对
-/
def check_aada10e7d458_8 : Rule :=
  ⟨"生产经营单位制定或者修改有关安全生产的规章制度，应当", false, .actHear, "工会的意见"⟩
theorem rule_aada10e7d458_8 (e : Evidence) :
    review check_aada10e7d458_8 e = .matched ↔ backed check_aada10e7d458_8 e :=
  matched_iff check_aada10e7d458_8 e
example : tests check_aada10e7d458_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十八条（节选）　在本省范围内从事与质量有关的认证活动，应当接受市场监督管理部门的监督。
同一记录办理事项核对
-/
def check_eb8144c73feb_18 : Rule :=
  ⟨"在本省范围内从事与质量有关的认证活动，应当", false, .actUndergo, "市场监督管理部门的监督"⟩
theorem rule_eb8144c73feb_18 (e : Evidence) :
    review check_eb8144c73feb_18 e = .matched ↔ backed check_eb8144c73feb_18 e :=
  matched_iff check_eb8144c73feb_18 e
example : tests check_eb8144c73feb_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十一条（节选）　销售者应当执行进货质量检查验收制度，
同一记录办理事项核对
-/
def check_eb8144c73feb_21 : Rule :=
  ⟨"销售者应当", false, .actExecute, "进货质量检查验收制度"⟩
theorem rule_eb8144c73feb_21 (e : Evidence) :
    review check_eb8144c73feb_21 e = .matched ↔ backed check_eb8144c73feb_21 e :=
  matched_iff check_eb8144c73feb_21 e
example : tests check_eb8144c73feb_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第二条（节选）　本省行政区域内国家机关、社会团体、公司、企业、事业单位和其它组织（以下简称单位）办理会计事务，必须遵守《会计法》和本办法。
同一记录办理事项核对
-/
def check_b2205d435db5_2 : Rule :=
  ⟨"本省行政区域内国家机关、社会团体、公司、企业、事业单位和其它组织（以下简称单位）办理会计事务，必须", false, .actObserve, "《会计法》和本办法"⟩
theorem rule_b2205d435db5_2 (e : Evidence) :
    review check_b2205d435db5_2 e = .matched ↔ backed check_b2205d435db5_2 e :=
  matched_iff check_b2205d435db5_2 e
example : tests check_b2205d435db5_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_8ce4bcdbcd26_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_8ce4bcdbcd26_9 (e : Evidence) :
    review check_8ce4bcdbcd26_9 e = .matched ↔ backed check_8ce4bcdbcd26_9 e :=
  matched_iff check_8ce4bcdbcd26_9 e
example : tests check_8ce4bcdbcd26_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十七条（节选）　县级以上的各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
同一记录可选事项核对
-/
def check_8ce4bcdbcd26_27 : Rule :=
  ⟨"县级以上的各级人民代表大会代表，可以", true, .actAttend, "下级人民代表大会代表的代表小组活动"⟩
theorem rule_8ce4bcdbcd26_27 (e : Evidence) :
    review check_8ce4bcdbcd26_27 e = .matched ↔ backed check_8ce4bcdbcd26_27 e :=
  matched_iff check_8ce4bcdbcd26_27 e
example : tests check_8ce4bcdbcd26_27 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十二条（节选）　县级以上人民政府行政主管部门处理涉及台湾同胞或者台湾同胞投资企业的重大事项，应当告知本级人民政府台湾事务办事机构。
同一记录办理事项核对
-/
def check_fad502b8d07c_22 : Rule :=
  ⟨"县级以上人民政府行政主管部门处理涉及台湾同胞或者台湾同胞投资企业的重大事项，应当", false, .actInform, "本级人民政府台湾事务办事机构"⟩
theorem rule_fad502b8d07c_22 (e : Evidence) :
    review check_fad502b8d07c_22 e = .matched ↔ backed check_fad502b8d07c_22 e :=
  matched_iff check_fad502b8d07c_22 e
example : tests check_fad502b8d07c_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十八条（节选）　执法检查可以采取听取汇报、召开座谈会、走访、抽样调查、实地考察、问卷调查、设立专线电话以及查阅有关材料等方法进行。
同一记录可选事项核对
-/
def check_7398f4c8ec8c_28 : Rule :=
  ⟨"执法检查可以", true, .actTake, "听取汇报、召开座谈会、走访、抽样调查、实地考察、问卷调查、设立专线电话以及查阅有关材料等方法进行"⟩
theorem rule_7398f4c8ec8c_28 (e : Evidence) :
    review check_7398f4c8ec8c_28 e = .matched ↔ backed check_7398f4c8ec8c_28 e :=
  matched_iff check_7398f4c8ec8c_28 e
example : tests check_7398f4c8ec8c_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十七条（节选）　必要时，应当提供相应材料。
同一记录办理事项核对
-/
def check_7398f4c8ec8c_47 : Rule :=
  ⟨"必要时，应当", false, .actSupply, "相应材料"⟩
theorem rule_7398f4c8ec8c_47 (e : Evidence) :
    review check_7398f4c8ec8c_47 e = .matched ↔ backed check_7398f4c8ec8c_47 e :=
  matched_iff check_7398f4c8ec8c_47 e
example : tests check_7398f4c8ec8c_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第二条（节选）　在本省城市规划区国有土地范围内，取得房地产开发用地的土地使用权，从事房地产开发、房地产交易，实施房地产管理，应当遵守《房地产管理法》和本办法。
同一记录办理事项核对
-/
def check_fda55aeaff0f_2 : Rule :=
  ⟨"在本省城市规划区国有土地范围内，取得房地产开发用地的土地使用权，从事房地产开发、房地产交易，实施房地产管理，应当", false, .actObserve, "《房地产管理法》和本办法"⟩
theorem rule_fda55aeaff0f_2 (e : Evidence) :
    review check_fda55aeaff0f_2 e = .matched ↔ backed check_fda55aeaff0f_2 e :=
  matched_iff check_fda55aeaff0f_2 e
example : tests check_fda55aeaff0f_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第六条（节选）　有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_404c86af48be_6 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_404c86af48be_6 (e : Evidence) :
    review check_404c86af48be_6 e = .matched ↔ backed check_404c86af48be_6 e :=
  matched_iff check_404c86af48be_6 e
example : tests check_404c86af48be_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四条（节选）　村民委员会应当接受中国共产党在农村的基层组织的领导。
同一记录办理事项核对
-/
def check_d83a689ed2cf_4 : Rule :=
  ⟨"村民委员会应当", false, .actUndergo, "中国共产党在农村的基层组织的领导"⟩
theorem rule_d83a689ed2cf_4 (e : Evidence) :
    review check_d83a689ed2cf_4 e = .matched ↔ backed check_d83a689ed2cf_4 e :=
  matched_iff check_d83a689ed2cf_4 e
example : tests check_d83a689ed2cf_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第二十条（节选）　残疾人组织应当提供咨询和帮助，
同一记录办理事项核对
-/
def check_b335d74bc9ca_20 : Rule :=
  ⟨"残疾人组织应当", false, .actSupply, "咨询和帮助"⟩
theorem rule_b335d74bc9ca_20 (e : Evidence) :
    review check_b335d74bc9ca_20 e = .matched ↔ backed check_b335d74bc9ca_20 e :=
  matched_iff check_b335d74bc9ca_20 e
example : tests check_b335d74bc9ca_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第二十八条（节选）　设区的市应当开展普通高中特殊教育和残疾人职业教育。
同一记录办理事项核对
-/
def check_b335d74bc9ca_28 : Rule :=
  ⟨"设区的市应当", false, .actCarryOut, "普通高中特殊教育和残疾人职业教育"⟩
theorem rule_b335d74bc9ca_28 (e : Evidence) :
    review check_b335d74bc9ca_28 e = .matched ↔ backed check_b335d74bc9ca_28 e :=
  matched_iff check_b335d74bc9ca_28 e
example : tests check_b335d74bc9ca_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十四条（节选）　公共汽车、电车、轨道交通、客运船舶等公共交通工具应当完善无障碍设备，
同一记录办理事项核对
-/
def check_b335d74bc9ca_44 : Rule :=
  ⟨"公共汽车、电车、轨道交通、客运船舶等公共交通工具应当", false, .actImprove, "无障碍设备"⟩
theorem rule_b335d74bc9ca_44 (e : Evidence) :
    review check_b335d74bc9ca_44 e = .matched ↔ backed check_b335d74bc9ca_44 e :=
  matched_iff check_b335d74bc9ca_44 e
example : tests check_b335d74bc9ca_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十五条（节选）　设有无障碍设施或者提供无障碍服务的公共场所，应当设置符合国家标准的无障碍标识。
同一记录办理事项核对
-/
def check_b335d74bc9ca_45 : Rule :=
  ⟨"设有无障碍设施或者提供无障碍服务的公共场所，应当", false, .actSetUp, "符合国家标准的无障碍标识"⟩
theorem rule_b335d74bc9ca_45 (e : Evidence) :
    review check_b335d74bc9ca_45 e = .matched ↔ backed check_b335d74bc9ca_45 e :=
  matched_iff check_b335d74bc9ca_45 e
example : tests check_b335d74bc9ca_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十条（节选）　民族自治地方应当采取多种形式扩大劳动就业，
同一记录办理事项核对
-/
def check_b8a9cbb76102_20 : Rule :=
  ⟨"民族自治地方应当", false, .actTake, "多种形式扩大劳动就业"⟩
theorem rule_b8a9cbb76102_20 (e : Evidence) :
    review check_b8a9cbb76102_20 e = .matched ↔ backed check_b8a9cbb76102_20 e :=
  matched_iff check_b8a9cbb76102_20 e
example : tests check_b8a9cbb76102_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十四条（节选）　省、辖有自治县的市和民族自治地方应当安排少数民族义务教育助学金，
同一记录办理事项核对
-/
def check_b8a9cbb76102_24 : Rule :=
  ⟨"省、辖有自治县的市和民族自治地方应当", false, .actArrange, "少数民族义务教育助学金"⟩
theorem rule_b8a9cbb76102_24 (e : Evidence) :
    review check_b8a9cbb76102_24 e = .matched ↔ backed check_b8a9cbb76102_24 e :=
  matched_iff check_b8a9cbb76102_24 e
example : tests check_b8a9cbb76102_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第十二条（节选）　矿山企业必须建立排土场、矸石山、尾矿库和地面陷落区的检查和维护制度，
同一记录办理事项核对
-/
def check_1b9e4bea41df_12 : Rule :=
  ⟨"矿山企业必须", false, .actBuild, "排土场、矸石山、尾矿库和地面陷落区的检查和维护制度"⟩
theorem rule_1b9e4bea41df_12 (e : Evidence) :
    review check_1b9e4bea41df_12 e = .matched ↔ backed check_1b9e4bea41df_12 e :=
  matched_iff check_1b9e4bea41df_12 e
example : tests check_1b9e4bea41df_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第十条（节选）　赡养人、扶养人应当履行对老年人经济上的供养、生活上的照料，
同一记录办理事项核对
-/
def check_ae7d3f2562ee_10 : Rule :=
  ⟨"赡养人、扶养人应当", false, .actFulfill, "对老年人经济上的供养、生活上的照料"⟩
theorem rule_ae7d3f2562ee_10 (e : Evidence) :
    review check_ae7d3f2562ee_10 e = .matched ↔ backed check_ae7d3f2562ee_10 e :=
  matched_iff check_ae7d3f2562ee_10 e
example : tests check_ae7d3f2562ee_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第十六条（节选）　对国家规定淘汰的用能产品、设备和生产工艺，省人民政府有关部门应当制定淘汰计划，
同一记录办理事项核对
-/
def check_60eb3371f326_16 : Rule :=
  ⟨"对国家规定淘汰的用能产品、设备和生产工艺，省人民政府有关部门应当", false, .actMake, "淘汰计划"⟩
theorem rule_60eb3371f326_16 (e : Evidence) :
    review check_60eb3371f326_16 e = .matched ↔ backed check_60eb3371f326_16 e :=
  matched_iff check_60eb3371f326_16 e
example : tests check_60eb3371f326_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十一条（节选）　改建或者扩建道路，应当采取机动车通行疏导措施，
同一记录办理事项核对
-/
def check_c95c89e21102_21 : Rule :=
  ⟨"改建或者扩建道路，应当", false, .actTake, "机动车通行疏导措施"⟩
theorem rule_c95c89e21102_21 (e : Evidence) :
    review check_c95c89e21102_21 e = .matched ↔ backed check_c95c89e21102_21 e :=
  matched_iff check_c95c89e21102_21 e
example : tests check_c95c89e21102_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十三条（节选）　学校、幼儿园应当组织教师定期家访，
同一记录办理事项核对
-/
def check_ab603a8d45d2_23 : Rule :=
  ⟨"学校、幼儿园应当", false, .actOrganize, "教师定期家访"⟩
theorem rule_ab603a8d45d2_23 (e : Evidence) :
    review check_ab603a8d45d2_23 e = .matched ↔ backed check_ab603a8d45d2_23 e :=
  matched_iff check_ab603a8d45d2_23 e
example : tests check_ab603a8d45d2_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十五条（节选）　学校、幼儿园应当建立家长学校，
同一记录办理事项核对
-/
def check_ab603a8d45d2_25 : Rule :=
  ⟨"学校、幼儿园应当", false, .actBuild, "家长学校"⟩
theorem rule_ab603a8d45d2_25 (e : Evidence) :
    review check_ab603a8d45d2_25 e = .matched ↔ backed check_ab603a8d45d2_25 e :=
  matched_iff check_ab603a8d45d2_25 e
example : tests check_ab603a8d45d2_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十九条（节选）　未成年人的父母或者其他监护人是实施家庭教育的主体和直接责任人，应当履行家庭教育义务。
同一记录办理事项核对
-/
def check_ab603a8d45d2_29 : Rule :=
  ⟨"未成年人的父母或者其他监护人是实施家庭教育的主体和直接责任人，应当", false, .actFulfill, "家庭教育义务"⟩
theorem rule_ab603a8d45d2_29 (e : Evidence) :
    review check_ab603a8d45d2_29 e = .matched ↔ backed check_ab603a8d45d2_29 e :=
  matched_iff check_ab603a8d45d2_29 e
example : tests check_ab603a8d45d2_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第十七条（节选）　居民代表推选应当召开居民小组会议，
同一记录办理事项核对
-/
def check_a588f2b4c5d3_17 : Rule :=
  ⟨"居民代表推选应当", false, .actConvene, "居民小组会议"⟩
theorem rule_a588f2b4c5d3_17 (e : Evidence) :
    review check_a588f2b4c5d3_17 e = .matched ↔ backed check_a588f2b4c5d3_17 e :=
  matched_iff check_a588f2b4c5d3_17 e
example : tests check_a588f2b4c5d3_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十七条（节选）　开发区的规划和建设应当遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单，
同一记录办理事项核对
-/
def check_6bc1d3a5fdd7_17 : Rule :=
  ⟨"开发区的规划和建设应当", false, .actObserve, "生态保护红线、环境质量底线、资源利用上线和生态环境准入清单"⟩
theorem rule_6bc1d3a5fdd7_17 (e : Evidence) :
    review check_6bc1d3a5fdd7_17 e = .matched ↔ backed check_6bc1d3a5fdd7_17 e :=
  matched_iff check_6bc1d3a5fdd7_17 e
example : tests check_6bc1d3a5fdd7_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第四条（节选）　志愿服务应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_2ea001829bc1_4 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_2ea001829bc1_4 (e : Evidence) :
    review check_2ea001829bc1_4 e = .matched ↔ backed check_2ea001829bc1_4 e :=
  matched_iff check_2ea001829bc1_4 e
example : tests check_2ea001829bc1_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四条（节选）　散居少数民族公民必须履行宪法和法律规定的义务。
同一记录办理事项核对
-/
def check_862d13e5b518_4 : Rule :=
  ⟨"散居少数民族公民必须", false, .actFulfill, "宪法和法律规定的义务"⟩
theorem rule_862d13e5b518_4 (e : Evidence) :
    review check_862d13e5b518_4 e = .matched ↔ backed check_862d13e5b518_4 e :=
  matched_iff check_862d13e5b518_4 e
example : tests check_862d13e5b518_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第三十八条（节选）　在具有清真饮食习惯的少数民族群众居住较集中的地方，地方人民政府应当安排设置必要的清真肉食、副食、饮食服务网点。
同一记录办理事项核对
-/
def check_862d13e5b518_38 : Rule :=
  ⟨"在具有清真饮食习惯的少数民族群众居住较集中的地方，地方人民政府应当", false, .actArrange, "设置必要的清真肉食、副食、饮食服务网点"⟩
theorem rule_862d13e5b518_38 (e : Evidence) :
    review check_862d13e5b518_38 e = .matched ↔ backed check_862d13e5b518_38 e :=
  matched_iff check_862d13e5b518_38 e
example : tests check_862d13e5b518_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第六条（节选）　各级人民政府及其有关部门、新闻媒体应当开展旅游生态文明宣传教育，
同一记录办理事项核对
-/
def check_f1ee77ccddae_6 : Rule :=
  ⟨"各级人民政府及其有关部门、新闻媒体应当", false, .actCarryOut, "旅游生态文明宣传教育"⟩
theorem rule_f1ee77ccddae_6 (e : Evidence) :
    review check_f1ee77ccddae_6 e = .matched ↔ backed check_f1ee77ccddae_6 e :=
  matched_iff check_f1ee77ccddae_6 e
example : tests check_f1ee77ccddae_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十九条（节选）　县级以上人民政府应当设立建筑节能专项资金，
同一记录办理事项核对
-/
def check_eb0208c26ead_29 : Rule :=
  ⟨"县级以上人民政府应当", false, .actCreate, "建筑节能专项资金"⟩
theorem rule_eb0208c26ead_29 (e : Evidence) :
    review check_eb0208c26ead_29 e = .matched ↔ backed check_eb0208c26ead_29 e :=
  matched_iff check_eb0208c26ead_29 e
example : tests check_eb0208c26ead_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二十二条（节选）　通航建筑物所有权人应当明确通航建筑物运行单位，
同一记录办理事项核对
-/
def check_9e49b8e8a7f1_22 : Rule :=
  ⟨"通航建筑物所有权人应当", false, .actSpecify, "通航建筑物运行单位"⟩
theorem rule_9e49b8e8a7f1_22 (e : Evidence) :
    review check_9e49b8e8a7f1_22 e = .matched ↔ backed check_9e49b8e8a7f1_22 e :=
  matched_iff check_9e49b8e8a7f1_22 e
example : tests check_9e49b8e8a7f1_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第十八条（节选）　向汉江流域工业园区等区域污水集中处理设施管网排放工业废水的单位，应当采取有效措施保证其进入集中处理设施管网的水质达到国家和本省规定的纳管标准。
同一记录办理事项核对
-/
def check_c678db679fa1_18 : Rule :=
  ⟨"向汉江流域工业园区等区域污水集中处理设施管网排放工业废水的单位，应当", false, .actTake, "有效措施保证其进入集中处理设施管网的水质达到国家和本省规定的纳管标准"⟩
theorem rule_c678db679fa1_18 (e : Evidence) :
    review check_c678db679fa1_18 e = .matched ↔ backed check_c678db679fa1_18 e :=
  matched_iff check_c678db679fa1_18 e
example : tests check_c678db679fa1_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_95bd2cc527c3_3 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_95bd2cc527c3_3 (e : Evidence) :
    review check_95bd2cc527c3_3 e = .matched ↔ backed check_95bd2cc527c3_3 e :=
  matched_iff check_95bd2cc527c3_3 e
example : tests check_95bd2cc527c3_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第五十三条（节选）　广播、电视、报刊、网络等媒体应当开展湖泊保护公益性宣传，
同一记录办理事项核对
-/
def check_a6386d3bf255_53 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "湖泊保护公益性宣传"⟩
theorem rule_a6386d3bf255_53 (e : Evidence) :
    review check_a6386d3bf255_53 e = .matched ↔ backed check_a6386d3bf255_53 e :=
  matched_iff check_a6386d3bf255_53 e
example : tests check_a6386d3bf255_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十条（节选）　业主可以采取业主直接管理、业主委员会负责管理、成立其他管理机构管理等形式对物业实施自行管理，
同一记录可选事项核对
-/
def check_298c3d502484_50 : Rule :=
  ⟨"业主可以", true, .actTake, "业主直接管理、业主委员会负责管理、成立其他管理机构管理等形式对物业实施自行管理"⟩
theorem rule_298c3d502484_50 (e : Evidence) :
    review check_298c3d502484_50 e = .matched ↔ backed check_298c3d502484_50 e :=
  matched_iff check_298c3d502484_50 e
example : tests check_298c3d502484_50 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十八条（节选）　电力设施所有人、管理人和用户应当接受依法实施的监督检查，
同一记录办理事项核对
-/
def check_1bdfdbe77caf_48 : Rule :=
  ⟨"电力设施所有人、管理人和用户应当", false, .actUndergo, "依法实施的监督检查"⟩
theorem rule_1bdfdbe77caf_48 (e : Evidence) :
    review check_1bdfdbe77caf_48 e = .matched ↔ backed check_1bdfdbe77caf_48 e :=
  matched_iff check_1bdfdbe77caf_48 e
example : tests check_1bdfdbe77caf_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十九条（节选）　电力行政主管部门等相关部门应当建立完善举报制度，
同一记录办理事项核对
-/
def check_1bdfdbe77caf_49 : Rule :=
  ⟨"电力行政主管部门等相关部门应当", false, .actBuild, "完善举报制度"⟩
theorem rule_1bdfdbe77caf_49 (e : Evidence) :
    review check_1bdfdbe77caf_49 e = .matched ↔ backed check_1bdfdbe77caf_49 e :=
  matched_iff check_1bdfdbe77caf_49 e
example : tests check_1bdfdbe77caf_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十一条（节选）　鼓励自然人、法人和非法人组织依法有序通过志愿服务、社会捐赠、认领等方式参与遗址保护，文物行政部门应当提供必要的指导和支持。
同一记录办理事项核对
-/
def check_a11a0060db5d_11 : Rule :=
  ⟨"鼓励自然人、法人和非法人组织依法有序通过志愿服务、社会捐赠、认领等方式参与遗址保护，文物行政部门应当", false, .actSupply, "必要的指导和支持"⟩
theorem rule_a11a0060db5d_11 (e : Evidence) :
    review check_a11a0060db5d_11 e = .matched ↔ backed check_a11a0060db5d_11 e :=
  matched_iff check_a11a0060db5d_11 e
example : tests check_a11a0060db5d_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第九条（节选）　种质资源库（圃）、种质资源保护区或者种质资源保护地所在地人民政府农业农村、林业主管部门应当履行属地责任，
同一记录办理事项核对
-/
def check_359a14a5b043_9 : Rule :=
  ⟨"种质资源库（圃）、种质资源保护区或者种质资源保护地所在地人民政府农业农村、林业主管部门应当", false, .actFulfill, "属地责任"⟩
theorem rule_359a14a5b043_9 (e : Evidence) :
    review check_359a14a5b043_9 e = .matched ↔ backed check_359a14a5b043_9 e :=
  matched_iff check_359a14a5b043_9 e
example : tests check_359a14a5b043_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十二条（节选）　科协应当履行科普工作主要社会力量的职责，
同一记录办理事项核对
-/
def check_bdaaecb9f166_12 : Rule :=
  ⟨"科协应当", false, .actFulfill, "科普工作主要社会力量的职责"⟩
theorem rule_bdaaecb9f166_12 (e : Evidence) :
    review check_bdaaecb9f166_12 e = .matched ↔ backed check_bdaaecb9f166_12 e :=
  matched_iff check_bdaaecb9f166_12 e
example : tests check_bdaaecb9f166_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十六条（节选）　行政执法机关应当接受行政监察机关、审计机关依法实施的监督。
同一记录办理事项核对
-/
def check_5c25e84629db_36 : Rule :=
  ⟨"行政执法机关应当", false, .actUndergo, "行政监察机关、审计机关依法实施的监督"⟩
theorem rule_5c25e84629db_36 (e : Evidence) :
    review check_5c25e84629db_36 e = .matched ↔ backed check_5c25e84629db_36 e :=
  matched_iff check_5c25e84629db_36 e
example : tests check_5c25e84629db_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第六条（节选）　企业应当落实质量主体责任，
同一记录办理事项核对
-/
def check_6d187b069b10_6 : Rule :=
  ⟨"企业应当", false, .actImplement, "质量主体责任"⟩
theorem rule_6d187b069b10_6 (e : Evidence) :
    review check_6d187b069b10_6 e = .matched ↔ backed check_6d187b069b10_6 e :=
  matched_iff check_6d187b069b10_6 e
example : tests check_6d187b069b10_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十六条（节选）　加盟人应当遵守共同的服务约定，
同一记录办理事项核对
-/
def check_2c9507505cfe_26 : Rule :=
  ⟨"加盟人应当", false, .actObserve, "共同的服务约定"⟩
theorem rule_2c9507505cfe_26 (e : Evidence) :
    review check_2c9507505cfe_26 e = .matched ↔ backed check_2c9507505cfe_26 e :=
  matched_iff check_2c9507505cfe_26 e
example : tests check_2c9507505cfe_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第六条（节选）　船舶所有人、经营人或者管理人和港口、码头、水上服务区以及船舶有关作业活动单位，应当建立健全船舶污染防治制度，
同一记录办理事项核对
-/
def check_5dcb054b2bcb_6 : Rule :=
  ⟨"船舶所有人、经营人或者管理人和港口、码头、水上服务区以及船舶有关作业活动单位，应当", false, .actBuildAndImprove, "船舶污染防治制度"⟩
theorem rule_5dcb054b2bcb_6 (e : Evidence) :
    review check_5dcb054b2bcb_6 e = .matched ↔ backed check_5dcb054b2bcb_6 e :=
  matched_iff check_5dcb054b2bcb_6 e
example : tests check_5dcb054b2bcb_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第十七条（节选）　自然灾害、事故灾难、公共卫生事件等突发事件应对期间，船舶和港口、码头、水上服务区等应当执行所在地县级以上人民政府依法实施的船舶污染物交付、接收、转运、处置应急措施和其他管理措施。
同一记录办理事项核对
-/
def check_5dcb054b2bcb_17 : Rule :=
  ⟨"自然灾害、事故灾难、公共卫生事件等突发事件应对期间，船舶和港口、码头、水上服务区等应当", false, .actExecute, "所在地县级以上人民政府依法实施的船舶污染物交付、接收、转运、处置应急措施和其他管理措施"⟩
theorem rule_5dcb054b2bcb_17 (e : Evidence) :
    review check_5dcb054b2bcb_17 e = .matched ↔ backed check_5dcb054b2bcb_17 e :=
  matched_iff check_5dcb054b2bcb_17 e
example : tests check_5dcb054b2bcb_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第七条（节选）　省人民政府林业主管部门应当组织开展风景名胜资源的调查和评估，
同一记录办理事项核对
-/
def check_bb41621a16cb_7 : Rule :=
  ⟨"省人民政府林业主管部门应当", false, .actOrganizeWork, "风景名胜资源的调查和评估"⟩
theorem rule_bb41621a16cb_7 (e : Evidence) :
    review check_bb41621a16cb_7 e = .matched ↔ backed check_bb41621a16cb_7 e :=
  matched_iff check_bb41621a16cb_7 e
example : tests check_bb41621a16cb_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八条（节选）　各级人民政府及有关部门、社会组织、基层群众性自治组织以及新闻媒体应当开展食品安全法律、法规以及食品安全标准和知识的宣传普及，
同一记录办理事项核对
-/
def check_73230c315ebb_8 : Rule :=
  ⟨"各级人民政府及有关部门、社会组织、基层群众性自治组织以及新闻媒体应当", false, .actCarryOut, "食品安全法律、法规以及食品安全标准和知识的宣传普及"⟩
theorem rule_73230c315ebb_8 (e : Evidence) :
    review check_73230c315ebb_8 e = .matched ↔ backed check_73230c315ebb_8 e :=
  matched_iff check_73230c315ebb_8 e
example : tests check_73230c315ebb_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十条（节选）　食用农产品批发市场应当配备检验设备和检验人员，
同一记录办理事项核对
-/
def check_73230c315ebb_30 : Rule :=
  ⟨"食用农产品批发市场应当", false, .actEquip, "检验设备和检验人员"⟩
theorem rule_73230c315ebb_30 (e : Evidence) :
    review check_73230c315ebb_30 e = .matched ↔ backed check_73230c315ebb_30 e :=
  matched_iff check_73230c315ebb_30 e
example : tests check_73230c315ebb_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
