import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十一条（节选）　市、区县人民政府应当在全社会范围内培育和践行社会主义核心价值观，推进全国文明典范城市建设，提高市民综合素质和社会文明程度。
义务履行逐份记录核对
-/
def check_3f81740941e3_51 : Rule :=
  ⟨"市、区县人民政府", .duty, "在全社会范围内培育和践行社会主义核心价值观，推进全国文明典范城市建设，提高市民综合素质和社会文明程度"⟩
theorem rule_3f81740941e3_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_3f81740941e3_51 s allSeen xs = positive check_3f81740941e3_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3f81740941e3_51 x) ∧
    (review check_3f81740941e3_51 s allSeen xs = negative check_3f81740941e3_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3f81740941e3_51 xs = .no) :=
  ⟨positive_iff check_3f81740941e3_51 s allSeen xs, negative_iff check_3f81740941e3_51 s allSeen xs⟩
example : tests check_3f81740941e3_51 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第十五条（节选）　市、县(市、区)人民政府应当在每年的财政预算中,安排一定的资金作为乡镇企业科技开发资金。
义务履行逐份记录核对
-/
def check_e36ff1fd41be_15 : Rule :=
  ⟨"市、县(市、区)人民政府", .duty, "在每年的财政预算中,安排一定的资金作为乡镇企业科技开发资金"⟩
theorem rule_e36ff1fd41be_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_e36ff1fd41be_15 s allSeen xs = positive check_e36ff1fd41be_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e36ff1fd41be_15 x) ∧
    (review check_e36ff1fd41be_15 s allSeen xs = negative check_e36ff1fd41be_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e36ff1fd41be_15 xs = .no) :=
  ⟨positive_iff check_e36ff1fd41be_15 s allSeen xs, negative_iff check_e36ff1fd41be_15 s allSeen xs⟩
example : tests check_e36ff1fd41be_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十四条（节选）　市、区县人民政府应当持续营造公平竞争的市场环境，保障企业平等开展技术进步活动。
义务履行逐份记录核对
-/
def check_0a7fa5f7b162_24 : Rule :=
  ⟨"市、区县人民政府", .duty, "持续营造公平竞争的市场环境，保障企业平等开展技术进步活动"⟩
theorem rule_0a7fa5f7b162_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_0a7fa5f7b162_24 s allSeen xs = positive check_0a7fa5f7b162_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0a7fa5f7b162_24 x) ∧
    (review check_0a7fa5f7b162_24 s allSeen xs = negative check_0a7fa5f7b162_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0a7fa5f7b162_24 xs = .no) :=
  ⟨positive_iff check_0a7fa5f7b162_24 s allSeen xs, negative_iff check_0a7fa5f7b162_24 s allSeen xs⟩
example : tests check_0a7fa5f7b162_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十三条（节选）　镇人民政府、街道办事处应当依托养老服务设施、残疾人康复机构、社区卫生服务机构等公共服务设施，建立残疾人综合服务平台，为残疾人提供日间照料、辅助性就业、社区康复等服务。
义务履行逐份记录核对
-/
def check_1f90cda263ef_13 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "依托养老服务设施、残疾人康复机构、社区卫生服务机构等公共服务设施，建立残疾人综合服务平台，为残疾人提供日间照料、辅助性就业、社区康复等服务"⟩
theorem rule_1f90cda263ef_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f90cda263ef_13 s allSeen xs = positive check_1f90cda263ef_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f90cda263ef_13 x) ∧
    (review check_1f90cda263ef_13 s allSeen xs = negative check_1f90cda263ef_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f90cda263ef_13 xs = .no) :=
  ⟨positive_iff check_1f90cda263ef_13 s allSeen xs, negative_iff check_1f90cda263ef_13 s allSeen xs⟩
example : tests check_1f90cda263ef_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十条（节选）　县（市、区）农村公路主管部门应当根据农村公路规划，结合本地实际提出年度农村公路项目建议计划，并按程序报经批准。
义务履行逐份记录核对
-/
def check_52e8080f99df_10 : Rule :=
  ⟨"县（市、区）农村公路主管部门", .duty, "根据农村公路规划，结合本地实际提出年度农村公路项目建议计划，并按程序报经批准"⟩
