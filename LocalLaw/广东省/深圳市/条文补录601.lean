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

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十八条（节选）　义工服务组织应当根据法律、法规以及义工服务组织章程的规定开展活动，不得从事营利性活动。
义务与禁止
-/
def check_859ead5dff3e_18 : Branch := ⟨.db, "", "义工服务组织", "根据法律、法规以及义工服务组织章程的规定开展活动", "从事营利性活动"⟩
theorem rule_859ead5dff3e_18 (e) :
    evaluate check_859ead5dff3e_18 e = .opposed ↔ Violated check_859ead5dff3e_18 e :=
  conflict_iff _ _
example : tests check_859ead5dff3e_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十九条（节选）　招募时，应当以适当的方式公告义工服务计划。
分句条件义务
-/
def check_859ead5dff3e_19 : Branch := ⟨.d, "招募时", "", "以适当的方式公告义工服务计划", ""⟩
theorem rule_859ead5dff3e_19 (e) :
    evaluate check_859ead5dff3e_19 e = .opposed ↔ Violated check_859ead5dff3e_19 e :=
  conflict_iff _ _
example : tests check_859ead5dff3e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第三十四条（节选）　义工服务组织工作人员在工作中有徇私舞弊、挪用公款等违法行为的，应当依法承担相应的法律责任；
分句条件义务
-/
def check_859ead5dff3e_34 : Branch := ⟨.d, "义工服务组织工作人员在工作中有徇私舞弊、挪用公款等违法行为的", "", "依法承担相应的法律责任", ""⟩
theorem rule_859ead5dff3e_34 (e) :
    evaluate check_859ead5dff3e_34 e = .opposed ↔ Violated check_859ead5dff3e_34 e :=
  conflict_iff _ _
example : tests check_859ead5dff3e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第十九条（节选）　承办单位答复代表应当实事求是，不得弄虚作假或者隐瞒事实。
义务与禁止
-/
def check_abd9cb42a643_19 : Branch := ⟨.db, "", "承办单位答复代表", "实事求是", "弄虚作假或者隐瞒事实"⟩
theorem rule_abd9cb42a643_19 (e) :
    evaluate check_abd9cb42a643_19 e = .opposed ↔ Violated check_abd9cb42a643_19 e :=
  conflict_iff _ _
example : tests check_abd9cb42a643_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二十三条（节选）　重新办理答复后代表仍然不满意的，承办单位应当向交办单位书面报告有关情况；
分句条件义务
-/
def check_abd9cb42a643_23 : Branch := ⟨.d, "重新办理答复后代表仍然不满意的", "承办单位", "向交办单位书面报告有关情况", ""⟩
theorem rule_abd9cb42a643_23 (e) :
    evaluate check_abd9cb42a643_23 e = .opposed ↔ Violated check_abd9cb42a643_23 e :=
  conflict_iff _ _
example : tests check_abd9cb42a643_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十七条（节选）　市人民代表大会会议期间，计划预算委员会应当举行全体会议，并根据市人民代表大会的审议意见向主席团提出计划草案、预算草案审查结果的报告。
条件下的两项义务
-/
def check_4900fe93bf39_17 : Branch := ⟨.dd, "市人民代表大会会议期间", "计划预算委员会", "举行全体会议", "根据市人民代表大会的审议意见向主席团提出计划草案、预算草案审查结果的报告"⟩
theorem rule_4900fe93bf39_17 (e) :
    evaluate check_4900fe93bf39_17 e = .opposed ↔ Violated check_4900fe93bf39_17 e :=
  conflict_iff _ _
example : tests check_4900fe93bf39_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第三十三条（节选）　常务委员会举行会议时，应当听取市人民政府关于决算草案的报告、审计工作报告和计划预算委员会关于决算草案的初审报告，并进行审议。
条件下的两项义务
-/
def check_4900fe93bf39_33 : Branch := ⟨.dd, "常务委员会举行会议时", "", "听取市人民政府关于决算草案的报告、审计工作报告和计划预算委员会关于决算草案的初审报告", "进行审议"⟩
theorem rule_4900fe93bf39_33 (e) :
    evaluate check_4900fe93bf39_33 e = .opposed ↔ Violated check_4900fe93bf39_33 e :=
  conflict_iff _ _
