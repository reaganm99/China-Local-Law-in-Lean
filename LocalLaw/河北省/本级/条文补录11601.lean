import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十六条（节选）　列入常务委员会会议议程的决算议案、国民经济和社会发展规划计划调整方案议案、预算调整方案议案，由财政经济委员会对该议案进行审查，提出审查情况报告，由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_f3694bfb8133_26 : Rule :=
  ⟨"列入常务委员会会议议程的决算议案、国民经济和社会发展规划计划调整方案议案、预算调整方案议案，由财政经济委员会对该议案进行审查，提出审查情况报告，由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_f3694bfb8133_26 (e : Evidence) :
    review check_f3694bfb8133_26 e = .confirmed ↔ e.scope check_f3694bfb8133_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f3694bfb8133_26.send = .yes ∧ e.recipient check_f3694bfb8133_26.office = .yes ∧
      e.purpose check_f3694bfb8133_26.act = .yes ∧ outcome check_f3694bfb8133_26 e = .yes :=
  confirmed_iff check_f3694bfb8133_26 e
example : tests check_f3694bfb8133_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十一条（节选）　省人民代表大会常务委员会决定接受辞职的，报省人民代表大会下次会议备案。
备案报送与收件事实
-/
def check_e331197abdc3_51 : Rule :=
  ⟨"省人民代表大会常务委员会决定接受辞职的，", "报", "省人民代表大会下次会议", "备案", .filing⟩
theorem rule_e331197abdc3_51 (e : Evidence) :
    review check_e331197abdc3_51 e = .confirmed ↔ e.scope check_e331197abdc3_51.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e331197abdc3_51.send = .yes ∧ e.recipient check_e331197abdc3_51.office = .yes ∧
      e.purpose check_e331197abdc3_51.act = .yes ∧ outcome check_e331197abdc3_51 e = .yes :=
  confirmed_iff check_e331197abdc3_51 e
example : tests check_e331197abdc3_51 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第二十七条（节选）　省人民政府工业和信息化部门会同省发展改革、生态环境、市场监督管理等部门，按照国家淘汰落后生产工艺设备和产品指导目录，提出本省淘汰落后生产工艺、设备和产品目录，报省人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_72943cdb3206_27 : Rule :=
  ⟨"省人民政府工业和信息化部门会同省发展改革、生态环境、市场监督管理等部门，按照国家淘汰落后生产工艺设备和产品指导目录，提出本省淘汰落后生产工艺、设备和产品目录，", "报", "省人民政府", "批准", .approval⟩
theorem rule_72943cdb3206_27 (e : Evidence) :
    review check_72943cdb3206_27 e = .confirmed ↔ e.scope check_72943cdb3206_27.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_72943cdb3206_27.send = .yes ∧ e.recipient check_72943cdb3206_27.office = .yes ∧
      e.purpose check_72943cdb3206_27.act = .yes ∧ outcome check_72943cdb3206_27 e = .yes :=
  confirmed_iff check_72943cdb3206_27 e
example : tests check_72943cdb3206_27 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十五条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职，经本宗教的宗教团体同意后，报县级以上人民政府宗教事务部门备案。
备案报送与收件事实
-/
def check_111af4b3a8ea_35 : Rule :=
  ⟨"宗教教职人员担任或者离任宗教活动场所主要教职，经本宗教的宗教团体同意后，", "报", "县级以上人民政府宗教事务部门", "备案", .filing⟩
theorem rule_111af4b3a8ea_35 (e : Evidence) :
    review check_111af4b3a8ea_35 e = .confirmed ↔ e.scope check_111af4b3a8ea_35.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_111af4b3a8ea_35.send = .yes ∧ e.recipient check_111af4b3a8ea_35.office = .yes ∧
      e.purpose check_111af4b3a8ea_35.act = .yes ∧ outcome check_111af4b3a8ea_35 e = .yes :=
  confirmed_iff check_111af4b3a8ea_35 e
example : tests check_111af4b3a8ea_35 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十二条（节选）　县级人民政府编制农村中小学校预算，按法定程序报同级人民代表大会审议通过后，以正式文件的形式将详细支出项目批复到学校。
报请批准或通过与结果记录
-/
def check_f9114d1f9da8_52 : Rule :=
  ⟨"县级人民政府编制农村中小学校预算，按法定程序", "报", "同级人民代表大会", "审议通过", .approval⟩
theorem rule_f9114d1f9da8_52 (e : Evidence) :
    review check_f9114d1f9da8_52 e = .confirmed ↔ e.scope check_f9114d1f9da8_52.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f9114d1f9da8_52.send = .yes ∧ e.recipient check_f9114d1f9da8_52.office = .yes ∧
      e.purpose check_f9114d1f9da8_52.act = .yes ∧ outcome check_f9114d1f9da8_52 e = .yes :=
  confirmed_iff check_f9114d1f9da8_52 e
example : tests check_f9114d1f9da8_52 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十三条（节选）　人民政府财政、审计、发展和改革及其他相关部门应当将国民经济和社会发展计划、预算执行过程中的相关信息资料及时送交常务委员会相关工作机构，常务委员会相关工作机构认为必要时，可以建议主任会议或者人民代表大会财政经济委员会就有关问题提请常务委员会审议。
送交审议或审核与办理记录
-/
def check_8d5e0ad5b425_33 : Rule :=
  ⟨"人民政府财政、审计、发展和改革及其他相关部门应当将国民经济和社会发展计划、预算执行过程中的相关信息资料及时送交常务委员会相关工作机构，常务委员会相关工作机构认为必要时，可以建议主任会议或者人民代表大会财政经济委员会就有关问题", "提请", "常务委员会", "审议", .review⟩
theorem rule_8d5e0ad5b425_33 (e : Evidence) :
    review check_8d5e0ad5b425_33 e = .confirmed ↔ e.scope check_8d5e0ad5b425_33.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8d5e0ad5b425_33.send = .yes ∧ e.recipient check_8d5e0ad5b425_33.office = .yes ∧
      e.purpose check_8d5e0ad5b425_33.act = .yes ∧ outcome check_8d5e0ad5b425_33 e = .yes :=
  confirmed_iff check_8d5e0ad5b425_33 e
example : tests check_8d5e0ad5b425_33 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十一条（节选）　省人民政府文物行政主管部门可以在市级、县级文物保护单位中，选择具有重要历史、艺术、科学价值的确定为省级文物保护单位，由省人民政府核定公布，报国务院文物行政主管部门备案。
备案报送与收件事实
-/
def check_b2b559d2d279_11 : Rule :=
  ⟨"省人民政府文物行政主管部门可以在市级、县级文物保护单位中，选择具有重要历史、艺术、科学价值的确定为省级文物保护单位，由省人民政府核定公布，", "报", "国务院文物行政主管部门", "备案", .filing⟩
theorem rule_b2b559d2d279_11 (e : Evidence) :
    review check_b2b559d2d279_11 e = .confirmed ↔ e.scope check_b2b559d2d279_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b2b559d2d279_11.send = .yes ∧ e.recipient check_b2b559d2d279_11.office = .yes ∧
      e.purpose check_b2b559d2d279_11.act = .yes ∧ outcome check_b2b559d2d279_11 e = .yes :=
  confirmed_iff check_b2b559d2d279_11 e
example : tests check_b2b559d2d279_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