theorem rule_52e8080f99df_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_52e8080f99df_10 s allSeen xs = positive check_52e8080f99df_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52e8080f99df_10 x) ∧
    (review check_52e8080f99df_10 s allSeen xs = negative check_52e8080f99df_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52e8080f99df_10 xs = .no) :=
  ⟨positive_iff check_52e8080f99df_10 s allSeen xs, negative_iff check_52e8080f99df_10 s allSeen xs⟩
example : tests check_52e8080f99df_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十六条（节选）　市、县（市、区）民政部门应当依据标准地名，汇集出版地名录、地名志和行政区划名称单行本。
义务履行逐份记录核对
-/
def check_d29f06259dff_26 : Rule :=
  ⟨"市、县（市、区）民政部门", .duty, "依据标准地名，汇集出版地名录、地名志和行政区划名称单行本"⟩
theorem rule_d29f06259dff_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_d29f06259dff_26 s allSeen xs = positive check_d29f06259dff_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d29f06259dff_26 x) ∧
    (review check_d29f06259dff_26 s allSeen xs = negative check_d29f06259dff_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d29f06259dff_26 xs = .no) :=
  ⟨positive_iff check_d29f06259dff_26 s allSeen xs, negative_iff check_d29f06259dff_26 s allSeen xs⟩
example : tests check_d29f06259dff_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十三条（节选）　供水企业、自建设施供水单位应当对所管理的城市供水设施定期检测、维护，确保安全运行。
义务履行逐份记录核对
-/
def check_9af1d8333214_13 : Rule :=
  ⟨"供水企业、自建设施供水单位", .duty, "对所管理的城市供水设施定期检测、维护，确保安全运行"⟩
theorem rule_9af1d8333214_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_9af1d8333214_13 s allSeen xs = positive check_9af1d8333214_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9af1d8333214_13 x) ∧
    (review check_9af1d8333214_13 s allSeen xs = negative check_9af1d8333214_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9af1d8333214_13 xs = .no) :=
  ⟨positive_iff check_9af1d8333214_13 s allSeen xs, negative_iff check_9af1d8333214_13 s allSeen xs⟩
example : tests check_9af1d8333214_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第五条（节选）　各级妇联组织可以向有关部门或者单位提出保障妇女权益的工作建议，督促解决妇女权益保障中存在的问题。
可选行为逐份记录核对
-/
def check_579dbfe4c4c3_5 : Rule :=
  ⟨"各级妇联组织", .permission, "向有关部门或者单位提出保障妇女权益的工作建议，督促解决妇女权益保障中存在的问题"⟩
theorem rule_579dbfe4c4c3_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_579dbfe4c4c3_5 s allSeen xs = positive check_579dbfe4c4c3_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_579dbfe4c4c3_5 x) ∧
    (review check_579dbfe4c4c3_5 s allSeen xs = negative check_579dbfe4c4c3_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_579dbfe4c4c3_5 xs = .no) :=
  ⟨positive_iff check_579dbfe4c4c3_5 s allSeen xs, negative_iff check_579dbfe4c4c3_5 s allSeen xs⟩
example : tests check_579dbfe4c4c3_5 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十二条（节选）　各级人民政府及教育行政管理部门应当扶持和帮助残疾适龄女性儿童少年、贫困家庭的适龄女性儿童少年完成义务教育；
义务履行逐份记录核对
-/
def check_579dbfe4c4c3_12 : Rule :=
  ⟨"各级人民政府及教育行政管理部门", .duty, "扶持和帮助残疾适龄女性儿童少年、贫困家庭的适龄女性儿童少年完成义务教育"⟩
theorem rule_579dbfe4c4c3_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_579dbfe4c4c3_12 s allSeen xs = positive check_579dbfe4c4c3_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_579dbfe4c4c3_12 x) ∧
    (review check_579dbfe4c4c3_12 s allSeen xs = negative check_579dbfe4c4c3_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_579dbfe4c4c3_12 xs = .no) :=
  ⟨positive_iff check_579dbfe4c4c3_12 s allSeen xs, negative_iff check_579dbfe4c4c3_12 s allSeen xs⟩
