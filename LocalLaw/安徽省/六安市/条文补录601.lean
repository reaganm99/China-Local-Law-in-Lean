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

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第十九条（节选）　常务委员会分组审议法规案时，应当全文宣读法规草案或者法规草案修改稿；
分句条件义务
-/
def check_db41dffc243e_19 : Branch := ⟨.d, "常务委员会分组审议法规案时", "", "全文宣读法规草案或者法规草案修改稿", ""⟩
theorem rule_db41dffc243e_19 (e) :
    evaluate check_db41dffc243e_19 e = .opposed ↔ Violated check_db41dffc243e_19 e :=
  conflict_iff _ _
example : tests check_db41dffc243e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_48e94eece620_10 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_48e94eece620_10 (e) :
    evaluate check_48e94eece620_10 e = .opposed ↔ Violated check_48e94eece620_10 e :=
  conflict_iff _ _
example : tests check_48e94eece620_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第七条（节选）　相应事项的行政管理职责未一并划转的，原有关行政管理部门应当依法继续履行。
分句条件义务
-/
def check_dd412df72c76_7 : Branch := ⟨.d, "相应事项的行政管理职责未一并划转的", "原有关行政管理部门", "依法继续履行", ""⟩
theorem rule_dd412df72c76_7 (e) :
    evaluate check_dd412df72c76_7 e = .opposed ↔ Violated check_dd412df72c76_7 e :=
  conflict_iff _ _
example : tests check_dd412df72c76_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第八条（节选）　城市管理行政执法部门与其他行政管理部门因执法权限或者其他事项发生争议的，应当协商解决；
分句条件义务
-/
def check_dd412df72c76_8 : Branch := ⟨.d, "城市管理行政执法部门与其他行政管理部门因执法权限或者其他事项发生争议的", "", "协商解决", ""⟩
theorem rule_dd412df72c76_8 (e) :
    evaluate check_dd412df72c76_8 e = .opposed ↔ Violated check_dd412df72c76_8 e :=
  conflict_iff _ _
example : tests check_dd412df72c76_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第十四条（节选）　当事人不在场的，应当邀请有关基层组织代表、所在单位代表、无利害关系见证人签名或者盖章。
分句条件义务
-/
def check_dd412df72c76_14 : Branch := ⟨.d, "当事人不在场的", "", "邀请有关基层组织代表、所在单位代表、无利害关系见证人签名或者盖章", ""⟩
theorem rule_dd412df72c76_14 (e) :
    evaluate check_dd412df72c76_14 e = .opposed ↔ Violated check_dd412df72c76_14 e :=
  conflict_iff _ _
example : tests check_dd412df72c76_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第十七条（节选）　逾期未处理的，应当及时作出解除查封、扣押的决定。
分句条件义务
-/
def check_dd412df72c76_17 : Branch := ⟨.d, "逾期未处理的", "", "及时作出解除查封、扣押的决定", ""⟩
theorem rule_dd412df72c76_17 (e) :
    evaluate check_dd412df72c76_17 e = .opposed ↔ Violated check_dd412df72c76_17 e :=
  conflict_iff _ _
example : tests check_dd412df72c76_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第二十四条（节选）　造成绿化损毁的，园林绿化管理机构应当按照有关规定督促采取补救措施。
分句条件义务
-/
def check_82f56865cb01_24 : Branch := ⟨.d, "造成绿化损毁的", "园林绿化管理机构", "按照有关规定督促采取补救措施", ""⟩
theorem rule_82f56865cb01_24 (e) :
    evaluate check_82f56865cb01_24 e = .opposed ↔ Violated check_82f56865cb01_24 e :=
  conflict_iff _ _
example : tests check_82f56865cb01_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第九条（节选）　编制国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划时，应当纳入海绵城市建设有关要求和内容，并将雨水年径流总量控制率作为刚性控制指标。
条件下的两项义务
-/
def check_f5a665315370_9 : Branch := ⟨.dd, "编制国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划时", "", "纳入海绵城市建设有关要求和内容", "将雨水年径流总量控制率作为刚性控制指标"⟩
theorem rule_f5a665315370_9 (e) :
    evaluate check_f5a665315370_9 e = .opposed ↔ Violated check_f5a665315370_9 e :=
  conflict_iff _ _
example : tests check_f5a665315370_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第十六条（节选）　施工单位应当按照施工图设计文件以及海绵城市建设技术标准和规范进行施工，不得擅自取消、降低或者削减设计文件中海绵城市设施的具体功能、标准等内容。
义务与禁止
-/
def check_f5a665315370_16 : Branch := ⟨.db, "", "施工单位", "按照施工图设计文件以及海绵城市建设技术标准和规范进行施工", "擅自取消、降低或者削减设计文件中海绵城市设施的具体功能、标准等内容"⟩
theorem rule_f5a665315370_16 (e) :
    evaluate check_f5a665315370_16 e = .opposed ↔ Violated check_f5a665315370_16 e :=
  conflict_iff _ _
example : tests check_f5a665315370_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第十九条（节选）　建设单位通过公开招投标的方式选聘前期物业服务企业的，应当在发布招标公告十日前，按照规定告知物业项目所在地的县级人民政府物业管理行政主管部门。
分句条件义务
-/
def check_f884e4c798b8_19 : Branch := ⟨.d, "建设单位通过公开招投标的方式选聘前期物业服务企业的", "", "在发布招标公告十日前，按照规定告知物业项目所在地的县级人民政府物业管理行政主管部门", ""⟩
theorem rule_f884e4c798b8_19 (e) :
    evaluate check_f884e4c798b8_19 e = .opposed ↔ Violated check_f884e4c798b8_19 e :=
  conflict_iff _ _
example : tests check_f884e4c798b8_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十一条（节选）　建设单位在装修时，应当征求物业服务企业的意见。
分句条件义务
-/
def check_f884e4c798b8_21 : Branch := ⟨.d, "建设单位在装修时", "", "征求物业服务企业的意见", ""⟩
theorem rule_f884e4c798b8_21 (e) :
    evaluate check_f884e4c798b8_21 e = .opposed ↔ Violated check_f884e4c798b8_21 e :=
  conflict_iff _ _
example : tests check_f884e4c798b8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十三条（节选）　未进行承接查验的，不得交付使用。
分句条件禁止
-/
def check_f884e4c798b8_23 : Branch := ⟨.b, "未进行承接查验的", "", "交付使用", ""⟩
theorem rule_f884e4c798b8_23 (e) :
    evaluate check_f884e4c798b8_23 e = .opposed ↔ Violated check_f884e4c798b8_23 e :=
  conflict_iff _ _
example : tests check_f884e4c798b8_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十九条（节选）　物业服务企业更换物业项目负责人的，应当书面告知县级人民政府物业管理行政主管部门和街道办事处、乡镇人民政府，并在物业管理区域内显著位置公示。
条件下的两项义务
-/
def check_f884e4c798b8_29 : Branch := ⟨.dd, "物业服务企业更换物业项目负责人的", "", "书面告知县级人民政府物业管理行政主管部门和街道办事处、乡镇人民政府", "在物业管理区域内显著位置公示"⟩
theorem rule_f884e4c798b8_29 (e) :
    evaluate check_f884e4c798b8_29 e = .opposed ↔ Violated check_f884e4c798b8_29 e :=
  conflict_iff _ _
example : tests check_f884e4c798b8_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
