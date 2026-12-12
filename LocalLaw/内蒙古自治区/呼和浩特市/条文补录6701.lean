import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第二十六条（节选）　蓝线的划定和管理，应当遵循《城市蓝线管理办法》。
同一记录办理事项核对
-/
def check_40258fe1ead0_26 : Rule :=
  ⟨"蓝线的划定和管理，应当", false, .actFollow, "《城市蓝线管理办法》"⟩
theorem rule_40258fe1ead0_26 (e : Evidence) :
    review check_40258fe1ead0_26 e = .matched ↔ backed check_40258fe1ead0_26 e :=
  matched_iff check_40258fe1ead0_26 e
example : tests check_40258fe1ead0_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十九条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_6d9f1df4566d_39 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_6d9f1df4566d_39 (e : Evidence) :
    review check_6d9f1df4566d_39 e = .matched ↔ backed check_6d9f1df4566d_39 e :=
  matched_iff check_6d9f1df4566d_39 e
example : tests check_6d9f1df4566d_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第二十一条（节选）　行政区域界位、自然村、城镇街路巷、桥梁、纪念地、名胜古迹、旅游景点、机场、车站、广场和重要自然地理实体等应当设置地名标志；
同一记录办理事项核对
-/
def check_9eac690d36ba_21 : Rule :=
  ⟨"行政区域界位、自然村、城镇街路巷、桥梁、纪念地、名胜古迹、旅游景点、机场、车站、广场和重要自然地理实体等应当", false, .actSetUp, "地名标志"⟩
theorem rule_9eac690d36ba_21 (e : Evidence) :
    review check_9eac690d36ba_21 e = .matched ↔ backed check_9eac690d36ba_21 e :=
  matched_iff check_9eac690d36ba_21 e
example : tests check_9eac690d36ba_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二十九条（节选）　在城市、旗县人民政府所在地镇的总体规划确定的建设用地范围以外的乡、村庄规划区内集体土地上进行乡镇企业、乡村公共设施和公益事业建设，以及农村村民住宅建设，应当申请办理乡村建设规划许可证。
同一记录办理事项核对
-/
def check_24cb41f81f3e_29 : Rule :=
  ⟨"在城市、旗县人民政府所在地镇的总体规划确定的建设用地范围以外的乡、村庄规划区内集体土地上进行乡镇企业、乡村公共设施和公益事业建设，以及农村村民住宅建设，应当", false, .actApplyFor, "办理乡村建设规划许可证"⟩
theorem rule_24cb41f81f3e_29 (e : Evidence) :
    review check_24cb41f81f3e_29 e = .matched ↔ backed check_24cb41f81f3e_29 e :=
  matched_iff check_24cb41f81f3e_29 e
example : tests check_24cb41f81f3e_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十六条（节选）　需要分期建设的建设项目，建设单位或者个人应当编制建设项目整体的修建性详细规划，
同一记录办理事项核对
-/
def check_24cb41f81f3e_46 : Rule :=
  ⟨"需要分期建设的建设项目，建设单位或者个人应当", false, .actPrepare, "建设项目整体的修建性详细规划"⟩
theorem rule_24cb41f81f3e_46 (e : Evidence) :
    review check_24cb41f81f3e_46 e = .matched ↔ backed check_24cb41f81f3e_46 e :=
  matched_iff check_24cb41f81f3e_46 e
example : tests check_24cb41f81f3e_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六十三条（节选）　市、旗县人民政府城乡规划主管部门或者乡镇人民政府应当履行监督检查职责，
同一记录办理事项核对
-/
def check_24cb41f81f3e_63 : Rule :=
  ⟨"市、旗县人民政府城乡规划主管部门或者乡镇人民政府应当", false, .actFulfill, "监督检查职责"⟩
theorem rule_24cb41f81f3e_63 (e : Evidence) :
    review check_24cb41f81f3e_63 e = .matched ↔ backed check_24cb41f81f3e_63 e :=
  matched_iff check_24cb41f81f3e_63 e
example : tests check_24cb41f81f3e_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第四条（节选）　房地产交易应当遵循自愿、公平、等价有偿、诚实信用的原则。
同一记录办理事项核对
-/
def check_fc7e751185bc_4 : Rule :=
  ⟨"房地产交易应当", false, .actFollow, "自愿、公平、等价有偿、诚实信用的原则"⟩
theorem rule_fc7e751185bc_4 (e : Evidence) :
    review check_fc7e751185bc_4 e = .matched ↔ backed check_fc7e751185bc_4 e :=
  matched_iff check_fc7e751185bc_4 e
