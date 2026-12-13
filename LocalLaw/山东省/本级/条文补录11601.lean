import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十八条（节选）　预算审查委员会根据代表的审查意见，对预算草案、预算调整方案、预算执行情况的报告和决算草案进行审查，向大会提出审查结果的报告，并由主席团将预算、预算调整方案、预算执行情况和决算的决议草案提请大会全体会议表决。
交付表决与表决记录
-/
def check_f76d631a3164_18 : Rule :=
  ⟨"预算审查委员会根据代表的审查意见，对预算草案、预算调整方案、预算执行情况的报告和决算草案进行审查，向大会提出审查结果的报告，并由主席团将预算、预算调整方案、预算执行情况和决算的决议草案", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_f76d631a3164_18 (e : Evidence) :
    review check_f76d631a3164_18 e = .confirmed ↔ e.scope check_f76d631a3164_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f76d631a3164_18.send = .yes ∧ e.recipient check_f76d631a3164_18.office = .yes ∧
      e.purpose check_f76d631a3164_18.act = .yes ∧ outcome check_f76d631a3164_18 e = .yes :=
  confirmed_iff check_f76d631a3164_18 e
example : tests check_f76d631a3164_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十二条（节选）　省人民代表大会会议期间，省人民代表大会常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长提出辞职的，由主席团将其辞职请求交由各代表团审议后，提请大会全体会议决定。
提请决定与决定记录
-/
def check_54d1c01650ec_52 : Rule :=
  ⟨"省人民代表大会会议期间，省人民代表大会常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长提出辞职的，由主席团将其辞职请求交由各代表团审议后，", "提请", "大会全体会议", "决定", .decision⟩
theorem rule_54d1c01650ec_52 (e : Evidence) :
    review check_54d1c01650ec_52 e = .confirmed ↔ e.scope check_54d1c01650ec_52.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_54d1c01650ec_52.send = .yes ∧ e.recipient check_54d1c01650ec_52.office = .yes ∧
      e.purpose check_54d1c01650ec_52.act = .yes ∧ outcome check_54d1c01650ec_52 e = .yes :=
  confirmed_iff check_54d1c01650ec_52 e
example : tests check_54d1c01650ec_52 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十九条（节选）　幼儿园园长应当具备国家和省规定的任职条件，由举办者任命或者聘任，报主管的教育行政部门备案。
备案报送与收件事实
-/
def check_1aa457435d95_49 : Rule :=
  ⟨"幼儿园园长应当具备国家和省规定的任职条件，由举办者任命或者聘任，", "报", "主管的教育行政部门", "备案", .filing⟩
theorem rule_1aa457435d95_49 (e : Evidence) :
    review check_1aa457435d95_49 e = .confirmed ↔ e.scope check_1aa457435d95_49.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1aa457435d95_49.send = .yes ∧ e.recipient check_1aa457435d95_49.office = .yes ∧
      e.purpose check_1aa457435d95_49.act = .yes ∧ outcome check_1aa457435d95_49 e = .yes :=
  confirmed_iff check_1aa457435d95_49 e
example : tests check_1aa457435d95_49 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第四十三条（节选）　本省河流入海河口与海域的分界线，由省海洋行政主管部门会同省水利、黄河河务等有关部门划定后，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_26f07fd0c6c7_43 : Rule :=
  ⟨"本省河流入海河口与海域的分界线，由省海洋行政主管部门会同省水利、黄河河务等有关部门划定后，", "报", "省人民政府", "批准", .approval⟩
theorem rule_26f07fd0c6c7_43 (e : Evidence) :
    review check_26f07fd0c6c7_43 e = .confirmed ↔ e.scope check_26f07fd0c6c7_43.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_26f07fd0c6c7_43.send = .yes ∧ e.recipient check_26f07fd0c6c7_43.office = .yes ∧
      e.purpose check_26f07fd0c6c7_43.act = .yes ∧ outcome check_26f07fd0c6c7_43 e = .yes :=
  confirmed_iff check_26f07fd0c6c7_43 e
example : tests check_26f07fd0c6c7_43 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十三条（节选）　决议草案提请大会全体会议表决。
交付表决与表决记录
-/
def check_effea198ecce_13 : Rule :=
  ⟨"决议草案", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_effea198ecce_13 (e : Evidence) :
    review check_effea198ecce_13 e = .confirmed ↔ e.scope check_effea198ecce_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_effea198ecce_13.send = .yes ∧ e.recipient check_effea198ecce_13.office = .yes ∧
      e.purpose check_effea198ecce_13.act = .yes ∧ outcome check_effea198ecce_13 e = .yes :=
  confirmed_iff check_effea198ecce_13 e
example : tests check_effea198ecce_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
