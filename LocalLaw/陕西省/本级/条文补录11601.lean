import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第三十一条（节选）　在省人民代表大会闭会期间，决定撤销个别副省长的职务；（二）常务委员会根据省人民检察院检察长的建议，可以撤换下级人民检察院检察长、副检察长和检察委员会委员；（三）省、设区的市人民代表大会闭会期间，本级人民代表大会常务委员会认为人民法院院长需要撤换的，应当报请上级人民代表大会常务委员会批准。
报请批准或通过与结果记录
-/
def check_c57462ae784f_31 : Rule :=
  ⟨"在省人民代表大会闭会期间，决定撤销个别副省长的职务；（二）常务委员会根据省人民检察院检察长的建议，可以撤换下级人民检察院检察长、副检察长和检察委员会委员；（三）省、设区的市人民代表大会闭会期间，本级人民代表大会常务委员会认为人民法院院长需要撤换的，应当", "报请", "上级人民代表大会常务委员会", "批准", .approval⟩
theorem rule_c57462ae784f_31 (e : Evidence) :
    review check_c57462ae784f_31 e = .confirmed ↔ e.scope check_c57462ae784f_31.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c57462ae784f_31.send = .yes ∧ e.recipient check_c57462ae784f_31.office = .yes ∧
      e.purpose check_c57462ae784f_31.act = .yes ∧ outcome check_c57462ae784f_31 e = .yes :=
  confirmed_iff check_c57462ae784f_31 e
example : tests check_c57462ae784f_31 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十四条（节选）　常务委员会办公厅收到议案后，交由有关专门委员会审议或者常务委员会工作委员会审查，提出审议意见或者审查意见的报告，提请主任会议讨论。
送交审议或审核与办理记录
-/
def check_52d9ef2a5f71_24 : Rule :=
  ⟨"常务委员会办公厅收到议案后，交由有关专门委员会审议或者常务委员会工作委员会审查，提出审议意见或者审查意见的报告，", "提请", "主任会议", "讨论", .review⟩
theorem rule_52d9ef2a5f71_24 (e : Evidence) :
    review check_52d9ef2a5f71_24 e = .confirmed ↔ e.scope check_52d9ef2a5f71_24.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_52d9ef2a5f71_24.send = .yes ∧ e.recipient check_52d9ef2a5f71_24.office = .yes ∧
      e.purpose check_52d9ef2a5f71_24.act = .yes ∧ outcome check_52d9ef2a5f71_24 e = .yes :=
  confirmed_iff check_52d9ef2a5f71_24 e
example : tests check_52d9ef2a5f71_24 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第四十七条（节选）　实行告知承诺制的证明事项和涉企经营许可事项的范围、目录由省级有关部门提出，报省人民政府批准并向社会公布。
报请批准或通过与结果记录
-/
def check_7d5f79c19065_47 : Rule :=
  ⟨"实行告知承诺制的证明事项和涉企经营许可事项的范围、目录由省级有关部门提出，", "报", "省人民政府", "批准", .approval⟩
theorem rule_7d5f79c19065_47 (e : Evidence) :
    review check_7d5f79c19065_47 e = .confirmed ↔ e.scope check_7d5f79c19065_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_7d5f79c19065_47.send = .yes ∧ e.recipient check_7d5f79c19065_47.office = .yes ∧
      e.purpose check_7d5f79c19065_47.act = .yes ∧ outcome check_7d5f79c19065_47 e = .yes :=
  confirmed_iff check_7d5f79c19065_47 e
example : tests check_7d5f79c19065_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十二条（节选）　自查情况经用人单位工会组织或者职工代表签署意见后，报劳动保障行政部门备案。
备案报送与收件事实
-/
def check_f5b1dab6d0c9_22 : Rule :=
  ⟨"自查情况经用人单位工会组织或者职工代表签署意见后，", "报", "劳动保障行政部门", "备案", .filing⟩