example : tests check_4900fe93bf39_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十五条（节选）　督办部门初审办结报告和常务委员会会议在审议办结报告时，应当邀请代表议案领衔人和有关代表列席会议；
分句条件义务
-/
def check_058c7ceaaf3c_15 : Branch := ⟨.d, "督办部门初审办结报告和常务委员会会议在审议办结报告时", "", "邀请代表议案领衔人和有关代表列席会议", ""⟩
theorem rule_058c7ceaaf3c_15 (e) :
    evaluate check_058c7ceaaf3c_15 e = .opposed ↔ Violated check_058c7ceaaf3c_15 e :=
  conflict_iff _ _
example : tests check_058c7ceaaf3c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十六条（节选）　无法出席听证会的，应当提前通知听证机构。
分句条件义务
-/
def check_4c4d338f2d56_16 : Branch := ⟨.d, "无法出席听证会的", "", "提前通知听证机构", ""⟩
theorem rule_4c4d338f2d56_16 (e) :
    evaluate check_4c4d338f2d56_16 e = .opposed ↔ Violated check_4c4d338f2d56_16 e :=
  conflict_iff _ _
example : tests check_4c4d338f2d56_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十一条（节选）　听证会开始前，工作人员应当查明已通知的陈述人是否到会，并宣布会场纪律。
条件下的两项义务
-/
def check_4c4d338f2d56_21 : Branch := ⟨.dd, "听证会开始前", "工作人员", "查明已通知的陈述人是否到会", "宣布会场纪律"⟩
theorem rule_4c4d338f2d56_21 (e) :
    evaluate check_4c4d338f2d56_21 e = .opposed ↔ Violated check_4c4d338f2d56_21 e :=
  conflict_iff _ _
example : tests check_4c4d338f2d56_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十九条（节选）　出席听证会的陈述人和旁听人员应当遵守听证会的纪律，不得有妨碍听证会秩序的行为。
义务与禁止
-/
def check_4c4d338f2d56_29 : Branch := ⟨.db, "", "出席听证会的陈述人和旁听人员", "遵守听证会的纪律", "有妨碍听证会秩序的行为"⟩
theorem rule_4c4d338f2d56_29 (e) :
    evaluate check_4c4d338f2d56_29 e = .opposed ↔ Violated check_4c4d338f2d56_29 e :=
  conflict_iff _ _
example : tests check_4c4d338f2d56_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第二十一条（节选）　接访前，应当在新闻媒体上公布时间、地点和接访内容。
分句条件义务
-/
def check_a6ad4f9b4303_21 : Branch := ⟨.d, "接访前", "", "在新闻媒体上公布时间、地点和接访内容", ""⟩
theorem rule_a6ad4f9b4303_21 (e) :
    evaluate check_a6ad4f9b4303_21 e = .opposed ↔ Violated check_a6ad4f9b4303_21 e :=
  conflict_iff _ _
example : tests check_a6ad4f9b4303_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十六条（节选）　新建公共租赁住房交付使用前，建设单位应当按照环保节能、经济适用的原则完成室内装修；
分句条件义务
-/
def check_7257f4aa1490_16 : Branch := ⟨.d, "新建公共租赁住房交付使用前", "建设单位", "按照环保节能、经济适用的原则完成室内装修", ""⟩
theorem rule_7257f4aa1490_16 (e) :
    evaluate check_7257f4aa1490_16 e = .opposed ↔ Violated check_7257f4aa1490_16 e :=
  conflict_iff _ _
example : tests check_7257f4aa1490_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十条（节选）　已配建停车场达不到改变功能后的配建停车位标准的，应当按照改变功能后的标准配建停车场或者增加停车位。
分句条件义务
-/
def check_e77d893e5646_10 : Branch := ⟨.d, "已配建停车场达不到改变功能后的配建停车位标准的", "", "按照改变功能后的标准配建停车场或者增加停车位", ""⟩
theorem rule_e77d893e5646_10 (e) :
    evaluate check_e77d893e5646_10 e = .opposed ↔ Violated check_e77d893e5646_10 e :=
  conflict_iff _ _
example : tests check_e77d893e5646_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十三条（节选）　设立临时经营性停车场的，应当采用公开招标的方式进行。
分句条件义务
-/
def check_e77d893e5646_13 : Branch := ⟨.d, "设立临时经营性停车场的", "", "采用公开招标的方式进行", ""⟩
theorem rule_e77d893e5646_13 (e) :
    evaluate check_e77d893e5646_13 e = .opposed ↔ Violated check_e77d893e5646_13 e :=
  conflict_iff _ _
