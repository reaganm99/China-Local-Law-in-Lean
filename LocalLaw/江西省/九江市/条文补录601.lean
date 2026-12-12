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

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十九条（节选）　位于历史文化名城名镇名村范围外的，应当经市、县（市）人民政府批准。
分句条件义务
-/
def check_7f35c026810a_19 : Branch := ⟨.d, "位于历史文化名城名镇名村范围外的", "", "经市、县（市）人民政府批准", ""⟩
theorem rule_7f35c026810a_19 (e) :
    evaluate check_7f35c026810a_19 e = .opposed ↔ Violated check_7f35c026810a_19 e :=
  conflict_iff _ _
example : tests check_7f35c026810a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第五条（节选）　市人民政府及其指定的部门或者机构在发现固体废物污染环境、破坏生态的线索后，应当及时进行核查；
分句条件义务
-/
def check_d6def982a399_5 : Branch := ⟨.d, "市人民政府及其指定的部门或者机构在发现固体废物污染环境、破坏生态的线索后", "", "及时进行核查", ""⟩
theorem rule_d6def982a399_5 (e) :
    evaluate check_d6def982a399_5 e = .opposed ↔ Violated check_d6def982a399_5 e :=
  conflict_iff _ _
example : tests check_d6def982a399_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十六条（节选）　自行利用、处置本企业同一厂区内产生的危险废物的，应当建立内部转运管理制度。
分句条件义务
-/
def check_d6def982a399_16 : Branch := ⟨.d, "自行利用、处置本企业同一厂区内产生的危险废物的", "", "建立内部转运管理制度", ""⟩
theorem rule_d6def982a399_16 (e) :
    evaluate check_d6def982a399_16 e = .opposed ↔ Violated check_d6def982a399_16 e :=
  conflict_iff _ _
example : tests check_d6def982a399_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文节选
第十三条（节选）　放弃饲养犬只的，应当将犬只转让符合养犬登记条件的个人或者单位饲养、迁出城市管理区、送交收容救助场所等，不得遗弃。
条件下的义务与禁止
-/
def check_b2a8e073894f_13 : Branch := ⟨.db, "放弃饲养犬只的", "", "将犬只转让符合养犬登记条件的个人或者单位饲养、迁出城市管理区、送交收容救助场所等", "遗弃"⟩
theorem rule_b2a8e073894f_13 (e) :
    evaluate check_b2a8e073894f_13 e = .opposed ↔ Violated check_b2a8e073894f_13 e :=
  conflict_iff _ _
example : tests check_b2a8e073894f_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第七条（节选）　市、县（市）人民政府自然资源主管部门在组织编制控制性详细规划时，应当明确城市居住区配套设施的布局和建设规模，并征求有关部门的意见。
条件下的两项义务
-/
def check_dc5044daa8a9_7 : Branch := ⟨.dd, "市、县（市）人民政府自然资源主管部门在组织编制控制性详细规划时", "", "明确城市居住区配套设施的布局和建设规模", "征求有关部门的意见"⟩
theorem rule_dc5044daa8a9_7 (e) :
    evaluate check_dc5044daa8a9_7 e = .opposed ↔ Violated check_dc5044daa8a9_7 e :=
  conflict_iff _ _
example : tests check_dc5044daa8a9_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第十一条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_f39c8fc309c3_11 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_f39c8fc309c3_11 (e) :
    evaluate check_f39c8fc309c3_11 e = .opposed ↔ Violated check_f39c8fc309c3_11 e :=
  conflict_iff _ _
example : tests check_f39c8fc309c3_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十二条（节选）　市、县（市）人民政府有关部门编制国土空间规划时，应当为水利工程管理与保护提供国土空间保障，并征求水行政主管部门的意见。
条件下的两项义务
-/
def check_100dfc0d8cc8_12 : Branch := ⟨.dd, "市、县（市）人民政府有关部门编制国土空间规划时", "", "为水利工程管理与保护提供国土空间保障", "征求水行政主管部门的意见"⟩
theorem rule_100dfc0d8cc8_12 (e) :
    evaluate check_100dfc0d8cc8_12 e = .opposed ↔ Violated check_100dfc0d8cc8_12 e :=
  conflict_iff _ _
example : tests check_100dfc0d8cc8_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第十四条（节选）　采用网络讨论和投票形式的，应当具有业主身份，并接受住房和城乡建设主管部门和街道办事处、乡镇人民政府的监督。
条件下的两项义务
-/
def check_5bcb7bb5ae93_14 : Branch := ⟨.dd, "采用网络讨论和投票形式的", "", "具有业主身份", "接受住房和城乡建设主管部门和街道办事处、乡镇人民政府的监督"⟩
theorem rule_5bcb7bb5ae93_14 (e) :
    evaluate check_5bcb7bb5ae93_14 e = .opposed ↔ Violated check_5bcb7bb5ae93_14 e :=
  conflict_iff _ _
example : tests check_5bcb7bb5ae93_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第三十条（节选）　业主逾期不支付物业费用的，业主委员会或者物业管理委员会应当督促其支付；
分句条件义务
-/
def check_5bcb7bb5ae93_30 : Branch := ⟨.d, "业主逾期不支付物业费用的", "业主委员会或者物业管理委员会", "督促其支付", ""⟩
theorem rule_5bcb7bb5ae93_30 (e) :
    evaluate check_5bcb7bb5ae93_30 e = .opposed ↔ Violated check_5bcb7bb5ae93_30 e :=
  conflict_iff _ _
example : tests check_5bcb7bb5ae93_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第三十五条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务人，并与物业服务人签订装饰装修服务协议。
条件下的两项义务
-/
def check_5bcb7bb5ae93_35 : Branch := ⟨.dd, "业主、物业使用人装饰装修房屋的", "", "事先告知物业服务人", "与物业服务人签订装饰装修服务协议"⟩
theorem rule_5bcb7bb5ae93_35 (e) :
    evaluate check_5bcb7bb5ae93_35 e = .opposed ↔ Violated check_5bcb7bb5ae93_35 e :=
  conflict_iff _ _
example : tests check_5bcb7bb5ae93_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