theorem rule_f5b1dab6d0c9_22 (e : Evidence) :
    review check_f5b1dab6d0c9_22 e = .confirmed ↔ e.scope check_f5b1dab6d0c9_22.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f5b1dab6d0c9_22.send = .yes ∧ e.recipient check_f5b1dab6d0c9_22.office = .yes ∧
      e.purpose check_f5b1dab6d0c9_22.act = .yes ∧ outcome check_f5b1dab6d0c9_22 e = .yes :=
  confirmed_iff check_f5b1dab6d0c9_22 e
example : tests check_f5b1dab6d0c9_22 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十二条（节选）　因不可抗力导致历史建筑灭失或者损毁，确已失去保护意义，或者因情况发生重大变化需要调整、撤销的，应当由市、县历史文化名城名镇名村保护主管部门会同文物主管部门提出意见，经市、县人民政府批准后，报省住房城乡建设主管部门备案。
备案报送与收件事实
-/
def check_d3e0ed22b841_42 : Rule :=
  ⟨"因不可抗力导致历史建筑灭失或者损毁，确已失去保护意义，或者因情况发生重大变化需要调整、撤销的，应当由市、县历史文化名城名镇名村保护主管部门会同文物主管部门提出意见，经市、县人民政府批准后，", "报", "省住房城乡建设主管部门", "备案", .filing⟩
theorem rule_d3e0ed22b841_42 (e : Evidence) :
    review check_d3e0ed22b841_42 e = .confirmed ↔ e.scope check_d3e0ed22b841_42.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d3e0ed22b841_42.send = .yes ∧ e.recipient check_d3e0ed22b841_42.office = .yes ∧
      e.purpose check_d3e0ed22b841_42.act = .yes ∧ outcome check_d3e0ed22b841_42 e = .yes :=
  confirmed_iff check_d3e0ed22b841_42 e
example : tests check_d3e0ed22b841_42 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十九条（节选）　对实行特殊保护的古树名木，所在地县级人民政府按照国家有关规定，结合历史文化保护需要，可以在现有一级保护古树名木的保护范围基础上适度扩大保护范围，并经省古树名木主管部门会同省自然资源、文物主管部门审查同意，报省人民政府批准后公布。
报请批准或通过与结果记录
-/
def check_b81869629ec6_39 : Rule :=
  ⟨"对实行特殊保护的古树名木，所在地县级人民政府按照国家有关规定，结合历史文化保护需要，可以在现有一级保护古树名木的保护范围基础上适度扩大保护范围，并经省古树名木主管部门会同省自然资源、文物主管部门审查同意，", "报", "省人民政府", "批准", .approval⟩
theorem rule_b81869629ec6_39 (e : Evidence) :
    review check_b81869629ec6_39 e = .confirmed ↔ e.scope check_b81869629ec6_39.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b81869629ec6_39.send = .yes ∧ e.recipient check_b81869629ec6_39.office = .yes ∧
      e.purpose check_b81869629ec6_39.act = .yes ∧ outcome check_b81869629ec6_39 e = .yes :=
  confirmed_iff check_b81869629ec6_39 e
example : tests check_b81869629ec6_39 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第七条（节选）　土地使用权的出让应编制年度计划，并纳入当年建设用地计划控制指标，经同级人民政府审核，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_550fe6edd2e0_7 : Rule :=
  ⟨"土地使用权的出让应编制年度计划，并纳入当年建设用地计划控制指标，经同级人民政府审核，", "报", "省人民政府", "批准", .approval⟩
theorem rule_550fe6edd2e0_7 (e : Evidence) :
    review check_550fe6edd2e0_7 e = .confirmed ↔ e.scope check_550fe6edd2e0_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_550fe6edd2e0_7.send = .yes ∧ e.recipient check_550fe6edd2e0_7.office = .yes ∧
      e.purpose check_550fe6edd2e0_7.act = .yes ∧ outcome check_550fe6edd2e0_7 e = .yes :=
  confirmed_iff check_550fe6edd2e0_7 e
