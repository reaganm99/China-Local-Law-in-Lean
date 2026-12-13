import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府电力行政主管部门应当组织供电企业制定电力供需平衡方案和限电、停电序位，经自治区人民政府电力行政主管部门审核，报自治区人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_83a6481c4672_13 : Rule :=
  ⟨"设区的市、县（市、区）人民政府电力行政主管部门应当组织供电企业制定电力供需平衡方案和限电、停电序位，经自治区人民政府电力行政主管部门审核，", "报", "自治区人民政府", "批准", .approval⟩
theorem rule_83a6481c4672_13 (e : Evidence) :
    review check_83a6481c4672_13 e = .confirmed ↔ e.scope check_83a6481c4672_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_83a6481c4672_13.send = .yes ∧ e.recipient check_83a6481c4672_13.office = .yes ∧
      e.purpose check_83a6481c4672_13.act = .yes ∧ outcome check_83a6481c4672_13 e = .yes :=
  confirmed_iff check_83a6481c4672_13 e
example : tests check_83a6481c4672_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第七条（节选）　县级以上人民政府农业机械行政主管部门组织编制本地区农业机械化发展规划，报本级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_7e82613b92be_7 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门组织编制本地区农业机械化发展规划，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_7e82613b92be_7 (e : Evidence) :
    review check_7e82613b92be_7 e = .confirmed ↔ e.scope check_7e82613b92be_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_7e82613b92be_7.send = .yes ∧ e.recipient check_7e82613b92be_7.office = .yes ∧
      e.purpose check_7e82613b92be_7.act = .yes ∧ outcome check_7e82613b92be_7 e = .yes :=
  confirmed_iff check_7e82613b92be_7 e
example : tests check_7e82613b92be_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十四条（节选）　县级以上人民政府自然资源主管部门会同发展改革部门制定国土空间相关专项规划编制目录清单，报本级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_2621b1950e60_24 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门会同发展改革部门制定国土空间相关专项规划编制目录清单，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_2621b1950e60_24 (e : Evidence) :
    review check_2621b1950e60_24 e = .confirmed ↔ e.scope check_2621b1950e60_24.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2621b1950e60_24.send = .yes ∧ e.recipient check_2621b1950e60_24.office = .yes ∧
      e.purpose check_2621b1950e60_24.act = .yes ∧ outcome check_2621b1950e60_24 e = .yes :=
  confirmed_iff check_2621b1950e60_24 e
example : tests check_2621b1950e60_24 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十二条（节选）　黄河干流宁夏段流域综合规划，由自治区人民政府编制，依法报国务院批准；黄河干流宁夏段流域专业规划和黄河一级支流宁夏段流域水资源的区域综合规划，由自治区人民政府水行政主管部门会同有关部门和设区的市人民政府编制，报自治区人民政府批准。
报请批准或通过与结果记录
-/
def check_0422c44dafe8_12 : Rule :=
  ⟨"黄河干流宁夏段流域综合规划，由自治区人民政府编制，依法报国务院批准；黄河干流宁夏段流域专业规划和黄河一级支流宁夏段流域水资源的区域综合规划，由自治区人民政府水行政主管部门会同有关部门和设区的市人民政府编制，", "报", "自治区人民政府", "批准", .approval⟩
theorem rule_0422c44dafe8_12 (e : Evidence) :
    review check_0422c44dafe8_12 e = .confirmed ↔ e.scope check_0422c44dafe8_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_0422c44dafe8_12.send = .yes ∧ e.recipient check_0422c44dafe8_12.office = .yes ∧
      e.purpose check_0422c44dafe8_12.act = .yes ∧ outcome check_0422c44dafe8_12 e = .yes :=
  confirmed_iff check_0422c44dafe8_12 e
example : tests check_0422c44dafe8_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十八条（节选）　开采已探明的地热水、矿泉水的，应当向所在地的县级人民政府水行政主管部门提出取水许可申请，经初审后，报自治区人民政府水行政主管部门审批，并向自治区人民政府自然资源主管部门办理采矿许可证，按照水行政主管部门确定的开采量开采。
送交审议或审核与办理记录
-/
def check_0422c44dafe8_38 : Rule :=
  ⟨"开采已探明的地热水、矿泉水的，应当向所在地的县级人民政府水行政主管部门提出取水许可申请，经初审后，", "报", "自治区人民政府水行政主管部门", "审批", .review⟩
