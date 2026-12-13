import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第八条（节选）　常务委员会依法确定设区的市、自治州、县、自治县、不设区的市、市辖区人民代表大会代表的具体名额，报全国人民代表大会常务委员会备案。
备案报送与收件事实
-/
def check_07c7abefa00e_8 : Rule :=
  ⟨"常务委员会依法确定设区的市、自治州、县、自治县、不设区的市、市辖区人民代表大会代表的具体名额，", "报", "全国人民代表大会常务委员会", "备案", .filing⟩
theorem rule_07c7abefa00e_8 (e : Evidence) :
    review check_07c7abefa00e_8 e = .confirmed ↔ e.scope check_07c7abefa00e_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_07c7abefa00e_8.send = .yes ∧ e.recipient check_07c7abefa00e_8.office = .yes ∧
      e.purpose check_07c7abefa00e_8.act = .yes ∧ outcome check_07c7abefa00e_8 e = .yes :=
  confirmed_iff check_07c7abefa00e_8 e
example : tests check_07c7abefa00e_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十一条（节选）　常务委员会组成人员，省人民代表大会专门委员会组成人员，省人民政府领导人员，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，可以向常务委员会书面提出辞职，由主任会议提请常务委员会会议审议决定。
提请决定与决定记录
-/
def check_e2000a668a9f_21 : Rule :=
  ⟨"常务委员会组成人员，省人民代表大会专门委员会组成人员，省人民政府领导人员，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，可以向常务委员会书面提出辞职，由主任会议", "提请", "常务委员会会议", "审议决定", .decision⟩
theorem rule_e2000a668a9f_21 (e : Evidence) :
    review check_e2000a668a9f_21 e = .confirmed ↔ e.scope check_e2000a668a9f_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e2000a668a9f_21.send = .yes ∧ e.recipient check_e2000a668a9f_21.office = .yes ∧
      e.purpose check_e2000a668a9f_21.act = .yes ∧ outcome check_e2000a668a9f_21 e = .yes :=
  confirmed_iff check_e2000a668a9f_21 e
example : tests check_e2000a668a9f_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十六条（节选）　省人大财政经济委员会在与省人民政府及相关部门沟通协调的基础上，每年11月份提出下一年度国有资产管理情况专项报告的议题建议，提请主任会议审议通过，列入下一年度常委会监督工作计划。
报请批准或通过与结果记录
-/
def check_cf03917619ca_16 : Rule :=
  ⟨"省人大财政经济委员会在与省人民政府及相关部门沟通协调的基础上，每年11月份提出下一年度国有资产管理情况专项报告的议题建议，", "提请", "主任会议", "审议通过", .approval⟩
theorem rule_cf03917619ca_16 (e : Evidence) :
    review check_cf03917619ca_16 e = .confirmed ↔ e.scope check_cf03917619ca_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_cf03917619ca_16.send = .yes ∧ e.recipient check_cf03917619ca_16.office = .yes ∧
      e.purpose check_cf03917619ca_16.act = .yes ∧ outcome check_cf03917619ca_16 e = .yes :=
  confirmed_iff check_cf03917619ca_16 e
example : tests check_cf03917619ca_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十四条（节选）　经省人民政府卫生行政管理部门组织专家论证，确系不适宜人群居住的地方病重病区，报省人民政府批准后，采取移民措施。
报请批准或通过与结果记录
-/
def check_1a5f89e11c3b_34 : Rule :=
  ⟨"经省人民政府卫生行政管理部门组织专家论证，确系不适宜人群居住的地方病重病区，", "报", "省人民政府", "批准", .approval⟩
theorem rule_1a5f89e11c3b_34 (e : Evidence) :
    review check_1a5f89e11c3b_34 e = .confirmed ↔ e.scope check_1a5f89e11c3b_34.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1a5f89e11c3b_34.send = .yes ∧ e.recipient check_1a5f89e11c3b_34.office = .yes ∧
      e.purpose check_1a5f89e11c3b_34.act = .yes ∧ outcome check_1a5f89e11c3b_34 e = .yes :=
  confirmed_iff check_1a5f89e11c3b_34 e
example : tests check_1a5f89e11c3b_34 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十一条（节选）　选区设选举工作领导小组，由选民三至五人组成，设正、副组长各一人，由选区各单位协商产生，报选举委员会批准。
报请批准或通过与结果记录
-/
def check_3f133be2ef77_11 : Rule :=
  ⟨"选区设选举工作领导小组，由选民三至五人组成，设正、副组长各一人，由选区各单位协商产生，", "报", "选举委员会", "批准", .approval⟩
