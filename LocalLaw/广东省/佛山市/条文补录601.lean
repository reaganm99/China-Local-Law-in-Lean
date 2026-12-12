import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第十六条（节选）　采用书面或者信息化方式表决事项的，应当将拟表决事项公开征求全体业主意见，并将征求意见结果在物业管理区域显著位置和信息化系统公示三十日以上。
条件下的两项义务
-/
def check_d79d5dd38fd4_16 : Branch := ⟨.dd, "采用书面或者信息化方式表决事项的", "", "将拟表决事项公开征求全体业主意见", "将征求意见结果在物业管理区域显著位置和信息化系统公示三十日以上"⟩
theorem rule_d79d5dd38fd4_16 (e) :
    evaluate check_d79d5dd38fd4_16 e = .opposed ↔ Violated check_d79d5dd38fd4_16 e :=
  conflict_iff _ _
example : tests check_d79d5dd38fd4_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第二十五条（节选）　不按时移交的，新一届业主委员会应当申请街道办事处、镇人民政府督促其移交；
分句条件义务
-/
def check_d79d5dd38fd4_25 : Branch := ⟨.d, "不按时移交的", "新一届业主委员会", "申请街道办事处、镇人民政府督促其移交", ""⟩
theorem rule_d79d5dd38fd4_25 (e) :
    evaluate check_d79d5dd38fd4_25 e = .opposed ↔ Violated check_d79d5dd38fd4_25 e :=
  conflict_iff _ _
example : tests check_d79d5dd38fd4_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十条（节选）　镇人民政府依法组织编制有关规划的，应当落实农村养老服务设施用地布局、建设要求等，并根据本地养老服务需求在人口聚集地、中心村等规划养老服务设施。
条件下的两项义务
-/
def check_cb2e96c044b7_10 : Branch := ⟨.dd, "镇人民政府依法组织编制有关规划的", "", "落实农村养老服务设施用地布局、建设要求等", "根据本地养老服务需求在人口聚集地、中心村等规划养老服务设施"⟩
theorem rule_cb2e96c044b7_10 (e) :
    evaluate check_cb2e96c044b7_10 e = .opposed ↔ Violated check_cb2e96c044b7_10 e :=
  conflict_iff _ _
example : tests check_cb2e96c044b7_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十一条（节选）　市、区人民政府在编制土地利用年度计划时，应当根据国土空间规划，优先保障养老服务设施建设用地。
分句条件义务
-/
def check_cb2e96c044b7_11 : Branch := ⟨.d, "市、区人民政府在编制土地利用年度计划时", "", "根据国土空间规划，优先保障养老服务设施建设用地", ""⟩
theorem rule_cb2e96c044b7_11 (e) :
    evaluate check_cb2e96c044b7_11 e = .opposed ↔ Violated check_cb2e96c044b7_11 e :=
  conflict_iff _ _
example : tests check_cb2e96c044b7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十一条（节选）　养老服务组织应当建立健全培训制度，不得招录有歧视、侮辱、虐待、遗弃老年人等严重违规失信行为的人员从事养老服务工作；
义务与禁止
-/
def check_cb2e96c044b7_51 : Branch := ⟨.db, "", "养老服务组织", "建立健全培训制度", "招录有歧视、侮辱、虐待、遗弃老年人等严重违规失信行为的人员从事养老服务工作"⟩
theorem rule_cb2e96c044b7_51 (e) :
    evaluate check_cb2e96c044b7_51 e = .opposed ↔ Violated check_cb2e96c044b7_51 e :=
  conflict_iff _ _
example : tests check_cb2e96c044b7_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十五条（节选）　设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益的，应当通过论证会、听证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_2dca31dee04a_15 : Branch := ⟨.dd, "设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益的", "", "通过论证会、听证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_2dca31dee04a_15 (e) :
    evaluate check_2dca31dee04a_15 e = .opposed ↔ Violated check_2dca31dee04a_15 e :=
  conflict_iff _ _
example : tests check_2dca31dee04a_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第十五条（节选）　市、区人民政府依法征收土地及房屋时，应当对拟征收地块的历史文化街区和历史建筑的普查情况进行核实，并完成普查工作；
条件下的两项义务
-/
def check_998ca2410280_15 : Branch := ⟨.dd, "市、区人民政府依法征收土地及房屋时", "", "对拟征收地块的历史文化街区和历史建筑的普查情况进行核实", "完成普查工作"⟩
theorem rule_998ca2410280_15 (e) :
    evaluate check_998ca2410280_15 e = .opposed ↔ Violated check_998ca2410280_15 e :=
  conflict_iff _ _
