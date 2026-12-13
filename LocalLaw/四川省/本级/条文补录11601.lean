import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第五条（节选）　居民委员会的设立、撤销和规模调整，由街道办事处提出，经居民会议讨论通过，县（市、区）人民政府批准，报市（州）人民政府备案。
备案报送与收件事实
-/
def check_28a1b24ab163_5 : Rule :=
  ⟨"居民委员会的设立、撤销和规模调整，由街道办事处提出，经居民会议讨论通过，县（市、区）人民政府批准，", "报", "市（州）人民政府", "备案", .filing⟩
theorem rule_28a1b24ab163_5 (e : Evidence) :
    review check_28a1b24ab163_5 e = .confirmed ↔ e.scope check_28a1b24ab163_5.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_28a1b24ab163_5.send = .yes ∧ e.recipient check_28a1b24ab163_5.office = .yes ∧
      e.purpose check_28a1b24ab163_5.act = .yes ∧ outcome check_28a1b24ab163_5 e = .yes :=
  confirmed_iff check_28a1b24ab163_5 e
example : tests check_28a1b24ab163_5 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十四条（节选）　报请批准的地方性法规，由省人民代表大会法制委员会进行统一审议，向常务委员会提出审查结果报告和批准决定的草案，经主任会议决定提请常务委员会全体会议表决。
交付表决与表决记录
-/
def check_1760ab9b4aa8_64 : Rule :=
  ⟨"报请批准的地方性法规，由省人民代表大会法制委员会进行统一审议，向常务委员会提出审查结果报告和批准决定的草案，经主任会议决定", "提请", "常务委员会全体会议", "表决", .vote⟩
theorem rule_1760ab9b4aa8_64 (e : Evidence) :
    review check_1760ab9b4aa8_64 e = .confirmed ↔ e.scope check_1760ab9b4aa8_64.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1760ab9b4aa8_64.send = .yes ∧ e.recipient check_1760ab9b4aa8_64.office = .yes ∧
      e.purpose check_1760ab9b4aa8_64.act = .yes ∧ outcome check_1760ab9b4aa8_64 e = .yes :=
  confirmed_iff check_1760ab9b4aa8_64 e
example : tests check_1760ab9b4aa8_64 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十五条（节选）　省人民代表大会常务委员会主任会议提出的任免案，直接提请省人民代表大会常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_18882679a19f_15 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议提出的任免案，直接", "提请", "省人民代表大会常务委员会会议", "审议", .review⟩
theorem rule_18882679a19f_15 (e : Evidence) :
    review check_18882679a19f_15 e = .confirmed ↔ e.scope check_18882679a19f_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_18882679a19f_15.send = .yes ∧ e.recipient check_18882679a19f_15.office = .yes ∧
      e.purpose check_18882679a19f_15.act = .yes ∧ outcome check_18882679a19f_15 e = .yes :=
  confirmed_iff check_18882679a19f_15 e
example : tests check_18882679a19f_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十二条（节选）　国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查批准。
报请批准或通过与结果记录
-/
def check_9e9f764b8b56_42 : Rule :=
  ⟨"国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案", "提请", "省人民代表大会常务委员会", "审查批准", .approval⟩
theorem rule_9e9f764b8b56_42 (e : Evidence) :
    review check_9e9f764b8b56_42 e = .confirmed ↔ e.scope check_9e9f764b8b56_42.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9e9f764b8b56_42.send = .yes ∧ e.recipient check_9e9f764b8b56_42.office = .yes ∧
      e.purpose check_9e9f764b8b56_42.act = .yes ∧ outcome check_9e9f764b8b56_42 e = .yes :=
  confirmed_iff check_9e9f764b8b56_42 e
example : tests check_9e9f764b8b56_42 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十八条（节选）　民族自治州、自治县人民代表大会可根据本条例制定变通办法，报省人民代表大会常务委员会批准。
报请批准或通过与结果记录
-/
def check_1c5f20a953df_28 : Rule :=
  ⟨"民族自治州、自治县人民代表大会可根据本条例制定变通办法，", "报", "省人民代表大会常务委员会", "批准", .approval⟩