example : tests check_fc7e751185bc_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十八条（节选）　抵押的在建工程竣工并经房屋所有权首次登记后，当事人应当申请将在建工程抵押权登记转为房地产抵押登记。
同一记录办理事项核对
-/
def check_fc7e751185bc_18 : Rule :=
  ⟨"抵押的在建工程竣工并经房屋所有权首次登记后，当事人应当", false, .actApplyFor, "将在建工程抵押权登记转为房地产抵押登记"⟩
theorem rule_fc7e751185bc_18 (e : Evidence) :
    review check_fc7e751185bc_18 e = .matched ↔ backed check_fc7e751185bc_18 e :=
  matched_iff check_fc7e751185bc_18 e
example : tests check_fc7e751185bc_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第七条（节选）　进入大青山前坡生态保护区域内的人员，应当遵守管理制度，
同一记录办理事项核对
-/
def check_ccca55c5d98f_7 : Rule :=
  ⟨"进入大青山前坡生态保护区域内的人员，应当", false, .actObserve, "管理制度"⟩
theorem rule_ccca55c5d98f_7 (e : Evidence) :
    review check_ccca55c5d98f_7 e = .matched ↔ backed check_ccca55c5d98f_7 e :=
  matched_iff check_ccca55c5d98f_7 e
example : tests check_ccca55c5d98f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第四条（节选）　大黑河郊野公园生态保护，应当遵循生态优先、绿色发展，
同一记录办理事项核对
-/
def check_e2fa5d33bf04_4 : Rule :=
  ⟨"大黑河郊野公园生态保护，应当", false, .actFollow, "生态优先、绿色发展"⟩
theorem rule_e2fa5d33bf04_4 (e : Evidence) :
    review check_e2fa5d33bf04_4 e = .matched ↔ backed check_e2fa5d33bf04_4 e :=
  matched_iff check_e2fa5d33bf04_4 e
example : tests check_e2fa5d33bf04_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十条（节选）　市、旗县区人民政府及其相关部门应当完善政策措施，
同一记录办理事项核对
-/
def check_b867e2a67988_10 : Rule :=
  ⟨"市、旗县区人民政府及其相关部门应当", false, .actImprove, "政策措施"⟩
theorem rule_b867e2a67988_10 (e : Evidence) :
    review check_b867e2a67988_10 e = .matched ↔ backed check_b867e2a67988_10 e :=
  matched_iff check_b867e2a67988_10 e
example : tests check_b867e2a67988_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十七条（节选）　承担行政执法职责的部门应当开展文明行为促进法律法规的普法宣传教育，
同一记录办理事项核对
-/
def check_693b3424b1c4_27 : Rule :=
  ⟨"承担行政执法职责的部门应当", false, .actCarryOut, "文明行为促进法律法规的普法宣传教育"⟩
theorem rule_693b3424b1c4_27 (e : Evidence) :
    review check_693b3424b1c4_27 e = .matched ↔ backed check_693b3424b1c4_27 e :=
  matched_iff check_693b3424b1c4_27 e
example : tests check_693b3424b1c4_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三十三条（节选）　全市应当设立统一的投诉举报平台，
同一记录办理事项核对
-/
def check_693b3424b1c4_33 : Rule :=
  ⟨"全市应当", false, .actCreate, "统一的投诉举报平台"⟩
theorem rule_693b3424b1c4_33 (e : Evidence) :
    review check_693b3424b1c4_33 e = .matched ↔ backed check_693b3424b1c4_33 e :=
  matched_iff check_693b3424b1c4_33 e
example : tests check_693b3424b1c4_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第三条（节选）　发展旅游业应当遵循旅游资源开发、利用与保护并重，
同一记录办理事项核对
-/
def check_664afed4335e_3 : Rule :=
  ⟨"发展旅游业应当", false, .actFollow, "旅游资源开发、利用与保护并重"⟩
theorem rule_664afed4335e_3 (e : Evidence) :
    review check_664afed4335e_3 e = .matched ↔ backed check_664afed4335e_3 e :=
  matched_iff check_664afed4335e_3 e
example : tests check_664afed4335e_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第四条（节选）　其他部门所属的气象台站，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_0b71e1d3bd4a_4 : Rule :=
  ⟨"其他部门所属的气象台站，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_0b71e1d3bd4a_4 (e : Evidence) :
    review check_0b71e1d3bd4a_4 e = .matched ↔ backed check_0b71e1d3bd4a_4 e :=
  matched_iff check_0b71e1d3bd4a_4 e