example : tests check_550fe6edd2e0_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第三十条（节选）　国有供水单位吸收社会资本，所有制形式或者生产经营方式发生变更的，其实施方案应当由供水单位的行政主管部门征求省供水行政主管部门意见后，报本级人民政府批准。
报请批准或通过与结果记录
-/
def check_d676c5667999_30 : Rule :=
  ⟨"国有供水单位吸收社会资本，所有制形式或者生产经营方式发生变更的，其实施方案应当由供水单位的行政主管部门征求省供水行政主管部门意见后，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_d676c5667999_30 (e : Evidence) :
    review check_d676c5667999_30 e = .confirmed ↔ e.scope check_d676c5667999_30.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d676c5667999_30.send = .yes ∧ e.recipient check_d676c5667999_30.office = .yes ∧
      e.purpose check_d676c5667999_30.act = .yes ∧ outcome check_d676c5667999_30 e = .yes :=
  confirmed_iff check_d676c5667999_30 e
example : tests check_d676c5667999_30 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十二条（节选）　本省宗教教职人员应邀到省外，或者邀请省外宗教教职人员到本省主持宗教活动,应当经全省性宗教团体同意,报省宗教事务行政管理部门备案。
备案报送与收件事实
-/
def check_c35710361adb_12 : Rule :=
  ⟨"本省宗教教职人员应邀到省外，或者邀请省外宗教教职人员到本省主持宗教活动,应当经全省性宗教团体同意,", "报", "省宗教事务行政管理部门", "备案", .filing⟩
theorem rule_c35710361adb_12 (e : Evidence) :
    review check_c35710361adb_12 e = .confirmed ↔ e.scope check_c35710361adb_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c35710361adb_12.send = .yes ∧ e.recipient check_c35710361adb_12.office = .yes ∧
      e.purpose check_c35710361adb_12.act = .yes ∧ outcome check_c35710361adb_12 e = .yes :=
  confirmed_iff check_c35710361adb_12 e
example : tests check_c35710361adb_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三条（节选）　村民委员会的设立、撤销、范围调整，由乡镇人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_30bb1f1dd100_3 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡镇人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_30bb1f1dd100_3 (e : Evidence) :
    review check_30bb1f1dd100_3 e = .confirmed ↔ e.scope check_30bb1f1dd100_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_30bb1f1dd100_3.send = .yes ∧ e.recipient check_30bb1f1dd100_3.office = .yes ∧
      e.purpose check_30bb1f1dd100_3.act = .yes ∧ outcome check_30bb1f1dd100_3 e = .yes :=
  confirmed_iff check_30bb1f1dd100_3 e
example : tests check_30bb1f1dd100_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十五条（节选）　人民代表大会主席团会议听取民生实事候选项目审议或者讨论情况的汇报，决定提请人民代表大会表决。
交付表决与表决记录
-/
def check_5eb254539494_15 : Rule :=
  ⟨"人民代表大会主席团会议听取民生实事候选项目审议或者讨论情况的汇报，决定", "提请", "人民代表大会", "表决", .vote⟩
theorem rule_5eb254539494_15 (e : Evidence) :
    review check_5eb254539494_15 e = .confirmed ↔ e.scope check_5eb254539494_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5eb254539494_15.send = .yes ∧ e.recipient check_5eb254539494_15.office = .yes ∧
      e.purpose check_5eb254539494_15.act = .yes ∧ outcome check_5eb254539494_15 e = .yes :=
  confirmed_iff check_5eb254539494_15 e
example : tests check_5eb254539494_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十三条（节选）　提供邮政普遍服务的营业场所地址发生变更的，邮政企业报省邮政管理部门备案并在当地予以公告。
备案报送与收件事实
-/
def check_1dd78c77459d_13 : Rule :=
  ⟨"提供邮政普遍服务的营业场所地址发生变更的，邮政企业", "报", "省邮政管理部门", "备案", .filing⟩
theorem rule_1dd78c77459d_13 (e : Evidence) :
    review check_1dd78c77459d_13 e = .confirmed ↔ e.scope check_1dd78c77459d_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1dd78c77459d_13.send = .yes ∧ e.recipient check_1dd78c77459d_13.office = .yes ∧
      e.purpose check_1dd78c77459d_13.act = .yes ∧ outcome check_1dd78c77459d_13 e = .yes :=
  confirmed_iff check_1dd78c77459d_13 e
example : tests check_1dd78c77459d_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
