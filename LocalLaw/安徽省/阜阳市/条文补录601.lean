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

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十五条（节选）　人民法院、人民检察院和公安机关在办理涉企案件时，应当依法严格区分经济犯罪与经济纠纷，防止将经济纠纷作为犯罪处理。
分句条件义务
-/
def check_3c6a2eefc720_45 : Branch := ⟨.d, "人民法院、人民检察院和公安机关在办理涉企案件时", "", "依法严格区分经济犯罪与经济纠纷，防止将经济纠纷作为犯罪处理", ""⟩
theorem rule_3c6a2eefc720_45 (e) :
    evaluate check_3c6a2eefc720_45 e = .opposed ↔ Violated check_3c6a2eefc720_45 e :=
  conflict_iff _ _
example : tests check_3c6a2eefc720_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十八条（节选）　对存在损害营商环境行为的，市、县（市、区）人民政府优化营商环境工作主管部门或者有关部门应当督促同级政府部门或者下级人民政府及有关部门改正；
分句条件义务
-/
def check_3c6a2eefc720_48 : Branch := ⟨.d, "对存在损害营商环境行为的", "市、县（市、区）人民政府优化营商环境工作主管部门或者有关部门", "督促同级政府部门或者下级人民政府及有关部门改正", ""⟩
theorem rule_3c6a2eefc720_48 (e) :
    evaluate check_3c6a2eefc720_48 e = .opposed ↔ Violated check_3c6a2eefc720_48 e :=
  conflict_iff _ _
example : tests check_3c6a2eefc720_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第二十三条（节选）　验收合格的，专业经营单位应当进行维护管理；
分句条件义务
-/
def check_abd2098a1b60_23 : Branch := ⟨.d, "验收合格的", "专业经营单位", "进行维护管理", ""⟩
theorem rule_abd2098a1b60_23 (e) :
    evaluate check_abd2098a1b60_23 e = .opposed ↔ Violated check_abd2098a1b60_23 e :=
  conflict_iff _ _
example : tests check_abd2098a1b60_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十四条（节选）　新建、改建、扩建建设项目取用地下水的，建设单位应当按照有关规定编制建设项目水资源论证报告书，依法办理取水许可审批手续。
分句条件义务
-/
def check_399ec06182be_14 : Branch := ⟨.d, "新建、改建、扩建建设项目取用地下水的", "建设单位", "按照有关规定编制建设项目水资源论证报告书，依法办理取水许可审批手续", ""⟩
theorem rule_399ec06182be_14 (e) :
    evaluate check_399ec06182be_14 e = .opposed ↔ Violated check_399ec06182be_14 e :=
  conflict_iff _ _
example : tests check_399ec06182be_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十七条（节选）　未能全部利用的，应当在处理达标后排放，防止造成地下水含水层串通或者地下水污染。
分句条件义务
-/
def check_399ec06182be_27 : Branch := ⟨.d, "未能全部利用的", "", "在处理达标后排放，防止造成地下水含水层串通或者地下水污染", ""⟩
theorem rule_399ec06182be_27 (e) :
    evaluate check_399ec06182be_27 e = .opposed ↔ Violated check_399ec06182be_27 e :=
  conflict_iff _ _
example : tests check_399ec06182be_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第九条（节选）　任何单位和个人应当尊重市容和环境卫生作业人员及其劳动，不得妨碍、阻挠其正常作业。
义务与禁止
-/
def check_9747cfaed074_9 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生作业人员及其劳动", "妨碍、阻挠其正常作业"⟩
theorem rule_9747cfaed074_9 (e) :
    evaluate check_9747cfaed074_9 e = .opposed ↔ Violated check_9747cfaed074_9 e :=
  conflict_iff _ _
example : tests check_9747cfaed074_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二十一条（节选）　任何单位和个人不得擅自挖掘城市道路或者在城市道路范围内设置障碍物、坡道，不得损坏、移动路缘石、人行道板、井盖等设施。
两项禁止
-/
def check_9747cfaed074_21 : Branch := ⟨.bb, "", "任何单位和个人", "擅自挖掘城市道路或者在城市道路范围内设置障碍物、坡道", "损坏、移动路缘石、人行道板、井盖等设施"⟩
theorem rule_9747cfaed074_21 (e) :
    evaluate check_9747cfaed074_21 e = .opposed ↔ Violated check_9747cfaed074_21 e :=
  conflict_iff _ _