theorem rule_0422c44dafe8_38 (e : Evidence) :
    review check_0422c44dafe8_38 e = .confirmed ↔ e.scope check_0422c44dafe8_38.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_0422c44dafe8_38.send = .yes ∧ e.recipient check_0422c44dafe8_38.office = .yes ∧
      e.purpose check_0422c44dafe8_38.act = .yes ∧ outcome check_0422c44dafe8_38 e = .yes :=
  confirmed_iff check_0422c44dafe8_38 e
example : tests check_0422c44dafe8_38 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第九条（节选）　设区的市以上人民政府建设行政主管部门所属的工程造价管理机构，应当调查测算、汇总本地区各类工程材料、人工、设备、施工机械台班等价格信息，报自治区建设行政主管部门审核后定期发布。
送交审议或审核与办理记录
-/
def check_dc8ed44634e3_9 : Rule :=
  ⟨"设区的市以上人民政府建设行政主管部门所属的工程造价管理机构，应当调查测算、汇总本地区各类工程材料、人工、设备、施工机械台班等价格信息，", "报", "自治区建设行政主管部门", "审核", .review⟩
theorem rule_dc8ed44634e3_9 (e : Evidence) :
    review check_dc8ed44634e3_9 e = .confirmed ↔ e.scope check_dc8ed44634e3_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_dc8ed44634e3_9.send = .yes ∧ e.recipient check_dc8ed44634e3_9.office = .yes ∧
      e.purpose check_dc8ed44634e3_9.act = .yes ∧ outcome check_dc8ed44634e3_9 e = .yes :=
  confirmed_iff check_dc8ed44634e3_9 e
example : tests check_dc8ed44634e3_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十二条（节选）　自治区人民政府自然资源主管部门会同发展改革部门编制全区基础测绘规划，报自治区人民政府批准后组织实施。
报请批准或通过与结果记录
-/
def check_2ddb56b6a1aa_12 : Rule :=
  ⟨"自治区人民政府自然资源主管部门会同发展改革部门编制全区基础测绘规划，", "报", "自治区人民政府", "批准", .approval⟩
theorem rule_2ddb56b6a1aa_12 (e : Evidence) :
    review check_2ddb56b6a1aa_12 e = .confirmed ↔ e.scope check_2ddb56b6a1aa_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2ddb56b6a1aa_12.send = .yes ∧ e.recipient check_2ddb56b6a1aa_12.office = .yes ∧
      e.purpose check_2ddb56b6a1aa_12.act = .yes ∧ outcome check_2ddb56b6a1aa_12 e = .yes :=
  confirmed_iff check_2ddb56b6a1aa_12 e
example : tests check_2ddb56b6a1aa_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十五条（节选）　编制、更新失信惩戒措施补充清单应当公开征求意见，报本级人民政府同意后向社会公布。
报请批准或通过与结果记录
-/
def check_54615066a49c_45 : Rule :=
  ⟨"编制、更新失信惩戒措施补充清单应当公开征求意见，", "报", "本级人民政府", "同意", .approval⟩
theorem rule_54615066a49c_45 (e : Evidence) :
    review check_54615066a49c_45 e = .confirmed ↔ e.scope check_54615066a49c_45.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_54615066a49c_45.send = .yes ∧ e.recipient check_54615066a49c_45.office = .yes ∧
      e.purpose check_54615066a49c_45.act = .yes ∧ outcome check_54615066a49c_45 e = .yes :=
  confirmed_iff check_54615066a49c_45 e
example : tests check_54615066a49c_45 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十一条（节选）　封禁保护区的具体范围，由自治区人民政府按照国家和自治区防沙治沙规划确定并公布；预防保护区和治理利用区的具体范围，由县级以上人民政府报自治区人民政府批准后公布。
报请批准或通过与结果记录
-/
def check_e821804081ee_11 : Rule :=
  ⟨"封禁保护区的具体范围，由自治区人民政府按照国家和自治区防沙治沙规划确定并公布；预防保护区和治理利用区的具体范围，由县级以上人民政府", "报", "自治区人民政府", "批准", .approval⟩
theorem rule_e821804081ee_11 (e : Evidence) :
    review check_e821804081ee_11 e = .confirmed ↔ e.scope check_e821804081ee_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e821804081ee_11.send = .yes ∧ e.recipient check_e821804081ee_11.office = .yes ∧
      e.purpose check_e821804081ee_11.act = .yes ∧ outcome check_e821804081ee_11 e = .yes :=
  confirmed_iff check_e821804081ee_11 e
example : tests check_e821804081ee_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
