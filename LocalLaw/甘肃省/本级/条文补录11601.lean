import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第十五条（节选）　经省人大常委会任命的国家机关工作人员需撤销职务的，依法提请省人大常委会审议决定。
提请决定与决定记录
-/
def check_ca15c11ff6fa_15 : Rule :=
  ⟨"经省人大常委会任命的国家机关工作人员需撤销职务的，依法", "提请", "省人大常委会", "审议决定", .decision⟩
theorem rule_ca15c11ff6fa_15 (e : Evidence) :
    review check_ca15c11ff6fa_15 e = .confirmed ↔ e.scope check_ca15c11ff6fa_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_ca15c11ff6fa_15.send = .yes ∧ e.recipient check_ca15c11ff6fa_15.office = .yes ∧
      e.purpose check_ca15c11ff6fa_15.act = .yes ∧ outcome check_ca15c11ff6fa_15 e = .yes :=
  confirmed_iff check_ca15c11ff6fa_15 e
example : tests check_ca15c11ff6fa_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十一条（节选）　聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡需另加百分之五代表名额的，由县级人民代表大会常务委员会提出，经上一级人民代表大会常务委员会汇总报送省人民代表大会常务委员会决定。
提请决定与决定记录
-/
def check_c41837ddbaee_21 : Rule :=
  ⟨"聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡需另加百分之五代表名额的，由县级人民代表大会常务委员会提出，经上一级人民代表大会常务委员会汇总", "报送", "省人民代表大会常务委员会", "决定", .decision⟩
theorem rule_c41837ddbaee_21 (e : Evidence) :
    review check_c41837ddbaee_21 e = .confirmed ↔ e.scope check_c41837ddbaee_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c41837ddbaee_21.send = .yes ∧ e.recipient check_c41837ddbaee_21.office = .yes ∧
      e.purpose check_c41837ddbaee_21.act = .yes ∧ outcome check_c41837ddbaee_21 e = .yes :=
  confirmed_iff check_c41837ddbaee_21 e
example : tests check_c41837ddbaee_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第八条（节选）　制定或者修改村民自治章程、村规民约，应当在村党组织的指导下，广泛征求村民的意见，经村民会议讨论通过后报乡镇人民政府备案。
备案报送与收件事实
-/
def check_1363eea8ec3d_8 : Rule :=
  ⟨"制定或者修改村民自治章程、村规民约，应当在村党组织的指导下，广泛征求村民的意见，经村民会议讨论通过后", "报", "乡镇人民政府", "备案", .filing⟩
theorem rule_1363eea8ec3d_8 (e : Evidence) :
    review check_1363eea8ec3d_8 e = .confirmed ↔ e.scope check_1363eea8ec3d_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1363eea8ec3d_8.send = .yes ∧ e.recipient check_1363eea8ec3d_8.office = .yes ∧
      e.purpose check_1363eea8ec3d_8.act = .yes ∧ outcome check_1363eea8ec3d_8 e = .yes :=
  confirmed_iff check_1363eea8ec3d_8 e
example : tests check_1363eea8ec3d_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十五条（节选）　矿山企业每年应编制安全技术措施专项费用的提取和使用计划，年终将计划执行情况向上一级主管部门报告，并报当地劳动行政主管部门备案。
备案报送与收件事实
-/
def check_921601252106_15 : Rule :=
  ⟨"矿山企业每年应编制安全技术措施专项费用的提取和使用计划，年终将计划执行情况向上一级主管部门报告，并", "报", "当地劳动行政主管部门", "备案", .filing⟩
theorem rule_921601252106_15 (e : Evidence) :
    review check_921601252106_15 e = .confirmed ↔ e.scope check_921601252106_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_921601252106_15.send = .yes ∧ e.recipient check_921601252106_15.office = .yes ∧
      e.purpose check_921601252106_15.act = .yes ∧ outcome check_921601252106_15 e = .yes :=
  confirmed_iff check_921601252106_15 e
example : tests check_921601252106_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十四条（节选）　水利工程设施管理和保护范围的划定，其所有者或者管理者应当提出划定方案，经所在地县级以上人民政府水行政主管部门会同自然资源、生态环境等部门依法审核后，报县级以上人民政府批准并向社会公布。
报请批准或通过与结果记录
-/
def check_a3309b8c371f_14 : Rule :=
  ⟨"水利工程设施管理和保护范围的划定，其所有者或者管理者应当提出划定方案，经所在地县级以上人民政府水行政主管部门会同自然资源、生态环境等部门依法审核后，", "报", "县级以上人民政府", "批准", .approval⟩
theorem rule_a3309b8c371f_14 (e : Evidence) :
    review check_a3309b8c371f_14 e = .confirmed ↔ e.scope check_a3309b8c371f_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a3309b8c371f_14.send = .yes ∧ e.recipient check_a3309b8c371f_14.office = .yes ∧
      e.purpose check_a3309b8c371f_14.act = .yes ∧ outcome check_a3309b8c371f_14 e = .yes :=
  confirmed_iff check_a3309b8c371f_14 e
example : tests check_a3309b8c371f_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