example : tests check_0b71e1d3bd4a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十六条（节选）　依法应当编制水土保持方案的生产建设项目在施工过程中，
同一记录办理事项核对
-/
def check_15edd20c3e19_16 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目在施工过程中"⟩
theorem rule_15edd20c3e19_16 (e : Evidence) :
    review check_15edd20c3e19_16 e = .matched ↔ backed check_15edd20c3e19_16 e :=
  matched_iff check_15edd20c3e19_16 e
example : tests check_15edd20c3e19_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第二十四条（节选）　燃气经营者或者燃气用户对燃气计量数据发生异议时，双方可以申请法定计量检定机构进行检定，
同一记录可选事项核对
-/
def check_88d370355f8e_24 : Rule :=
  ⟨"燃气经营者或者燃气用户对燃气计量数据发生异议时，双方可以", true, .actApplyFor, "法定计量检定机构进行检定"⟩
theorem rule_88d370355f8e_24 (e : Evidence) :
    review check_88d370355f8e_24 e = .matched ↔ backed check_88d370355f8e_24 e :=
  matched_iff check_88d370355f8e_24 e
example : tests check_88d370355f8e_24 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十条（节选）　市属新闻媒体应当安排一定时段与版面，
同一记录办理事项核对
-/
def check_0efe65f382f1_30 : Rule :=
  ⟨"市属新闻媒体应当", false, .actArrange, "一定时段与版面"⟩
theorem rule_0efe65f382f1_30 (e : Evidence) :
    review check_0efe65f382f1_30 e = .matched ↔ backed check_0efe65f382f1_30 e :=
  matched_iff check_0efe65f382f1_30 e
example : tests check_0efe65f382f1_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十二条（节选）　平安建设（社会治理）领导小组应当组织协调人民法院、司法行政部门、仲裁机构等单位，
同一记录办理事项核对
-/
def check_926fa9078f70_42 : Rule :=
  ⟨"平安建设（社会治理）领导小组应当", false, .actOrganize, "协调人民法院、司法行政部门、仲裁机构等单位"⟩
theorem rule_926fa9078f70_42 (e : Evidence) :
    review check_926fa9078f70_42 e = .matched ↔ backed check_926fa9078f70_42 e :=
  matched_iff check_926fa9078f70_42 e
example : tests check_926fa9078f70_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十七条（节选）　社会治理应当落实属地管理、谁主管谁负责的原则。
同一记录办理事项核对
-/
def check_926fa9078f70_57 : Rule :=
  ⟨"社会治理应当", false, .actImplement, "属地管理、谁主管谁负责的原则"⟩
theorem rule_926fa9078f70_57 (e : Evidence) :
    review check_926fa9078f70_57 e = .matched ↔ backed check_926fa9078f70_57 e :=
  matched_iff check_926fa9078f70_57 e
example : tests check_926fa9078f70_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十条（节选）　网络信息内容服务平台应当履行网络信息内容管理主体责任，
同一记录办理事项核对
-/
def check_fd355c1b82ca_10 : Rule :=
  ⟨"网络信息内容服务平台应当", false, .actFulfill, "网络信息内容管理主体责任"⟩
theorem rule_fd355c1b82ca_10 (e : Evidence) :
    review check_fd355c1b82ca_10 e = .matched ↔ backed check_fd355c1b82ca_10 e :=
  matched_iff check_fd355c1b82ca_10 e
example : tests check_fd355c1b82ca_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十二条（节选）　街道办事处应当完善辖区优化营商环境配套服务措施，
同一记录办理事项核对
-/
def check_f0d140b1bfe4_22 : Rule :=
  ⟨"街道办事处应当", false, .actImprove, "辖区优化营商环境配套服务措施"⟩
theorem rule_f0d140b1bfe4_22 (e : Evidence) :
    review check_f0d140b1bfe4_22 e = .matched ↔ backed check_f0d140b1bfe4_22 e :=
  matched_iff check_f0d140b1bfe4_22 e
example : tests check_f0d140b1bfe4_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第四条（节选）　市、长城所在地旗县区人民政府制定国民经济和社会发展规划、国土空间规划和相关专项规划，应当落实国家、自治区长城保护总体规划规定的保护措施。
同一记录办理事项核对
-/
def check_c3a324e72b22_4 : Rule :=
  ⟨"市、长城所在地旗县区人民政府制定国民经济和社会发展规划、国土空间规划和相关专项规划，应当", false, .actImplement, "国家、自治区长城保护总体规划规定的保护措施"⟩
theorem rule_c3a324e72b22_4 (e : Evidence) :
    review check_c3a324e72b22_4 e = .matched ↔ backed check_c3a324e72b22_4 e :=
  matched_iff check_c3a324e72b22_4 e
example : tests check_c3a324e72b22_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
