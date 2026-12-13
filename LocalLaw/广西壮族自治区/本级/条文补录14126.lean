import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十三条（节选）　农业环境污染综合整治区的划定范围和治理方案，由县级以上人民政府农业行政主管部门会同同级人民政府土地、环境保护行政主管部门拟订，报同级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_38c2bb4ab0e1_23 : Rule :=
  ⟨"农业环境污染综合整治区的划定范围和治理方案，由县级以上人民政府农业行政主管部门会同同级人民政府土地、环境保护行政主管部门拟订，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_38c2bb4ab0e1_23 (e : Evidence) :
    review check_38c2bb4ab0e1_23 e = .confirmed ↔ e.scope check_38c2bb4ab0e1_23.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_38c2bb4ab0e1_23.send = .yes ∧ e.recipient check_38c2bb4ab0e1_23.office = .yes ∧
      e.purpose check_38c2bb4ab0e1_23.act = .yes ∧ outcome check_38c2bb4ab0e1_23 e = .yes :=
  confirmed_iff check_38c2bb4ab0e1_23 e
example : tests check_38c2bb4ab0e1_23 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十六条（节选）　自治区人民政府农业农村、自然资源主管部门应当会同生态环境主管部门根据调查和风险评估结果，按照土壤污染程度和相关标准将农用地划分为优先保护类、安全利用类、严格管控类，报自治区人民政府审定。
送交审议或审核与办理记录
-/
def check_47c7ed41ecfb_36 : Rule :=
  ⟨"自治区人民政府农业农村、自然资源主管部门应当会同生态环境主管部门根据调查和风险评估结果，按照土壤污染程度和相关标准将农用地划分为优先保护类、安全利用类、严格管控类，", "报", "自治区人民政府", "审定", .review⟩
theorem rule_47c7ed41ecfb_36 (e : Evidence) :
    review check_47c7ed41ecfb_36 e = .confirmed ↔ e.scope check_47c7ed41ecfb_36.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_47c7ed41ecfb_36.send = .yes ∧ e.recipient check_47c7ed41ecfb_36.office = .yes ∧
      e.purpose check_47c7ed41ecfb_36.act = .yes ∧ outcome check_47c7ed41ecfb_36 e = .yes :=
  confirmed_iff check_47c7ed41ecfb_36 e
example : tests check_47c7ed41ecfb_36 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十二条（节选）　城市、镇控制性详细规划应当依法编制和审批；乡控制性详细规划由乡人民政府组织编制，报上一级人民政府审批。
送交审议或审核与办理记录
-/
def check_eb01f3285929_12 : Rule :=
  ⟨"城市、镇控制性详细规划应当依法编制和审批；乡控制性详细规划由乡人民政府组织编制，", "报", "上一级人民政府", "审批", .review⟩
theorem rule_eb01f3285929_12 (e : Evidence) :
    review check_eb01f3285929_12 e = .confirmed ↔ e.scope check_eb01f3285929_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_eb01f3285929_12.send = .yes ∧ e.recipient check_eb01f3285929_12.office = .yes ∧
      e.purpose check_eb01f3285929_12.act = .yes ∧ outcome check_eb01f3285929_12 e = .yes :=
  confirmed_iff check_eb01f3285929_12 e
example : tests check_eb01f3285929_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第七条（节选）　专业规划由所在地的设区的市、县级人民政府有关部门编制，征求相关部门意见后，报本级人民政府批准。
报请批准或通过与结果记录
-/
def check_1082d7ebd9a5_7 : Rule :=
  ⟨"专业规划由所在地的设区的市、县级人民政府有关部门编制，征求相关部门意见后，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_1082d7ebd9a5_7 (e : Evidence) :
    review check_1082d7ebd9a5_7 e = .confirmed ↔ e.scope check_1082d7ebd9a5_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1082d7ebd9a5_7.send = .yes ∧ e.recipient check_1082d7ebd9a5_7.office = .yes ∧
      e.purpose check_1082d7ebd9a5_7.act = .yes ∧ outcome check_1082d7ebd9a5_7 e = .yes :=
  confirmed_iff check_1082d7ebd9a5_7 e
example : tests check_1082d7ebd9a5_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十三条（节选）　与水库水面相连的山坡林木按照水源林管护，并报林业行政主管部门备案。
备案报送与收件事实
-/
def check_2a70b631d5a6_23 : Rule :=
  ⟨"与水库水面相连的山坡林木按照水源林管护，并", "报", "林业行政主管部门", "备案", .filing⟩
