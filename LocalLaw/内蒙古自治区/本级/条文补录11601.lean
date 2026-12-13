import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十二条（节选）　报请批准的地方性法规、自治条例和单行条例，先由有关的专门委员会或者常务委员会有关工作机构提出审查意见，交由常务委员会法制工作机构提出审查意见的报告，经常务委员会主任会议决定，提请常务委员会会议审查批准。
报请批准或通过与结果记录
-/
def check_da16ed88b4cb_52 : Rule :=
  ⟨"报请批准的地方性法规、自治条例和单行条例，先由有关的专门委员会或者常务委员会有关工作机构提出审查意见，交由常务委员会法制工作机构提出审查意见的报告，经常务委员会主任会议决定，", "提请", "常务委员会会议", "审查批准", .approval⟩
theorem rule_da16ed88b4cb_52 (e : Evidence) :
    review check_da16ed88b4cb_52 e = .confirmed ↔ e.scope check_da16ed88b4cb_52.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_da16ed88b4cb_52.send = .yes ∧ e.recipient check_da16ed88b4cb_52.office = .yes ∧
      e.purpose check_da16ed88b4cb_52.act = .yes ∧ outcome check_da16ed88b4cb_52 e = .yes :=
  confirmed_iff check_da16ed88b4cb_52 e
example : tests check_da16ed88b4cb_52 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第七条（节选）　常务委员会会议议程草案，由主任会议在会议举行二十日前拟订，常务委员会举行会议时，提请常务委员会全体会议决定。
提请决定与决定记录
-/
def check_b034799a37f9_7 : Rule :=
  ⟨"常务委员会会议议程草案，由主任会议在会议举行二十日前拟订，常务委员会举行会议时，", "提请", "常务委员会全体会议", "决定", .decision⟩
theorem rule_b034799a37f9_7 (e : Evidence) :
    review check_b034799a37f9_7 e = .confirmed ↔ e.scope check_b034799a37f9_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b034799a37f9_7.send = .yes ∧ e.recipient check_b034799a37f9_7.office = .yes ∧
      e.purpose check_b034799a37f9_7.act = .yes ∧ outcome check_b034799a37f9_7 e = .yes :=
  confirmed_iff check_b034799a37f9_7 e
example : tests check_b034799a37f9_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十四条（节选）　对涉及重大问题的质询案，经主任会议决定，交有关的专门委员会或者工作委员会调查研究并提出报告，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_b034799a37f9_34 : Rule :=
  ⟨"对涉及重大问题的质询案，经主任会议决定，交有关的专门委员会或者工作委员会调查研究并提出报告，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_b034799a37f9_34 (e : Evidence) :
    review check_b034799a37f9_34 e = .confirmed ↔ e.scope check_b034799a37f9_34.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b034799a37f9_34.send = .yes ∧ e.recipient check_b034799a37f9_34.office = .yes ∧
      e.purpose check_b034799a37f9_34.act = .yes ∧ outcome check_b034799a37f9_34 e = .yes :=
  confirmed_iff check_b034799a37f9_34 e
example : tests check_b034799a37f9_34 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十一条（节选）　自治区人民代表大会常务委员会决定接受辞职后，报自治区人民代表大会下次会议备案。
备案报送与收件事实
-/
def check_f3c0ede61e6b_51 : Rule :=
  ⟨"自治区人民代表大会常务委员会决定接受辞职后，", "报", "自治区人民代表大会下次会议", "备案", .filing⟩
theorem rule_f3c0ede61e6b_51 (e : Evidence) :
    review check_f3c0ede61e6b_51 e = .confirmed ↔ e.scope check_f3c0ede61e6b_51.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f3c0ede61e6b_51.send = .yes ∧ e.recipient check_f3c0ede61e6b_51.office = .yes ∧
      e.purpose check_f3c0ede61e6b_51.act = .yes ∧ outcome check_f3c0ede61e6b_51 e = .yes :=
  confirmed_iff check_f3c0ede61e6b_51 e
example : tests check_f3c0ede61e6b_51 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十一条（节选）　嘎查村民委员会换届选举，因特殊情况需要提前或者延期举行的，须经嘎查村民会议决定，由苏木、乡、民族乡、镇人民政府报旗县级人民政府批准。
报请批准或通过与结果记录
-/
def check_701d4899eb57_11 : Rule :=
  ⟨"嘎查村民委员会换届选举，因特殊情况需要提前或者延期举行的，须经嘎查村民会议决定，由苏木、乡、民族乡、镇人民政府", "报", "旗县级人民政府", "批准", .approval⟩