example : tests check_998ca2410280_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第八条（节选）　属于工业危险废物的，应当通过国家危险废物信息管理系统申报。
分句条件义务
-/
def check_db5909ecc6ec_8 : Branch := ⟨.d, "属于工业危险废物的", "", "通过国家危险废物信息管理系统申报", ""⟩
theorem rule_db5909ecc6ec_8 (e) :
    evaluate check_db5909ecc6ec_8 e = .opposed ↔ Violated check_db5909ecc6ec_8 e :=
  conflict_iff _ _
example : tests check_db5909ecc6ec_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十四条（节选）　没有国家、行业或者地方污染控制标准或者技术规范的，应当根据有关规定进行环境风险影响分析，根据分析结果在相关产物中标注有害成分。
分句条件义务
-/
def check_db5909ecc6ec_14 : Branch := ⟨.d, "没有国家、行业或者地方污染控制标准或者技术规范的", "", "根据有关规定进行环境风险影响分析，根据分析结果在相关产物中标注有害成分", ""⟩
theorem rule_db5909ecc6ec_14 (e) :
    evaluate check_db5909ecc6ec_14 e = .opposed ↔ Violated check_db5909ecc6ec_14 e :=
  conflict_iff _ _
example : tests check_db5909ecc6ec_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十三条（节选）　超过三个月的，应当采取绿化、铺装或者遮盖等有效扬尘污染防治措施。
分句条件义务
-/
def check_c1a3000fc9b2_23 : Branch := ⟨.d, "超过三个月的", "", "采取绿化、铺装或者遮盖等有效扬尘污染防治措施", ""⟩
theorem rule_c1a3000fc9b2_23 (e) :
    evaluate check_c1a3000fc9b2_23 e = .opposed ↔ Violated check_c1a3000fc9b2_23 e :=
  conflict_iff _ _
example : tests check_c1a3000fc9b2_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第二十二条（节选）　各区人民政府或者其授权部门以特许经营、政府购买服务等方式确定公共排水设施的维护运营单位的，应当签订维护运营合同，并报市排水主管部门备案。
条件下的两项义务
-/
def check_a285240b510d_22 : Branch := ⟨.dd, "各区人民政府或者其授权部门以特许经营、政府购买服务等方式确定公共排水设施的维护运营单位的", "", "签订维护运营合同", "报市排水主管部门备案"⟩
theorem rule_a285240b510d_22 (e) :
    evaluate check_a285240b510d_22 e = .opposed ↔ Violated check_a285240b510d_22 e :=
  conflict_iff _ _
example : tests check_a285240b510d_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第三十二条（节选）　已经或者可能造成跨行政区域河涌水污染的，事件发生地生态环境主管部门应当及时通报相邻区域同级生态环境主管部门，并向本级人民政府提出向相邻区域人民政府通报的建议。
条件下的两项义务
-/
def check_a0cb29cc9591_32 : Branch := ⟨.dd, "已经或者可能造成跨行政区域河涌水污染的", "事件发生地生态环境主管部门", "及时通报相邻区域同级生态环境主管部门", "向本级人民政府提出向相邻区域人民政府通报的建议"⟩
theorem rule_a0cb29cc9591_32 (e) :
    evaluate check_a0cb29cc9591_32 e = .opposed ↔ Violated check_a0cb29cc9591_32 e :=
  conflict_iff _ _
example : tests check_a0cb29cc9591_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十七条（节选）　各级人民政府及相关部门、人民法院、人民检察院、人民团体等矛盾纠纷化解单位收到当事人化解矛盾纠纷申请后，应当按照职责及时予以处理；
分句条件义务
-/
def check_2c8d2bc94a76_17 : Branch := ⟨.d, "各级人民政府及相关部门、人民法院、人民检察院、人民团体等矛盾纠纷化解单位收到当事人化解矛盾纠纷申请后", "", "按照职责及时予以处理", ""⟩
theorem rule_2c8d2bc94a76_17 (e) :
    evaluate check_2c8d2bc94a76_17 e = .opposed ↔ Violated check_2c8d2bc94a76_17 e :=
  conflict_iff _ _