example : tests check_579dbfe4c4c3_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二条（节选）　工会应当帮助、指导和吸收流动从业的劳动者参加工会组织。
义务履行逐份记录核对
-/
def check_8565113714bb_2 : Rule :=
  ⟨"工会", .duty, "帮助、指导和吸收流动从业的劳动者参加工会组织"⟩
theorem rule_8565113714bb_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_8565113714bb_2 s allSeen xs = positive check_8565113714bb_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8565113714bb_2 x) ∧
    (review check_8565113714bb_2 s allSeen xs = negative check_8565113714bb_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8565113714bb_2 xs = .no) :=
  ⟨positive_iff check_8565113714bb_2 s allSeen xs, negative_iff check_8565113714bb_2 s allSeen xs⟩
example : tests check_8565113714bb_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四条（节选）　工会必须以宪法为根本活动准则，遵守法律法规，依照工会章程独立自主地开展工作。
义务履行逐份记录核对
-/
def check_8565113714bb_4 : Rule :=
  ⟨"工会", .duty, "以宪法为根本活动准则，遵守法律法规，依照工会章程独立自主地开展工作"⟩
theorem rule_8565113714bb_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_8565113714bb_4 s allSeen xs = positive check_8565113714bb_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8565113714bb_4 x) ∧
    (review check_8565113714bb_4 s allSeen xs = negative check_8565113714bb_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8565113714bb_4 xs = .no) :=
  ⟨positive_iff check_8565113714bb_4 s allSeen xs, negative_iff check_8565113714bb_4 s allSeen xs⟩
example : tests check_8565113714bb_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十八条（节选）　乡镇、街道或者村、居（社区）工会应当接转失业和退休人员的会籍关系，组织他们参加工会活动。
义务履行逐份记录核对
-/
def check_8565113714bb_18 : Rule :=
  ⟨"乡镇、街道或者村、居（社区）工会", .duty, "接转失业和退休人员的会籍关系，组织他们参加工会活动"⟩
theorem rule_8565113714bb_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_8565113714bb_18 s allSeen xs = positive check_8565113714bb_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8565113714bb_18 x) ∧
    (review check_8565113714bb_18 s allSeen xs = negative check_8565113714bb_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8565113714bb_18 xs = .no) :=
  ⟨positive_iff check_8565113714bb_18 s allSeen xs, negative_iff check_8565113714bb_18 s allSeen xs⟩
example : tests check_8565113714bb_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第三十条（节选）　市和县（市、区）人民政府、志愿服务工作委员会应当对表现突出的志愿者、志愿服务组织以及对志愿服务活动作出突出贡献的单位和个人予以表彰和奖励。
义务履行逐份记录核对
-/
def check_11dc18d790f9_30 : Rule :=
  ⟨"市和县（市、区）人民政府、志愿服务工作委员会", .duty, "对表现突出的志愿者、志愿服务组织以及对志愿服务活动作出突出贡献的单位和个人予以表彰和奖励"⟩
theorem rule_11dc18d790f9_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_11dc18d790f9_30 s allSeen xs = positive check_11dc18d790f9_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11dc18d790f9_30 x) ∧
    (review check_11dc18d790f9_30 s allSeen xs = negative check_11dc18d790f9_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11dc18d790f9_30 xs = .no) :=
  ⟨positive_iff check_11dc18d790f9_30 s allSeen xs, negative_iff check_11dc18d790f9_30 s allSeen xs⟩
example : tests check_11dc18d790f9_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三十四条（节选）　市、区县人民政府应当制定和完善老年人、残疾人等运用智能技术困难群体在出行、就医、消费、文娱等方面的服务保障措施，改善基本服务需求和体验，避免对日常生活造成障碍。
义务履行逐份记录核对
-/
def check_bc4d8377eac5_34 : Rule :=
  ⟨"市、区县人民政府", .duty, "制定和完善老年人、残疾人等运用智能技术困难群体在出行、就医、消费、文娱等方面的服务保障措施，改善基本服务需求和体验，避免对日常生活造成障碍"⟩
theorem rule_bc4d8377eac5_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc4d8377eac5_34 s allSeen xs = positive check_bc4d8377eac5_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc4d8377eac5_34 x) ∧
    (review check_bc4d8377eac5_34 s allSeen xs = negative check_bc4d8377eac5_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc4d8377eac5_34 xs = .no) :=
  ⟨positive_iff check_bc4d8377eac5_34 s allSeen xs, negative_iff check_bc4d8377eac5_34 s allSeen xs⟩