example : tests check_e77d893e5646_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十条（节选）　如须变更或者注销的，停车场管理单位应当到有关部门办理相关的手续。
分句条件义务
-/
def check_e77d893e5646_20 : Branch := ⟨.d, "如须变更或者注销的", "停车场管理单位", "到有关部门办理相关的手续", ""⟩
theorem rule_e77d893e5646_20 (e) :
    evaluate check_e77d893e5646_20 e = .opposed ↔ Violated check_e77d893e5646_20 e :=
  conflict_iff _ _
example : tests check_e77d893e5646_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十六条（节选）　进入经营性停车场的，应当领取停放凭证，并按照规定交纳停放服务费。
条件下的两项义务
-/
def check_e77d893e5646_26 : Branch := ⟨.dd, "进入经营性停车场的", "", "领取停放凭证", "按照规定交纳停放服务费"⟩
theorem rule_e77d893e5646_26 (e) :
    evaluate check_e77d893e5646_26 e = .opposed ↔ Violated check_e77d893e5646_26 e :=
  conflict_iff _ _
example : tests check_e77d893e5646_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第三十七条（节选）　没有停车场或者停车场停车位不够时，物业管理单位应当在市公安交管部门的指导下，依法在住宅区内划定停车位。
分句条件义务
-/
def check_e77d893e5646_37 : Branch := ⟨.d, "没有停车场或者停车场停车位不够时", "物业管理单位", "在市公安交管部门的指导下，依法在住宅区内划定停车位", ""⟩
theorem rule_e77d893e5646_37 (e) :
    evaluate check_e77d893e5646_37 e = .opposed ↔ Violated check_e77d893e5646_37 e :=
  conflict_iff _ _
example : tests check_e77d893e5646_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十六条（节选）　特许经营期限届满或者特许经营权被撤销后，原经营者应当在监管部门指定的单位完成接管前，继续维持正常的经营服务。
分句条件义务
-/
def check_0549520b35d8_36 : Branch := ⟨.d, "特许经营期限届满或者特许经营权被撤销后", "原经营者", "在监管部门指定的单位完成接管前，继续维持正常的经营服务", ""⟩
theorem rule_0549520b35d8_36 (e) :
    evaluate check_0549520b35d8_36 e = .opposed ↔ Violated check_0549520b35d8_36 e :=
  conflict_iff _ _
example : tests check_0549520b35d8_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第七条（节选）　单位养犬的，应当有专门场所和安全防护设施，并确定专人负责犬只管理。
条件下的两项义务
-/
def check_34e6d804f432_7 : Branch := ⟨.dd, "单位养犬的", "", "有专门场所和安全防护设施", "确定专人负责犬只管理"⟩
theorem rule_34e6d804f432_7 (e) :
    evaluate check_34e6d804f432_7 e = .opposed ↔ Violated check_34e6d804f432_7 e :=
  conflict_iff _ _
example : tests check_34e6d804f432_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七十七条（节选）　拟设定行政许可、行政处罚、行政强制、行政收费以及其他涉及社会公众切身利益等内容的，起草单位应当通过听证会、论证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_eed50226ea34_77 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制、行政收费以及其他涉及社会公众切身利益等内容的", "起草单位", "通过听证会、论证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_eed50226ea34_77 (e) :
    evaluate check_eed50226ea34_77 e = .opposed ↔ Violated check_eed50226ea34_77 e :=
  conflict_iff _ _
example : tests check_eed50226ea34_77 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十八条（节选）　用人单位没有安排员工工作的，应当按照不低于本市最低工资标准的百分之八十支付劳动者生活费，生活费发放至企业复工、复产或者解除劳动关系为止。
分句条件义务
-/
def check_6ddc9235b69d_28 : Branch := ⟨.d, "用人单位没有安排员工工作的", "", "按照不低于本市最低工资标准的百分之八十支付劳动者生活费，生活费发放至企业复工、复产或者解除劳动关系为止", ""⟩
theorem rule_6ddc9235b69d_28 (e) :
    evaluate check_6ddc9235b69d_28 e = .opposed ↔ Violated check_6ddc9235b69d_28 e :=
  conflict_iff _ _
example : tests check_6ddc9235b69d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十二条（节选）　用人单位依法破产、解散或者被撤销进行清算时，清算组织应当依照有关法律规定的清偿顺序，首先支付欠付的员工工资。
分句条件义务
-/
def check_6ddc9235b69d_32 : Branch := ⟨.d, "用人单位依法破产、解散或者被撤销进行清算时", "清算组织", "依照有关法律规定的清偿顺序，首先支付欠付的员工工资", ""⟩
theorem rule_6ddc9235b69d_32 (e) :
    evaluate check_6ddc9235b69d_32 e = .opposed ↔ Violated check_6ddc9235b69d_32 e :=
  conflict_iff _ _
