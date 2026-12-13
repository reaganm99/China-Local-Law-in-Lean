import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十五条（节选）　设区的市的人民代表大会及其常务委员会制定地方性法规和民族自治地方的人民代表大会制定自治条例、单行条例，应当报请省人大常委会批准。
报请批准或通过与结果记录
-/
def check_f96c7ddec92d_55 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定地方性法规和民族自治地方的人民代表大会制定自治条例、单行条例，应当", "报请", "省人大常委会", "批准", .approval⟩
theorem rule_f96c7ddec92d_55 (e : Evidence) :
    review check_f96c7ddec92d_55 e = .confirmed ↔ e.scope check_f96c7ddec92d_55.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f96c7ddec92d_55.send = .yes ∧ e.recipient check_f96c7ddec92d_55.office = .yes ∧
      e.purpose check_f96c7ddec92d_55.act = .yes ∧ outcome check_f96c7ddec92d_55 e = .yes :=
  confirmed_iff check_f96c7ddec92d_55 e
example : tests check_f96c7ddec92d_55 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十六条（节选）　设区的市的人民代表大会及其常务委员会制定的地方性法规和民族自治地方的人民代表大会制定的自治条例、单行条例的规定，需要进一步明确具体含义的，或者施行后出现新的情况需要明确适用依据的，分别由设区的市、民族自治地方的人民代表大会常务委员会解释，报省人大常委会批准。
报请批准或通过与结果记录
-/
def check_f96c7ddec92d_66 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的地方性法规和民族自治地方的人民代表大会制定的自治条例、单行条例的规定，需要进一步明确具体含义的，或者施行后出现新的情况需要明确适用依据的，分别由设区的市、民族自治地方的人民代表大会常务委员会解释，", "报", "省人大常委会", "批准", .approval⟩
theorem rule_f96c7ddec92d_66 (e : Evidence) :
    review check_f96c7ddec92d_66 e = .confirmed ↔ e.scope check_f96c7ddec92d_66.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f96c7ddec92d_66.send = .yes ∧ e.recipient check_f96c7ddec92d_66.office = .yes ∧
      e.purpose check_f96c7ddec92d_66.act = .yes ∧ outcome check_f96c7ddec92d_66 e = .yes :=
  confirmed_iff check_f96c7ddec92d_66 e
example : tests check_f96c7ddec92d_66 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十一条（节选）　乡、镇人民代表大会代表具体名额由不设区的市、市辖区、县、自治县的人民代表大会常务委员会依照本实施细则确定，报上一级人民代表大会常务委员会备案。
备案报送与收件事实
-/
def check_0c99e12c1a6d_11 : Rule :=
  ⟨"乡、镇人民代表大会代表具体名额由不设区的市、市辖区、县、自治县的人民代表大会常务委员会依照本实施细则确定，", "报", "上一级人民代表大会常务委员会", "备案", .filing⟩
theorem rule_0c99e12c1a6d_11 (e : Evidence) :
    review check_0c99e12c1a6d_11 e = .confirmed ↔ e.scope check_0c99e12c1a6d_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_0c99e12c1a6d_11.send = .yes ∧ e.recipient check_0c99e12c1a6d_11.office = .yes ∧
      e.purpose check_0c99e12c1a6d_11.act = .yes ∧ outcome check_0c99e12c1a6d_11 e = .yes :=
  confirmed_iff check_0c99e12c1a6d_11 e
example : tests check_0c99e12c1a6d_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十一条（节选）　经省人民政府批准，农村集体经济组织并入国有农场后又退出的，土地所有权或者使用权的确定，由市县人民政府根据有关法律、法规和本条例规定商有关单位提出方案，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_21ef2179a007_11 : Rule :=
  ⟨"经省人民政府批准，农村集体经济组织并入国有农场后又退出的，土地所有权或者使用权的确定，由市县人民政府根据有关法律、法规和本条例规定商有关单位提出方案，", "报", "省人民政府", "批准", .approval⟩
theorem rule_21ef2179a007_11 (e : Evidence) :
    review check_21ef2179a007_11 e = .confirmed ↔ e.scope check_21ef2179a007_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_21ef2179a007_11.send = .yes ∧ e.recipient check_21ef2179a007_11.office = .yes ∧
      e.purpose check_21ef2179a007_11.act = .yes ∧ outcome check_21ef2179a007_11 e = .yes :=
  confirmed_iff check_21ef2179a007_11 e
example : tests check_21ef2179a007_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