example : tests check_bc4d8377eac5_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第八条（节选）　机动车和非道路移动机械的所有人、使用人应当增强大气环境保护意识，采取有效措施，减少机动车和非道路移动机械排气污染。
义务履行逐份记录核对
-/
def check_e93ddb2ef599_8 : Rule :=
  ⟨"机动车和非道路移动机械的所有人、使用人", .duty, "增强大气环境保护意识，采取有效措施，减少机动车和非道路移动机械排气污染"⟩
theorem rule_e93ddb2ef599_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_e93ddb2ef599_8 s allSeen xs = positive check_e93ddb2ef599_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e93ddb2ef599_8 x) ∧
    (review check_e93ddb2ef599_8 s allSeen xs = negative check_e93ddb2ef599_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e93ddb2ef599_8 xs = .no) :=
  ⟨positive_iff check_e93ddb2ef599_8 s allSeen xs, negative_iff check_e93ddb2ef599_8 s allSeen xs⟩
example : tests check_e93ddb2ef599_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十七条（节选）　财会人员应当坚持原则，忠于职守，依法进行会计核算、会计监督；
义务履行逐份记录核对
-/
def check_d3bbc6e4d1fc_27 : Rule :=
  ⟨"财会人员", .duty, "坚持原则，忠于职守，依法进行会计核算、会计监督"⟩
theorem rule_d3bbc6e4d1fc_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3bbc6e4d1fc_27 s allSeen xs = positive check_d3bbc6e4d1fc_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3bbc6e4d1fc_27 x) ∧
    (review check_d3bbc6e4d1fc_27 s allSeen xs = negative check_d3bbc6e4d1fc_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3bbc6e4d1fc_27 xs = .no) :=
  ⟨positive_iff check_d3bbc6e4d1fc_27 s allSeen xs, negative_iff check_d3bbc6e4d1fc_27 s allSeen xs⟩
example : tests check_d3bbc6e4d1fc_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第四条（节选）　档案工作人员应当忠于职守，遵纪守法，具备档案管理专业知识。
义务履行逐份记录核对
-/
def check_ccc88742b8a6_4 : Rule :=
  ⟨"档案工作人员", .duty, "忠于职守，遵纪守法，具备档案管理专业知识"⟩
theorem rule_ccc88742b8a6_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_ccc88742b8a6_4 s allSeen xs = positive check_ccc88742b8a6_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ccc88742b8a6_4 x) ∧
    (review check_ccc88742b8a6_4 s allSeen xs = negative check_ccc88742b8a6_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ccc88742b8a6_4 xs = .no) :=
  ⟨positive_iff check_ccc88742b8a6_4 s allSeen xs, negative_iff check_ccc88742b8a6_4 s allSeen xs⟩
example : tests check_ccc88742b8a6_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十条（节选）　市、县（市、区）水行政主管部门应当会同有关部门，依据水土流失调查结果依法划定本行政区域内水土流失重点预防区和重点治理区，报同级人民政府批准并公告。
义务履行逐份记录核对
-/
def check_3c9b7394c1ce_10 : Rule :=
  ⟨"市、县（市、区）水行政主管部门", .duty, "会同有关部门，依据水土流失调查结果依法划定本行政区域内水土流失重点预防区和重点治理区，报同级人民政府批准并公告"⟩
theorem rule_3c9b7394c1ce_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c9b7394c1ce_10 s allSeen xs = positive check_3c9b7394c1ce_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c9b7394c1ce_10 x) ∧
    (review check_3c9b7394c1ce_10 s allSeen xs = negative check_3c9b7394c1ce_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c9b7394c1ce_10 xs = .no) :=
  ⟨positive_iff check_3c9b7394c1ce_10 s allSeen xs, negative_iff check_3c9b7394c1ce_10 s allSeen xs⟩
example : tests check_3c9b7394c1ce_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第五条（节选）　市、区县人民政府应当严格水资源管理，实行用水总量控制、用水效率控制和水功能区限制纳污制度。
义务履行逐份记录核对
-/
def check_c2dd07cbd482_5 : Rule :=
  ⟨"市、区县人民政府", .duty, "严格水资源管理，实行用水总量控制、用水效率控制和水功能区限制纳污制度"⟩