example : tests check_6ddc9235b69d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十六条（节选）　人力资源主管部门接到举报或者投诉后，应当依法处理，并将处理情况予以答复。
条件下的两项义务
-/
def check_6ddc9235b69d_46 : Branch := ⟨.dd, "人力资源主管部门接到举报或者投诉后", "", "依法处理", "将处理情况予以答复"⟩
theorem rule_6ddc9235b69d_46 (e) :
    evaluate check_6ddc9235b69d_46 e = .opposed ↔ Violated check_6ddc9235b69d_46 e :=
  conflict_iff _ _
example : tests check_6ddc9235b69d_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十六条（节选）　人力资源主管部门以及有关部门工作人员对用人单位进行工资支付监督检查时，应当遵守有关规定，并出示有效证件。
条件下的两项义务
-/
def check_6ddc9235b69d_56 : Branch := ⟨.dd, "人力资源主管部门以及有关部门工作人员对用人单位进行工资支付监督检查时", "", "遵守有关规定", "出示有效证件"⟩
theorem rule_6ddc9235b69d_56 (e) :
    evaluate check_6ddc9235b69d_56 e = .opposed ↔ Violated check_6ddc9235b69d_56 e :=
  conflict_iff _ _
example : tests check_6ddc9235b69d_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十二条（节选）　无国家安全标准的，市教育部门应当会同规划、建设部门制定有关安全规范。
分句条件义务
-/
def check_63f3a9233628_22 : Branch := ⟨.d, "无国家安全标准的", "市教育部门", "会同规划、建设部门制定有关安全规范", ""⟩
theorem rule_63f3a9233628_22 (e) :
    evaluate check_63f3a9233628_22 e = .opposed ↔ Violated check_63f3a9233628_22 e :=
  conflict_iff _ _
example : tests check_63f3a9233628_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四十条（节选）　学生在校期间，学校应当确保学习或者住宿区域通道畅通，不得封堵安全出口。
条件下的义务与禁止
-/
def check_63f3a9233628_40 : Branch := ⟨.db, "学生在校期间", "学校", "确保学习或者住宿区域通道畅通", "封堵安全出口"⟩
theorem rule_63f3a9233628_40 (e) :
    evaluate check_63f3a9233628_40 e = .opposed ↔ Violated check_63f3a9233628_40 e :=
  conflict_iff _ _
example : tests check_63f3a9233628_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十二条（节选）　发现安全隐患的，应当责成有关部门依法及时处理，并监督检查处理结果。
条件下的两项义务
-/
def check_622b7411ad0a_12 : Branch := ⟨.dd, "发现安全隐患的", "", "责成有关部门依法及时处理", "监督检查处理结果"⟩
theorem rule_622b7411ad0a_12 (e) :
    evaluate check_622b7411ad0a_12 e = .opposed ↔ Violated check_622b7411ad0a_12 e :=
  conflict_iff _ _
example : tests check_622b7411ad0a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十五条（节选）　当事人逾期不履行处理决定的，应当提出处理意见。
分句条件义务
-/
def check_622b7411ad0a_15 : Branch := ⟨.d, "当事人逾期不履行处理决定的", "", "提出处理意见", ""⟩
theorem rule_622b7411ad0a_15 (e) :
    evaluate check_622b7411ad0a_15 e = .opposed ↔ Violated check_622b7411ad0a_15 e :=
  conflict_iff _ _
example : tests check_622b7411ad0a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十条（节选）　城市道路、桥梁损坏影响通行安全时，市交通运输部门应当立即设立警示标志，并告知公安机关交通管理部门；
条件下的两项义务
-/
def check_622b7411ad0a_40 : Branch := ⟨.dd, "城市道路、桥梁损坏影响通行安全时", "市交通运输部门", "立即设立警示标志", "告知公安机关交通管理部门"⟩
theorem rule_622b7411ad0a_40 (e) :
    evaluate check_622b7411ad0a_40 e = .opposed ↔ Violated check_622b7411ad0a_40 e :=
  conflict_iff _ _