example : tests check_2c8d2bc94a76_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第九条（节选）　改建、扩建和养护维修道路或者公共场地时，建设单位应当对原有窨井盖采取保护措施，不得损坏和埋压窨井盖；
条件下的义务与禁止
-/
def check_180ad57e456b_9 : Branch := ⟨.db, "改建、扩建和养护维修道路或者公共场地时", "建设单位", "对原有窨井盖采取保护措施", "损坏和埋压窨井盖"⟩
theorem rule_180ad57e456b_9 (e) :
    evaluate check_180ad57e456b_9 e = .opposed ↔ Violated check_180ad57e456b_9 e :=
  conflict_iff _ _
example : tests check_180ad57e456b_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第十三条（节选）　政务服务热线收到诉求后，应当及时移交窨井盖安全管理责任人、行业主管部门进行处理；
分句条件义务
-/
def check_180ad57e456b_13 : Branch := ⟨.d, "政务服务热线收到诉求后", "", "及时移交窨井盖安全管理责任人、行业主管部门进行处理", ""⟩
theorem rule_180ad57e456b_13 (e) :
    evaluate check_180ad57e456b_13 e = .opposed ↔ Violated check_180ad57e456b_13 e :=
  conflict_iff _ _
example : tests check_180ad57e456b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第十七条（节选）　安全责任人发现经营性自建房存在使用安全隐患的，应当及时落实经营性自建房使用安全应急预案有关措施，并告知村民委员会、居民委员会以及属地镇人民政府、街道办事处。
条件下的两项义务
-/
def check_e9b4d559a1b3_17 : Branch := ⟨.dd, "安全责任人发现经营性自建房存在使用安全隐患的", "", "及时落实经营性自建房使用安全应急预案有关措施", "告知村民委员会、居民委员会以及属地镇人民政府、街道办事处"⟩
theorem rule_e9b4d559a1b3_17 (e) :
    evaluate check_e9b4d559a1b3_17 e = .opposed ↔ Violated check_e9b4d559a1b3_17 e :=
  conflict_iff _ _
example : tests check_e9b4d559a1b3_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第十八条（节选）　经营性自建房维修加固工程竣工后，应当依法组织竣工验收，并将验收结果及时告知镇人民政府、街道办事处。
条件下的两项义务
-/
def check_e9b4d559a1b3_18 : Branch := ⟨.dd, "经营性自建房维修加固工程竣工后", "", "依法组织竣工验收", "将验收结果及时告知镇人民政府、街道办事处"⟩
theorem rule_e9b4d559a1b3_18 (e) :
    evaluate check_e9b4d559a1b3_18 e = .opposed ↔ Violated check_e9b4d559a1b3_18 e :=
  conflict_iff _ _
example : tests check_e9b4d559a1b3_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第十九条（节选）　安全责任人因安全隐患排查治理、应急处置等需要合理利用自建房共用部位、共用设施设备的，相关权利人应当提供便利，不得拒绝或者阻挠相关危险房屋治理措施的实施。
条件下的义务与禁止
-/
def check_e9b4d559a1b3_19 : Branch := ⟨.db, "安全责任人因安全隐患排查治理、应急处置等需要合理利用自建房共用部位、共用设施设备的", "相关权利人", "提供便利", "拒绝或者阻挠相关危险房屋治理措施的实施"⟩
theorem rule_e9b4d559a1b3_19 (e) :
    evaluate check_e9b4d559a1b3_19 e = .opposed ↔ Violated check_e9b4d559a1b3_19 e :=
  conflict_iff _ _
example : tests check_e9b4d559a1b3_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十八条（节选）　居所报送人发现治安安全隐患和居所内有涉嫌违法犯罪活动或者犯罪嫌疑人的，应当及时报告公安机关，并配合公安机关查处。
条件下的两项义务
-/
def check_3f45855cd70b_18 : Branch := ⟨.dd, "居所报送人发现治安安全隐患和居所内有涉嫌违法犯罪活动或者犯罪嫌疑人的", "", "及时报告公安机关", "配合公安机关查处"⟩
theorem rule_3f45855cd70b_18 (e) :
    evaluate check_3f45855cd70b_18 e = .opposed ↔ Violated check_3f45855cd70b_18 e :=
  conflict_iff _ _
example : tests check_3f45855cd70b_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