example : tests check_9747cfaed074_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二十二条（节选）　对现有不符合城市容貌标准的，应当逐步改造或者拆除；
分句条件义务
-/
def check_9747cfaed074_22 : Branch := ⟨.d, "对现有不符合城市容貌标准的", "", "逐步改造或者拆除", ""⟩
theorem rule_9747cfaed074_22 (e) :
    evaluate check_9747cfaed074_22 e = .opposed ↔ Violated check_9747cfaed074_22 e :=
  conflict_iff _ _
example : tests check_9747cfaed074_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十一条（节选）　任何单位和个人不得擅自占用规划确定的城市环境卫生设施用地，不得损坏、占用、拆除、迁移、闲置城市环境卫生设施。
两项禁止
-/
def check_9747cfaed074_31 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用规划确定的城市环境卫生设施用地", "损坏、占用、拆除、迁移、闲置城市环境卫生设施"⟩
theorem rule_9747cfaed074_31 (e) :
    evaluate check_9747cfaed074_31 e = .opposed ↔ Violated check_9747cfaed074_31 e :=
  conflict_iff _ _
example : tests check_9747cfaed074_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第三十一条（节选）　公共排水设施因发生管道破裂、堵塞、塌陷等故障需要挖掘道路、移植树木进行抢修的，维护运营单位应当及时告知市政、园林、公安机关交通管理等部门，并按照规定办理相关手续。
条件下的两项义务
-/
def check_7cad9ed62e72_31 : Branch := ⟨.dd, "公共排水设施因发生管道破裂、堵塞、塌陷等故障需要挖掘道路、移植树木进行抢修的", "维护运营单位", "及时告知市政、园林、公安机关交通管理等部门", "按照规定办理相关手续"⟩
theorem rule_7cad9ed62e72_31 (e) :
    evaluate check_7cad9ed62e72_31 e = .opposed ↔ Violated check_7cad9ed62e72_31 e :=
  conflict_iff _ _
example : tests check_7cad9ed62e72_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第十一条（节选）　电梯安装、重大修理、改造完成并经监督检验合格后，施工单位应当将随附文件、技术资料、钥匙等移交给电梯使用单位，办理交付手续。
分句条件义务
-/
def check_c3bd49e4f748_11 : Branch := ⟨.d, "电梯安装、重大修理、改造完成并经监督检验合格后", "施工单位", "将随附文件、技术资料、钥匙等移交给电梯使用单位，办理交付手续", ""⟩
theorem rule_c3bd49e4f748_11 (e) :
    evaluate check_c3bd49e4f748_11 e = .opposed ↔ Violated check_c3bd49e4f748_11 e :=
  conflict_iff _ _
example : tests check_c3bd49e4f748_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文节选
第五条（节选）　制止无效的，应当及时报告所在地县（市、区）人民政府市场监管部门。
分句条件义务
-/
def check_b8af5bcee49b_5 : Branch := ⟨.d, "制止无效的", "", "及时报告所在地县（市、区）人民政府市场监管部门", ""⟩
theorem rule_b8af5bcee49b_5 (e) :
    evaluate check_b8af5bcee49b_5 e = .opposed ↔ Violated check_b8af5bcee49b_5 e :=
  conflict_iff _ _
example : tests check_b8af5bcee49b_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十三条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和供水、卫生健康、水行政等部门；
条件下的两项义务
-/
def check_52420e97313a_23 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和供水、卫生健康、水行政等部门"⟩
theorem rule_52420e97313a_23 (e) :
    evaluate check_52420e97313a_23 e = .opposed ↔ Violated check_52420e97313a_23 e :=
  conflict_iff _ _
example : tests check_52420e97313a_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十九条（节选）　市、县（市、区）人民政府在每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当将饮用水水源保护状况列为报告事项，并向社会公开。
条件下的两项义务
-/
def check_52420e97313a_29 : Branch := ⟨.dd, "市、县（市、区）人民政府在每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "将饮用水水源保护状况列为报告事项", "向社会公开"⟩
theorem rule_52420e97313a_29 (e) :
    evaluate check_52420e97313a_29 e = .opposed ↔ Violated check_52420e97313a_29 e :=
  conflict_iff _ _
example : tests check_52420e97313a_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