theorem rule_2a70b631d5a6_23 (e : Evidence) :
    review check_2a70b631d5a6_23 e = .confirmed ↔ e.scope check_2a70b631d5a6_23.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2a70b631d5a6_23.send = .yes ∧ e.recipient check_2a70b631d5a6_23.office = .yes ∧
      e.purpose check_2a70b631d5a6_23.act = .yes ∧ outcome check_2a70b631d5a6_23 e = .yes :=
  confirmed_iff check_2a70b631d5a6_23 e
example : tests check_2a70b631d5a6_23 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第七条（节选）　滩地的利用，由河道主管机关会同国土资源、渔业、建设等有关部门制定规划，报县级以上人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_43bbf5a33ccd_7 : Rule :=
  ⟨"滩地的利用，由河道主管机关会同国土资源、渔业、建设等有关部门制定规划，", "报", "县级以上人民政府", "批准", .approval⟩
theorem rule_43bbf5a33ccd_7 (e : Evidence) :
    review check_43bbf5a33ccd_7 e = .confirmed ↔ e.scope check_43bbf5a33ccd_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_43bbf5a33ccd_7.send = .yes ∧ e.recipient check_43bbf5a33ccd_7.office = .yes ∧
      e.purpose check_43bbf5a33ccd_7.act = .yes ∧ outcome check_43bbf5a33ccd_7 e = .yes :=
  confirmed_iff check_43bbf5a33ccd_7 e
example : tests check_43bbf5a33ccd_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十五条（节选）　河道防洪（含排涝、防潮，下同）整治规划，按河道管理权限由河道主管机关会同计划、交通、建设等有关部门编制，报同级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_43bbf5a33ccd_15 : Rule :=
  ⟨"河道防洪（含排涝、防潮，下同）整治规划，按河道管理权限由河道主管机关会同计划、交通、建设等有关部门编制，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_43bbf5a33ccd_15 (e : Evidence) :
    review check_43bbf5a33ccd_15 e = .confirmed ↔ e.scope check_43bbf5a33ccd_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_43bbf5a33ccd_15.send = .yes ∧ e.recipient check_43bbf5a33ccd_15.office = .yes ∧
      e.purpose check_43bbf5a33ccd_15.act = .yes ∧ outcome check_43bbf5a33ccd_15 e = .yes :=
  confirmed_iff check_43bbf5a33ccd_15 e
example : tests check_43bbf5a33ccd_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十三条（节选）　通航河流已建桥梁和其他建筑物造成断航、碍航和航道淤积，需要恢复通航且具备恢复通航条件的，由县级以上人民政府交通运输主管部门会同发展改革、水行政主管部门，根据通航需要提出复航方案，按照航道管理权限报本级人民政府决定。
提请决定与决定记录
-/
def check_d04208e346a6_23 : Rule :=
  ⟨"通航河流已建桥梁和其他建筑物造成断航、碍航和航道淤积，需要恢复通航且具备恢复通航条件的，由县级以上人民政府交通运输主管部门会同发展改革、水行政主管部门，根据通航需要提出复航方案，按照航道管理权限", "报", "本级人民政府", "决定", .decision⟩
theorem rule_d04208e346a6_23 (e : Evidence) :
    review check_d04208e346a6_23 e = .confirmed ↔ e.scope check_d04208e346a6_23.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d04208e346a6_23.send = .yes ∧ e.recipient check_d04208e346a6_23.office = .yes ∧
      e.purpose check_d04208e346a6_23.act = .yes ∧ outcome check_d04208e346a6_23 e = .yes :=
  confirmed_iff check_d04208e346a6_23 e
example : tests check_d04208e346a6_23 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十三条（节选）　境外组织或者个人在本自治区行政区域内进行非物质文化遗产调查活动，应当报自治区人民政府文化主管部门批准，并在调查结束后，及时将调查报告以及实物图片、资料复制件提交自治区人民政府文化主管部门。
报请批准或通过与结果记录
-/
def check_f7666d3403b1_13 : Rule :=
  ⟨"境外组织或者个人在本自治区行政区域内进行非物质文化遗产调查活动，应当", "报", "自治区人民政府文化主管部门", "批准", .approval⟩
theorem rule_f7666d3403b1_13 (e : Evidence) :
    review check_f7666d3403b1_13 e = .confirmed ↔ e.scope check_f7666d3403b1_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f7666d3403b1_13.send = .yes ∧ e.recipient check_f7666d3403b1_13.office = .yes ∧
      e.purpose check_f7666d3403b1_13.act = .yes ∧ outcome check_f7666d3403b1_13 e = .yes :=
  confirmed_iff check_f7666d3403b1_13 e
example : tests check_f7666d3403b1_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