theorem rule_1c5f20a953df_28 (e : Evidence) :
    review check_1c5f20a953df_28 e = .confirmed ↔ e.scope check_1c5f20a953df_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1c5f20a953df_28.send = .yes ∧ e.recipient check_1c5f20a953df_28.office = .yes ∧
      e.purpose check_1c5f20a953df_28.act = .yes ∧ outcome check_1c5f20a953df_28 e = .yes :=
  confirmed_iff check_1c5f20a953df_28 e
example : tests check_1c5f20a953df_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第二十一条（节选）　省人民政府地方金融主管部门根据国家金融发展规划和监管要求，会同中央金融管理部门派出机构制定全省金融发展规划，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_11fdf6b33132_21 : Rule :=
  ⟨"省人民政府地方金融主管部门根据国家金融发展规划和监管要求，会同中央金融管理部门派出机构制定全省金融发展规划，", "报", "省人民政府", "批准", .approval⟩
theorem rule_11fdf6b33132_21 (e : Evidence) :
    review check_11fdf6b33132_21 e = .confirmed ↔ e.scope check_11fdf6b33132_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_11fdf6b33132_21.send = .yes ∧ e.recipient check_11fdf6b33132_21.office = .yes ∧
      e.purpose check_11fdf6b33132_21.act = .yes ∧ outcome check_11fdf6b33132_21 e = .yes :=
  confirmed_iff check_11fdf6b33132_21 e
example : tests check_11fdf6b33132_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十三条（节选）　因建设项目需要移动、临时占用城镇排水设施的，应报城镇排水行政主管部门同意。
报请批准或通过与结果记录
-/
def check_54a1352e089c_33 : Rule :=
  ⟨"因建设项目需要移动、临时占用城镇排水设施的，应", "报", "城镇排水行政主管部门", "同意", .approval⟩
theorem rule_54a1352e089c_33 (e : Evidence) :
    review check_54a1352e089c_33 e = .confirmed ↔ e.scope check_54a1352e089c_33.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_54a1352e089c_33.send = .yes ∧ e.recipient check_54a1352e089c_33.office = .yes ∧
      e.purpose check_54a1352e089c_33.act = .yes ∧ outcome check_54a1352e089c_33 e = .yes :=
  confirmed_iff check_54a1352e089c_33 e
example : tests check_54a1352e089c_33 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第七条（节选）　火葬区和土葬改革区的划定，由所在县（市、区）人民政府提出意见，经市、州人民政府同意，报省人民政府批准并公布。
报请批准或通过与结果记录
-/
def check_9ebfc8ee6000_7 : Rule :=
  ⟨"火葬区和土葬改革区的划定，由所在县（市、区）人民政府提出意见，经市、州人民政府同意，", "报", "省人民政府", "批准", .approval⟩
theorem rule_9ebfc8ee6000_7 (e : Evidence) :
    review check_9ebfc8ee6000_7 e = .confirmed ↔ e.scope check_9ebfc8ee6000_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9ebfc8ee6000_7.send = .yes ∧ e.recipient check_9ebfc8ee6000_7.office = .yes ∧
      e.purpose check_9ebfc8ee6000_7.act = .yes ∧ outcome check_9ebfc8ee6000_7 e = .yes :=
  confirmed_iff check_9ebfc8ee6000_7 e
example : tests check_9ebfc8ee6000_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第四十一条（节选）　民族自治州和自治县人民代表大会常务委员会，可根据本条例制定变通办法，报四川省人民代表大会常务委员会批准。
报请批准或通过与结果记录
-/
def check_9ebfc8ee6000_41 : Rule :=
  ⟨"民族自治州和自治县人民代表大会常务委员会，可根据本条例制定变通办法，", "报", "四川省人民代表大会常务委员会", "批准", .approval⟩
theorem rule_9ebfc8ee6000_41 (e : Evidence) :
    review check_9ebfc8ee6000_41 e = .confirmed ↔ e.scope check_9ebfc8ee6000_41.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9ebfc8ee6000_41.send = .yes ∧ e.recipient check_9ebfc8ee6000_41.office = .yes ∧
      e.purpose check_9ebfc8ee6000_41.act = .yes ∧ outcome check_9ebfc8ee6000_41 e = .yes :=
  confirmed_iff check_9ebfc8ee6000_41 e
example : tests check_9ebfc8ee6000_41 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