example : tests check_622b7411ad0a_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第九条（节选）　在国家机关、企业事业单位、社会团体以及其他组织设立调解工作室或者调解小组的，该国家机关、企事业单位、社会团体以及其他组织应当提供必要的工作场所，并指定工作人员负责联络和相关保障工作。
条件下的两项义务
-/
def check_121760d8b423_9 : Branch := ⟨.dd, "在国家机关、企业事业单位、社会团体以及其他组织设立调解工作室或者调解小组的", "该国家机关、企事业单位、社会团体以及其他组织", "提供必要的工作场所", "指定工作人员负责联络和相关保障工作"⟩
theorem rule_121760d8b423_9 (e) :
    evaluate check_121760d8b423_9 e = .opposed ↔ Violated check_121760d8b423_9 e :=
  conflict_iff _ _
example : tests check_121760d8b423_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第三十一条（节选）　对不符合人民防空规范和开发利用要求的，应当责令使用或者管理单位限期整改；
分句条件义务
-/
def check_e0607738a13c_31 : Branch := ⟨.d, "对不符合人民防空规范和开发利用要求的", "", "责令使用或者管理单位限期整改", ""⟩
theorem rule_e0607738a13c_31 (e) :
    evaluate check_e0607738a13c_31 e = .opposed ↔ Violated check_e0607738a13c_31 e :=
  conflict_iff _ _
example : tests check_e0607738a13c_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第三十四条（节选）　确需拆除的，应当提出补偿方案和措施，并经人民防空主管部门批准后实施。
条件下的两项义务
-/
def check_e0607738a13c_34 : Branch := ⟨.dd, "确需拆除的", "", "提出补偿方案和措施", "经人民防空主管部门批准后实施"⟩
theorem rule_e0607738a13c_34 (e) :
    evaluate check_e0607738a13c_34 e = .opposed ↔ Violated check_e0607738a13c_34 e :=
  conflict_iff _ _
example : tests check_e0607738a13c_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第三十七条（节选）　在战时，应当优先传递、发放防空警报信号。
分句条件义务
-/
def check_e0607738a13c_37 : Branch := ⟨.d, "在战时", "", "优先传递、发放防空警报信号", ""⟩
theorem rule_e0607738a13c_37 (e) :
    evaluate check_e0607738a13c_37 e = .opposed ↔ Violated check_e0607738a13c_37 e :=
  conflict_iff _ _
example : tests check_e0607738a13c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第四十九条（节选）　建设单位违反建设工程质量管理法律、法规规定的，人民防空工程质量监管部门应当责令限期改正，并依法处罚。
条件下的两项义务
-/
def check_e0607738a13c_49 : Branch := ⟨.dd, "建设单位违反建设工程质量管理法律、法规规定的", "人民防空工程质量监管部门", "责令限期改正", "依法处罚"⟩
theorem rule_e0607738a13c_49 (e) :
    evaluate check_e0607738a13c_49 e = .opposed ↔ Violated check_e0607738a13c_49 e :=
  conflict_iff _ _
example : tests check_e0607738a13c_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第八条（节选）　女职工三人以上不足二十五人且女会员不足十人的，应当在工会委员会中设立女职工委员。
分句条件义务
-/
def check_9e380eab44db_8 : Branch := ⟨.d, "女职工三人以上不足二十五人且女会员不足十人的", "", "在工会委员会中设立女职工委员", ""⟩
theorem rule_9e380eab44db_8 (e) :
    evaluate check_9e380eab44db_8 e = .opposed ↔ Violated check_9e380eab44db_8 e :=
  conflict_iff _ _
example : tests check_9e380eab44db_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十条（节选）　市、区劳动行政部门制定劳动合同示范文本时，应当事先征求同级总工会的意见；
分句条件义务
-/
def check_9e380eab44db_20 : Branch := ⟨.d, "市、区劳动行政部门制定劳动合同示范文本时", "", "事先征求同级总工会的意见", ""⟩
theorem rule_9e380eab44db_20 (e) :
    evaluate check_9e380eab44db_20 e = .opposed ↔ Violated check_9e380eab44db_20 e :=
  conflict_iff _ _
example : tests check_9e380eab44db_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二十六条（节选）　深圳市人民代表大会及其常委会制定的经济特区法规（以下简称特区法规）、设区的市法规在实施前，实施部门、机构应当制定法规实施工作方案；
分句条件义务
-/
def check_8fc50242d53c_26 : Branch := ⟨.d, "深圳市人民代表大会及其常委会制定的经济特区法规（以下简称特区法规）、设区的市法规在实施前", "实施部门、机构", "制定法规实施工作方案", ""⟩
theorem rule_8fc50242d53c_26 (e) :
    evaluate check_8fc50242d53c_26 e = .opposed ↔ Violated check_8fc50242d53c_26 e :=
  conflict_iff _ _
