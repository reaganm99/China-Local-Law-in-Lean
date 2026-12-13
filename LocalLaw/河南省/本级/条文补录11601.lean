import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十五条（节选）　在省人民代表大会闭会期间，省人大常委会认为省高级人民法院院长需要撤换的，根据主任会议的提请，决定撤换省高级人民法院院长，并报请全国人大常委会批准。
报请批准或通过与结果记录
-/
def check_a3d9d05d8c08_25 : Rule :=
  ⟨"在省人民代表大会闭会期间，省人大常委会认为省高级人民法院院长需要撤换的，根据主任会议的提请，决定撤换省高级人民法院院长，并", "报请", "全国人大常委会", "批准", .approval⟩
theorem rule_a3d9d05d8c08_25 (e : Evidence) :
    review check_a3d9d05d8c08_25 e = .confirmed ↔ e.scope check_a3d9d05d8c08_25.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a3d9d05d8c08_25.send = .yes ∧ e.recipient check_a3d9d05d8c08_25.office = .yes ∧
      e.purpose check_a3d9d05d8c08_25.act = .yes ∧ outcome check_a3d9d05d8c08_25 e = .yes :=
  confirmed_iff check_a3d9d05d8c08_25 e
example : tests check_a3d9d05d8c08_25 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十四条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职，应当经本宗教的宗教团体同意后，报县级以上人民政府宗教事务部门备案。
备案报送与收件事实
-/
def check_8ac7202f8442_34 : Rule :=
  ⟨"宗教教职人员担任或者离任宗教活动场所主要教职，应当经本宗教的宗教团体同意后，", "报", "县级以上人民政府宗教事务部门", "备案", .filing⟩
theorem rule_8ac7202f8442_34 (e : Evidence) :
    review check_8ac7202f8442_34 e = .confirmed ↔ e.scope check_8ac7202f8442_34.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8ac7202f8442_34.send = .yes ∧ e.recipient check_8ac7202f8442_34.office = .yes ∧
      e.purpose check_8ac7202f8442_34.act = .yes ∧ outcome check_8ac7202f8442_34 e = .yes :=
  confirmed_iff check_8ac7202f8442_34 e
example : tests check_8ac7202f8442_34 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十六条（节选）　依法必须进行招标投标的工程建设项目中，使用财政预算资金、纳入财政管理的政府性专项建设资金、国家融资、国际组织或者外国政府资金的基础设施和公用事业项目，由行政主管部门作为招标人的，应报同级人民政府批准。
报请批准或通过与结果记录
-/
def check_25a91bd07b24_16 : Rule :=
  ⟨"依法必须进行招标投标的工程建设项目中，使用财政预算资金、纳入财政管理的政府性专项建设资金、国家融资、国际组织或者外国政府资金的基础设施和公用事业项目，由行政主管部门作为招标人的，应", "报", "同级人民政府", "批准", .approval⟩
theorem rule_25a91bd07b24_16 (e : Evidence) :
    review check_25a91bd07b24_16 e = .confirmed ↔ e.scope check_25a91bd07b24_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_25a91bd07b24_16.send = .yes ∧ e.recipient check_25a91bd07b24_16.office = .yes ∧
      e.purpose check_25a91bd07b24_16.act = .yes ∧ outcome check_25a91bd07b24_16 e = .yes :=
  confirmed_iff check_25a91bd07b24_16 e
example : tests check_25a91bd07b24_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十一条（节选）　市级和县级文物保护单位分别由省辖市、县级文物行政部门确定，报同级人民政府核定公布，并报省人民政府备案。
备案报送与收件事实
-/
def check_25ba3f7da0ea_11 : Rule :=
  ⟨"市级和县级文物保护单位分别由省辖市、县级文物行政部门确定，报同级人民政府核定公布，并", "报", "省人民政府", "备案", .filing⟩
theorem rule_25ba3f7da0ea_11 (e : Evidence) :
    review check_25ba3f7da0ea_11 e = .confirmed ↔ e.scope check_25ba3f7da0ea_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_25ba3f7da0ea_11.send = .yes ∧ e.recipient check_25ba3f7da0ea_11.office = .yes ∧
      e.purpose check_25ba3f7da0ea_11.act = .yes ∧ outcome check_25ba3f7da0ea_11 e = .yes :=
  confirmed_iff check_25ba3f7da0ea_11 e