theorem rule_701d4899eb57_11 (e : Evidence) :
    review check_701d4899eb57_11 e = .confirmed ↔ e.scope check_701d4899eb57_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_701d4899eb57_11.send = .yes ∧ e.recipient check_701d4899eb57_11.office = .yes ∧
      e.purpose check_701d4899eb57_11.act = .yes ∧ outcome check_701d4899eb57_11 e = .yes :=
  confirmed_iff check_701d4899eb57_11 e
example : tests check_701d4899eb57_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十一条（节选）　在本级人民代表大会闭会期间，常务委员会决定接受常务委员会主任、副主任、委员，旗长、县长、市长、区长，副旗长、副县长、副市长、副区长，监察委员会主任、人民法院院长、人民检察院检察长的辞职，并报人民代表大会备案。
备案报送与收件事实
-/
def check_af4a7468d5b3_21 : Rule :=
  ⟨"在本级人民代表大会闭会期间，常务委员会决定接受常务委员会主任、副主任、委员，旗长、县长、市长、区长，副旗长、副县长、副市长、副区长，监察委员会主任、人民法院院长、人民检察院检察长的辞职，并", "报", "人民代表大会", "备案", .filing⟩
theorem rule_af4a7468d5b3_21 (e : Evidence) :
    review check_af4a7468d5b3_21 e = .confirmed ↔ e.scope check_af4a7468d5b3_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_af4a7468d5b3_21.send = .yes ∧ e.recipient check_af4a7468d5b3_21.office = .yes ∧
      e.purpose check_af4a7468d5b3_21.act = .yes ∧ outcome check_af4a7468d5b3_21 e = .yes :=
  confirmed_iff check_af4a7468d5b3_21 e
example : tests check_af4a7468d5b3_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第七条（节选）　常务委员会会议议程草案，由主任会议在会议举行的二十日前拟订，常务委员会举行会议时，提请全体会议决定。
提请决定与决定记录
-/
def check_875b7914b391_7 : Rule :=
  ⟨"常务委员会会议议程草案，由主任会议在会议举行的二十日前拟订，常务委员会举行会议时，", "提请", "全体会议", "决定", .decision⟩
theorem rule_875b7914b391_7 (e : Evidence) :
    review check_875b7914b391_7 e = .confirmed ↔ e.scope check_875b7914b391_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_875b7914b391_7.send = .yes ∧ e.recipient check_875b7914b391_7.office = .yes ∧
      e.purpose check_875b7914b391_7.act = .yes ∧ outcome check_875b7914b391_7 e = .yes :=
  confirmed_iff check_875b7914b391_7 e
example : tests check_875b7914b391_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第八条（节选）　人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议审议决定。
提请决定与决定记录
-/
def check_b0bcb7d13d80_8 : Rule :=
  ⟨"人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，", "提请", "预备会议", "审议决定", .decision⟩
theorem rule_b0bcb7d13d80_8 (e : Evidence) :
    review check_b0bcb7d13d80_8 e = .confirmed ↔ e.scope check_b0bcb7d13d80_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b0bcb7d13d80_8.send = .yes ∧ e.recipient check_b0bcb7d13d80_8.office = .yes ∧
      e.purpose check_b0bcb7d13d80_8.act = .yes ∧ outcome check_b0bcb7d13d80_8 e = .yes :=
  confirmed_iff check_b0bcb7d13d80_8 e
example : tests check_b0bcb7d13d80_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十五条（节选）　法制委员会根据代表的审议意见，提出审议结果的报告和条例草案修改稿、条例草案表决稿，经主席团通过后，印发会议，并提请大会全体会议表决。
交付表决与表决记录
-/
def check_b0bcb7d13d80_25 : Rule :=
  ⟨"法制委员会根据代表的审议意见，提出审议结果的报告和条例草案修改稿、条例草案表决稿，经主席团通过后，印发会议，并", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_b0bcb7d13d80_25 (e : Evidence) :
    review check_b0bcb7d13d80_25 e = .confirmed ↔ e.scope check_b0bcb7d13d80_25.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b0bcb7d13d80_25.send = .yes ∧ e.recipient check_b0bcb7d13d80_25.office = .yes ∧
      e.purpose check_b0bcb7d13d80_25.act = .yes ∧ outcome check_b0bcb7d13d80_25 e = .yes :=
  confirmed_iff check_b0bcb7d13d80_25 e
example : tests check_b0bcb7d13d80_25 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