example : tests check_8fc50242d53c_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第九条（节选）　勘察、设计、施工、监理、检测、造价咨询、招标代理等单位及其工程建设注册执业人员违反有关法律、法规或者工程建设强制性标准的，市住房建设部门应当将其违法行为载入其信用档案，并予以公示。
条件下的两项义务
-/
def check_74ddd4c36ca9_9 : Branch := ⟨.dd, "勘察、设计、施工、监理、检测、造价咨询、招标代理等单位及其工程建设注册执业人员违反有关法律、法规或者工程建设强制性标准的", "市住房建设部门", "将其违法行为载入其信用档案", "予以公示"⟩
theorem rule_74ddd4c36ca9_9 (e) :
    evaluate check_74ddd4c36ca9_9 e = .opposed ↔ Violated check_74ddd4c36ca9_9 e :=
  conflict_iff _ _
example : tests check_74ddd4c36ca9_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第四条（节选）　不能再利用、再生利用的，应当依照有关法律、法规的规定处置。
分句条件义务
-/
def check_520bbccb31f3_4 : Branch := ⟨.d, "不能再利用、再生利用的", "", "依照有关法律、法规的规定处置", ""⟩
theorem rule_520bbccb31f3_4 (e) :
    evaluate check_520bbccb31f3_4 e = .opposed ↔ Violated check_520bbccb31f3_4 e :=
  conflict_iff _ _
example : tests check_520bbccb31f3_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十条（节选）　不能有效制止的，应当及时通知建设单位，并报告质监机构和有关部门。
条件下的两项义务
-/
def check_0fff5969e256_40 : Branch := ⟨.dd, "不能有效制止的", "", "及时通知建设单位", "报告质监机构和有关部门"⟩
theorem rule_0fff5969e256_40 (e) :
    evaluate check_0fff5969e256_40 e = .opposed ↔ Violated check_0fff5969e256_40 e :=
  conflict_iff _ _
example : tests check_0fff5969e256_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十八条（节选）　注册执业人员应当在所注册的单位执业，不得允许他人以自己的名义执业。
义务与禁止
-/
def check_0fff5969e256_48 : Branch := ⟨.db, "", "注册执业人员", "在所注册的单位执业", "允许他人以自己的名义执业"⟩
theorem rule_0fff5969e256_48 (e) :
    evaluate check_0fff5969e256_48 e = .opposed ↔ Violated check_0fff5969e256_48 e :=
  conflict_iff _ _
example : tests check_0fff5969e256_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十一条（节选）　受援人胜诉后，应当向有关机构补交实际需交纳的费用；
分句条件义务
-/
def check_f5ff2b8418a7_41 : Branch := ⟨.d, "受援人胜诉后", "", "向有关机构补交实际需交纳的费用", ""⟩
theorem rule_f5ff2b8418a7_41 (e) :
    evaluate check_f5ff2b8418a7_41 e = .opposed ↔ Violated check_f5ff2b8418a7_41 e :=
  conflict_iff _ _
example : tests check_f5ff2b8418a7_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十九条（节选）　受援人通过辅助性法律援助获得收益的，应当向法律援助机构支付所获净收益总额的百分之八；
分句条件义务
-/
def check_f5ff2b8418a7_49 : Branch := ⟨.d, "受援人通过辅助性法律援助获得收益的", "", "向法律援助机构支付所获净收益总额的百分之八", ""⟩
theorem rule_f5ff2b8418a7_49 (e) :
    evaluate check_f5ff2b8418a7_49 e = .opposed ↔ Violated check_f5ff2b8418a7_49 e :=
  conflict_iff _ _
example : tests check_f5ff2b8418a7_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十三条（节选）　船舶在航道、掉头区掉头的，应当在确保通航安全的情况下进行，并显示掉头信号。
条件下的两项义务
-/
def check_160e86615b3c_13 : Branch := ⟨.dd, "船舶在航道、掉头区掉头的", "", "在确保通航安全的情况下进行", "显示掉头信号"⟩
theorem rule_160e86615b3c_13 (e) :
    evaluate check_160e86615b3c_13 e = .opposed ↔ Violated check_160e86615b3c_13 e :=
  conflict_iff _ _