example : tests check_25ba3f7da0ea_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三条（节选）　村民委员会的设立、撤销和范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_d0c5150030bb_3 : Rule :=
  ⟨"村民委员会的设立、撤销和范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_d0c5150030bb_3 (e : Evidence) :
    review check_d0c5150030bb_3 e = .confirmed ↔ e.scope check_d0c5150030bb_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d0c5150030bb_3.send = .yes ∧ e.recipient check_d0c5150030bb_3.office = .yes ∧
      e.purpose check_d0c5150030bb_3.act = .yes ∧ outcome check_d0c5150030bb_3 e = .yes :=
  confirmed_iff check_d0c5150030bb_3 e
example : tests check_d0c5150030bb_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五十条（节选）　外国的组织或者个人在本省行政区域内从事测绘活动的，经国家有关部门依法批准后报省人民政府测绘地理信息主管部门备案，在批准的范围和区域内从事测绘活动，并接受所在地测绘地理信息主管部门的监管。
备案报送与收件事实
-/
def check_8d56befcd458_50 : Rule :=
  ⟨"外国的组织或者个人在本省行政区域内从事测绘活动的，经国家有关部门依法批准后", "报", "省人民政府测绘地理信息主管部门", "备案", .filing⟩
theorem rule_8d56befcd458_50 (e : Evidence) :
    review check_8d56befcd458_50 e = .confirmed ↔ e.scope check_8d56befcd458_50.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8d56befcd458_50.send = .yes ∧ e.recipient check_8d56befcd458_50.office = .yes ∧
      e.purpose check_8d56befcd458_50.act = .yes ∧ outcome check_8d56befcd458_50 e = .yes :=
  confirmed_iff check_8d56befcd458_50 e
example : tests check_8d56befcd458_50 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十九条（节选）　省辖市、县（市、区）人民政府统计机构单独制定或者和有关部门共同制定的统计调查项目，报省人民政府统计机构审批。
送交审议或审核与办理记录
-/
def check_13b32714f667_19 : Rule :=
  ⟨"省辖市、县（市、区）人民政府统计机构单独制定或者和有关部门共同制定的统计调查项目，", "报", "省人民政府统计机构", "审批", .review⟩
theorem rule_13b32714f667_19 (e : Evidence) :
    review check_13b32714f667_19 e = .confirmed ↔ e.scope check_13b32714f667_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_13b32714f667_19.send = .yes ∧ e.recipient check_13b32714f667_19.office = .yes ∧
      e.purpose check_13b32714f667_19.act = .yes ∧ outcome check_13b32714f667_19 e = .yes :=
  confirmed_iff check_13b32714f667_19 e
example : tests check_13b32714f667_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十二条（节选）　在本级预算执行中，必须对预算进行调整的，人民政府应当依法编制预算调整方案，列明预算调整的理由、项目、数额、资金来源和绩效目标等，提请同级人民代表大会常务委员会审查批准。
报请批准或通过与结果记录
-/
def check_cf2a0aa1c7dd_32 : Rule :=
  ⟨"在本级预算执行中，必须对预算进行调整的，人民政府应当依法编制预算调整方案，列明预算调整的理由、项目、数额、资金来源和绩效目标等，", "提请", "同级人民代表大会常务委员会", "审查批准", .approval⟩
theorem rule_cf2a0aa1c7dd_32 (e : Evidence) :
    review check_cf2a0aa1c7dd_32 e = .confirmed ↔ e.scope check_cf2a0aa1c7dd_32.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_cf2a0aa1c7dd_32.send = .yes ∧ e.recipient check_cf2a0aa1c7dd_32.office = .yes ∧
      e.purpose check_cf2a0aa1c7dd_32.act = .yes ∧ outcome check_cf2a0aa1c7dd_32 e = .yes :=
  confirmed_iff check_cf2a0aa1c7dd_32 e
example : tests check_cf2a0aa1c7dd_32 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