theorem rule_c2dd07cbd482_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2dd07cbd482_5 s allSeen xs = positive check_c2dd07cbd482_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2dd07cbd482_5 x) ∧
    (review check_c2dd07cbd482_5 s allSeen xs = negative check_c2dd07cbd482_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2dd07cbd482_5 xs = .no) :=
  ⟨positive_iff check_c2dd07cbd482_5 s allSeen xs, negative_iff check_c2dd07cbd482_5 s allSeen xs⟩
example : tests check_c2dd07cbd482_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十三条（节选）　取水单位或者个人应当按照规定时限向水行政主管部门报送本年度取水情况和下一年度取水计划申请。
义务履行逐份记录核对
-/
def check_c2dd07cbd482_33 : Rule :=
  ⟨"取水单位或者个人", .duty, "按照规定时限向水行政主管部门报送本年度取水情况和下一年度取水计划申请"⟩
theorem rule_c2dd07cbd482_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2dd07cbd482_33 s allSeen xs = positive check_c2dd07cbd482_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2dd07cbd482_33 x) ∧
    (review check_c2dd07cbd482_33 s allSeen xs = negative check_c2dd07cbd482_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2dd07cbd482_33 xs = .no) :=
  ⟨positive_iff check_c2dd07cbd482_33 s allSeen xs, negative_iff check_c2dd07cbd482_33 s allSeen xs⟩
example : tests check_c2dd07cbd482_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第九条（节选）　市、县水行政主管部门应当会同自然资源和规划等相关部门，编制水系规划，报同级人民政府批准。
义务履行逐份记录核对
-/
def check_6699a2a37f4b_9 : Rule :=
  ⟨"市、县水行政主管部门", .duty, "会同自然资源和规划等相关部门，编制水系规划，报同级人民政府批准"⟩
theorem rule_6699a2a37f4b_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_6699a2a37f4b_9 s allSeen xs = positive check_6699a2a37f4b_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6699a2a37f4b_9 x) ∧
    (review check_6699a2a37f4b_9 s allSeen xs = negative check_6699a2a37f4b_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6699a2a37f4b_9 xs = .no) :=
  ⟨positive_iff check_6699a2a37f4b_9 s allSeen xs, negative_iff check_6699a2a37f4b_9 s allSeen xs⟩
example : tests check_6699a2a37f4b_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十四条（节选）　任何单位和个人，不得侵占、损坏或者擅自拆除、迁移燃气设施。
禁止行为逐份记录核对
-/
def check_828f9557fba9_34 : Rule :=
  ⟨"任何单位和个人", .ban, "侵占、损坏或者擅自拆除、迁移燃气设施"⟩
theorem rule_828f9557fba9_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_828f9557fba9_34 s allSeen xs = positive check_828f9557fba9_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_828f9557fba9_34 x) ∧
    (review check_828f9557fba9_34 s allSeen xs = negative check_828f9557fba9_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_828f9557fba9_34 xs = .no) :=
  ⟨positive_iff check_828f9557fba9_34 s allSeen xs, negative_iff check_828f9557fba9_34 s allSeen xs⟩
example : tests check_828f9557fba9_34 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十四条（节选）　绿化主管部门和有关部门应当加快宜林荒山、荒地、荒滩、荒废和受损山体的国土绿化；
义务履行逐份记录核对
-/
def check_d875caf8823f_24 : Rule :=
  ⟨"绿化主管部门和有关部门", .duty, "加快宜林荒山、荒地、荒滩、荒废和受损山体的国土绿化"⟩
theorem rule_d875caf8823f_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_d875caf8823f_24 s allSeen xs = positive check_d875caf8823f_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d875caf8823f_24 x) ∧
    (review check_d875caf8823f_24 s allSeen xs = negative check_d875caf8823f_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d875caf8823f_24 xs = .no) :=
  ⟨positive_iff check_d875caf8823f_24 s allSeen xs, negative_iff check_d875caf8823f_24 s allSeen xs⟩