example : tests check_160e86615b3c_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十二条（节选）　船舶在停泊期间，应当留足确保船舶安全操纵的值班人员，并保持在规定的频道守听。
条件下的两项义务
-/
def check_160e86615b3c_22 : Branch := ⟨.dd, "船舶在停泊期间", "", "留足确保船舶安全操纵的值班人员", "保持在规定的频道守听"⟩
theorem rule_160e86615b3c_22 (e) :
    evaluate check_160e86615b3c_22 e = .opposed ↔ Violated check_160e86615b3c_22 e :=
  conflict_iff _ _
example : tests check_160e86615b3c_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十七条（节选）　船舶在港区、锚地、航道保护范围、通航密集区以及海事部门公布的航路内设置、构筑设施或者进行其他有可能影响通航安全活动的，应当按照规定向海事部门申请批准；
分句条件义务
-/
def check_160e86615b3c_27 : Branch := ⟨.d, "船舶在港区、锚地、航道保护范围、通航密集区以及海事部门公布的航路内设置、构筑设施或者进行其他有可能影响通航安全活动的", "", "按照规定向海事部门申请批准", ""⟩
theorem rule_160e86615b3c_27 (e) :
    evaluate check_160e86615b3c_27 e = .opposed ↔ Violated check_160e86615b3c_27 e :=
  conflict_iff _ _
example : tests check_160e86615b3c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十九条（节选）　在通航海域及其岸线范围内设置或者建造可能影响海上航行、停泊、作业安全的水上水下固定设施或者海岸工程的，应当符合国家通航安全标准和规范，并按照国家规定报海事部门批准。
条件下的两项义务
-/
def check_160e86615b3c_39 : Branch := ⟨.dd, "在通航海域及其岸线范围内设置或者建造可能影响海上航行、停泊、作业安全的水上水下固定设施或者海岸工程的", "", "符合国家通航安全标准和规范", "按照国家规定报海事部门批准"⟩
theorem rule_160e86615b3c_39 (e) :
    evaluate check_160e86615b3c_39 e = .opposed ↔ Violated check_160e86615b3c_39 e :=
  conflict_iff _ _
example : tests check_160e86615b3c_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十六条（节选）　有关部门依法滞留、扣押船舶的，应当及时向海事部门通报，并采取措施保证被滞留、扣押船舶的安全。
条件下的两项义务
-/
def check_160e86615b3c_46 : Branch := ⟨.dd, "有关部门依法滞留、扣押船舶的", "", "及时向海事部门通报", "采取措施保证被滞留、扣押船舶的安全"⟩
theorem rule_160e86615b3c_46 (e) :
    evaluate check_160e86615b3c_46 e = .opposed ↔ Violated check_160e86615b3c_46 e :=
  conflict_iff _ _
example : tests check_160e86615b3c_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十七条（节选）　海事部门发现海上交通安全隐患时，应当责令有关单位和个人立即消除或者限期消除；
分句条件义务
-/
def check_160e86615b3c_47 : Branch := ⟨.d, "海事部门发现海上交通安全隐患时", "", "责令有关单位和个人立即消除或者限期消除", ""⟩
theorem rule_160e86615b3c_47 (e) :
    evaluate check_160e86615b3c_47 e = .opposed ↔ Violated check_160e86615b3c_47 e :=
  conflict_iff _ _
example : tests check_160e86615b3c_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十条（节选）　不予受理的，应当说明理由。
分句条件义务
-/
def check_ea2de79a9e9e_20 : Branch := ⟨.d, "不予受理的", "", "说明理由", ""⟩
theorem rule_ea2de79a9e9e_20 (e) :
    evaluate check_ea2de79a9e9e_20 e = .opposed ↔ Violated check_ea2de79a9e9e_20 e :=
  conflict_iff _ _
example : tests check_ea2de79a9e9e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十八条（节选）　委托机关提出复核鉴证委托时，应当提交委托书，并说明理由和依据。
条件下的两项义务
-/
def check_ea2de79a9e9e_28 : Branch := ⟨.dd, "委托机关提出复核鉴证委托时", "", "提交委托书", "说明理由和依据"⟩
theorem rule_ea2de79a9e9e_28 (e) :
    evaluate check_ea2de79a9e9e_28 e = .opposed ↔ Violated check_ea2de79a9e9e_28 e :=
  conflict_iff _ _