theorem rule_3f133be2ef77_11 (e : Evidence) :
    review check_3f133be2ef77_11 e = .confirmed ↔ e.scope check_3f133be2ef77_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_3f133be2ef77_11.send = .yes ∧ e.recipient check_3f133be2ef77_11.office = .yes ∧
      e.purpose check_3f133be2ef77_11.act = .yes ∧ outcome check_3f133be2ef77_11 e = .yes :=
  confirmed_iff check_3f133be2ef77_11 e
example : tests check_3f133be2ef77_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第九条（节选）　常务委员会办事机构或者其他工作机构根据专项工作报告议题建议拟定听取和审议专项工作报告的年度计划草案，征求常务委员会组成人员意见后，提请主任会议通过，并向社会公布。
报请批准或通过与结果记录
-/
def check_29cdf146ee94_9 : Rule :=
  ⟨"常务委员会办事机构或者其他工作机构根据专项工作报告议题建议拟定听取和审议专项工作报告的年度计划草案，征求常务委员会组成人员意见后，", "提请", "主任会议", "通过", .approval⟩
theorem rule_29cdf146ee94_9 (e : Evidence) :
    review check_29cdf146ee94_9 e = .confirmed ↔ e.scope check_29cdf146ee94_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_29cdf146ee94_9.send = .yes ∧ e.recipient check_29cdf146ee94_9.office = .yes ∧
      e.purpose check_29cdf146ee94_9.act = .yes ∧ outcome check_29cdf146ee94_9 e = .yes :=
  confirmed_iff check_29cdf146ee94_9 e
example : tests check_29cdf146ee94_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十条（节选）　常务委员会办事机构或者其他工作机构根据执法检查项目建议，拟定执法检查年度计划草案，经征求常务委员会组成人员意见后，提请主任会议通过，并向社会公布。
报请批准或通过与结果记录
-/
def check_29cdf146ee94_30 : Rule :=
  ⟨"常务委员会办事机构或者其他工作机构根据执法检查项目建议，拟定执法检查年度计划草案，经征求常务委员会组成人员意见后，", "提请", "主任会议", "通过", .approval⟩
theorem rule_29cdf146ee94_30 (e : Evidence) :
    review check_29cdf146ee94_30 e = .confirmed ↔ e.scope check_29cdf146ee94_30.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_29cdf146ee94_30.send = .yes ∧ e.recipient check_29cdf146ee94_30.office = .yes ∧
      e.purpose check_29cdf146ee94_30.act = .yes ∧ outcome check_29cdf146ee94_30 e = .yes :=
  confirmed_iff check_29cdf146ee94_30 e
example : tests check_29cdf146ee94_30 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十四条（节选）　乡、镇人民政府在县（市）人民政府城乡规划主管部门指导下，组织编制乡规划、村庄规划，报县（市）人民政府审批。
送交审议或审核与办理记录
-/
def check_06da40a84176_14 : Rule :=
  ⟨"乡、镇人民政府在县（市）人民政府城乡规划主管部门指导下，组织编制乡规划、村庄规划，", "报", "县（市）人民政府", "审批", .review⟩
theorem rule_06da40a84176_14 (e : Evidence) :
    review check_06da40a84176_14 e = .confirmed ↔ e.scope check_06da40a84176_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_06da40a84176_14.send = .yes ∧ e.recipient check_06da40a84176_14.office = .yes ∧
      e.purpose check_06da40a84176_14.act = .yes ∧ outcome check_06da40a84176_14 e = .yes :=
  confirmed_iff check_06da40a84176_14 e
example : tests check_06da40a84176_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第四条（节选）　村民委员会的设立、撤销、范围调整，由乡、民族乡、镇人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_655de84c6799_4 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡、民族乡、镇人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_655de84c6799_4 (e : Evidence) :
    review check_655de84c6799_4 e = .confirmed ↔ e.scope check_655de84c6799_4.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_655de84c6799_4.send = .yes ∧ e.recipient check_655de84c6799_4.office = .yes ∧
      e.purpose check_655de84c6799_4.act = .yes ∧ outcome check_655de84c6799_4 e = .yes :=
  confirmed_iff check_655de84c6799_4 e
example : tests check_655de84c6799_4 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