example : tests check_d875caf8823f_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十一条（节选）　市、区县人民政府应当扶持和指导农村集体经济组织、农业新型经营主体和农户科学合理兴建水库、集水池、塘坝等拦蓄雨水设施，减少地下水资源开采量。
义务履行逐份记录核对
-/
def check_284707f7a9b2_21 : Rule :=
  ⟨"市、区县人民政府", .duty, "扶持和指导农村集体经济组织、农业新型经营主体和农户科学合理兴建水库、集水池、塘坝等拦蓄雨水设施，减少地下水资源开采量"⟩
theorem rule_284707f7a9b2_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_284707f7a9b2_21 s allSeen xs = positive check_284707f7a9b2_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_284707f7a9b2_21 x) ∧
    (review check_284707f7a9b2_21 s allSeen xs = negative check_284707f7a9b2_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_284707f7a9b2_21 xs = .no) :=
  ⟨positive_iff check_284707f7a9b2_21 s allSeen xs, negative_iff check_284707f7a9b2_21 s allSeen xs⟩
example : tests check_284707f7a9b2_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第七条（节选）　市、县（市、区）、乡（镇）人民政府应当经常进行道路交通安全教育，提高公民的道路交通安全意识。
义务履行逐份记录核对
-/
def check_4e3e1f2a03cc_7 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府", .duty, "经常进行道路交通安全教育，提高公民的道路交通安全意识"⟩
theorem rule_4e3e1f2a03cc_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_4e3e1f2a03cc_7 s allSeen xs = positive check_4e3e1f2a03cc_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4e3e1f2a03cc_7 x) ∧
    (review check_4e3e1f2a03cc_7 s allSeen xs = negative check_4e3e1f2a03cc_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4e3e1f2a03cc_7 xs = .no) :=
  ⟨positive_iff check_4e3e1f2a03cc_7 s allSeen xs, negative_iff check_4e3e1f2a03cc_7 s allSeen xs⟩
example : tests check_4e3e1f2a03cc_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十二条（节选）　规划、国土资源、住房城乡建设、市场监督管理等部门应当建立与钢结构建筑相适应的规划、用地、招投标、设计审图、造价管理、质量安全监督以及竣工验收等配套制度体系，加强对钢结构建筑规划、建造、维护、再利用等国家或者行业标准执行情况的监督管理。
义务履行逐份记录核对
-/
def check_f3f9f3acdb3d_12 : Rule :=
  ⟨"规划、国土资源、住房城乡建设、市场监督管理等部门", .duty, "建立与钢结构建筑相适应的规划、用地、招投标、设计审图、造价管理、质量安全监督以及竣工验收等配套制度体系，加强对钢结构建筑规划、建造、维护、再利用等国家或者行业标准执行情况的监督管理"⟩
theorem rule_f3f9f3acdb3d_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_f3f9f3acdb3d_12 s allSeen xs = positive check_f3f9f3acdb3d_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f3f9f3acdb3d_12 x) ∧
    (review check_f3f9f3acdb3d_12 s allSeen xs = negative check_f3f9f3acdb3d_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f3f9f3acdb3d_12 xs = .no) :=
  ⟨positive_iff check_f3f9f3acdb3d_12 s allSeen xs, negative_iff check_f3f9f3acdb3d_12 s allSeen xs⟩
example : tests check_f3f9f3acdb3d_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十九条（节选）　境内外具有执业资格的中介服务机构和执业人员，可以依法在高新区开展业务或者设立中介服务机构。
可选行为逐份记录核对
-/
def check_83f3af86cb9d_39 : Rule :=
  ⟨"境内外具有执业资格的中介服务机构和执业人员", .permission, "依法在高新区开展业务或者设立中介服务机构"⟩
theorem rule_83f3af86cb9d_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_83f3af86cb9d_39 s allSeen xs = positive check_83f3af86cb9d_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83f3af86cb9d_39 x) ∧
    (review check_83f3af86cb9d_39 s allSeen xs = negative check_83f3af86cb9d_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83f3af86cb9d_39 xs = .no) :=
  ⟨positive_iff check_83f3af86cb9d_39 s allSeen xs, negative_iff check_83f3af86cb9d_39 s allSeen xs⟩
example : tests check_83f3af86cb9d_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