example : tests check_ea2de79a9e9e_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第六十二条（节选）　社会监督员发现生活垃圾分类工作存在问题向市、区主管部门反映的，市、区主管部门应当依法及时处理，并反馈处理情况。
条件下的两项义务
-/
def check_c9757f2a337c_62 : Branch := ⟨.dd, "社会监督员发现生活垃圾分类工作存在问题向市、区主管部门反映的", "市、区主管部门", "依法及时处理", "反馈处理情况"⟩
theorem rule_c9757f2a337c_62 (e) :
    evaluate check_c9757f2a337c_62 e = .opposed ↔ Violated check_c9757f2a337c_62 e :=
  conflict_iff _ _
example : tests check_c9757f2a337c_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十八条（节选）　对举报查证属实的，应当按照有关规定予以奖励。
分句条件义务
-/
def check_dfaa6934c8e3_18 : Branch := ⟨.d, "对举报查证属实的", "", "按照有关规定予以奖励", ""⟩
theorem rule_dfaa6934c8e3_18 (e) :
    evaluate check_dfaa6934c8e3_18 e = .opposed ↔ Violated check_dfaa6934c8e3_18 e :=
  conflict_iff _ _
example : tests check_dfaa6934c8e3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第十八条（节选）　确需开采地下水和自建设施取水的，应当经过科学论证，并依法办理取水许可手续。
条件下的两项义务
-/
def check_cbe905faf8ac_18 : Branch := ⟨.dd, "确需开采地下水和自建设施取水的", "", "经过科学论证", "依法办理取水许可手续"⟩
theorem rule_cbe905faf8ac_18 (e) :
    evaluate check_cbe905faf8ac_18 e = .opposed ↔ Violated check_cbe905faf8ac_18 e :=
  conflict_iff _ _
example : tests check_cbe905faf8ac_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十一条（节选）　生产性废旧金属、报废机动车回收企业在收购生产性废旧金属、报废机动车时，应当对出售者进行审核登记，并按月向公安机关报送登记资料。
条件下的两项义务
-/
def check_b8df6aa54308_21 : Branch := ⟨.dd, "生产性废旧金属、报废机动车回收企业在收购生产性废旧金属、报废机动车时", "", "对出售者进行审核登记", "按月向公安机关报送登记资料"⟩
theorem rule_b8df6aa54308_21 (e) :
    evaluate check_b8df6aa54308_21 e = .opposed ↔ Violated check_b8df6aa54308_21 e :=
  conflict_iff _ _
example : tests check_b8df6aa54308_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十二条（节选）　无法回收利用的，应当进行防治污染处理。
分句条件义务
-/
def check_b8df6aa54308_32 : Branch := ⟨.d, "无法回收利用的", "", "进行防治污染处理", ""⟩
theorem rule_b8df6aa54308_32 (e) :
    evaluate check_b8df6aa54308_32 e = .opposed ↔ Violated check_b8df6aa54308_32 e :=
  conflict_iff _ _
example : tests check_b8df6aa54308_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二十四条（节选）　申请人应当协助保存被检查封存的农产品，不得转移、调换或者变卖。
义务与禁止
-/
def check_cff8faa8eba1_24 : Branch := ⟨.db, "", "申请人", "协助保存被检查封存的农产品", "转移、调换或者变卖"⟩
theorem rule_cff8faa8eba1_24 (e) :
    evaluate check_cff8faa8eba1_24 e = .opposed ↔ Violated check_cff8faa8eba1_24 e :=
  conflict_iff _ _
example : tests check_cff8faa8eba1_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第三十条（节选）　造成损害的，应当依法承担赔偿责任。
分句条件义务
-/
def check_cff8faa8eba1_30 : Branch := ⟨.d, "造成损害的", "", "依法承担赔偿责任", ""⟩
theorem rule_cff8faa8eba1_30 (e) :
    evaluate check_cff8faa8eba1_30 e = .opposed ↔ Violated check_cff8faa8eba1_30 e :=
  conflict_iff _ _
example : tests check_cff8faa8eba1_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第三十二条（节选）　需要修订时，制定机关应当及时修订。
分句条件义务
-/
def check_cff8faa8eba1_32 : Branch := ⟨.d, "需要修订时", "制定机关", "及时修订", ""⟩
theorem rule_cff8faa8eba1_32 (e) :
    evaluate check_cff8faa8eba1_32 e = .opposed ↔ Violated check_cff8faa8eba1_32 e :=
  conflict_iff _ _
example : tests check_cff8faa8eba1_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
