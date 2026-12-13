import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第三条（节选）　村民委员会的设立、撤销、范围调整，由乡、民族乡、镇人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_d25459ebc595_3 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡、民族乡、镇人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_d25459ebc595_3 (e : Evidence) :
    review check_d25459ebc595_3 e = .confirmed ↔ e.scope check_d25459ebc595_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d25459ebc595_3.send = .yes ∧ e.recipient check_d25459ebc595_3.office = .yes ∧
      e.purpose check_d25459ebc595_3.act = .yes ∧ outcome check_d25459ebc595_3 e = .yes :=
  confirmed_iff check_d25459ebc595_3 e
example : tests check_d25459ebc595_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第三十条（节选）　博物馆（陈列馆）、图书馆、宗教活动场所和其他文物收藏单位收藏的文物（以下简称馆藏文物），由收藏单位根据国家有关文物定级标准区分文物等级，按照馆藏文物的等级设置档案，建立严格的管理制度，加强管理，并报主管的文物行政部门备案。
备案报送与收件事实
-/
def check_51bd77633b37_30 : Rule :=
  ⟨"博物馆（陈列馆）、图书馆、宗教活动场所和其他文物收藏单位收藏的文物（以下简称馆藏文物），由收藏单位根据国家有关文物定级标准区分文物等级，按照馆藏文物的等级设置档案，建立严格的管理制度，加强管理，并", "报", "主管的文物行政部门", "备案", .filing⟩
theorem rule_51bd77633b37_30 (e : Evidence) :
    review check_51bd77633b37_30 e = .confirmed ↔ e.scope check_51bd77633b37_30.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_51bd77633b37_30.send = .yes ∧ e.recipient check_51bd77633b37_30.office = .yes ∧
      e.purpose check_51bd77633b37_30.act = .yes ∧ outcome check_51bd77633b37_30 e = .yes :=
  confirmed_iff check_51bd77633b37_30 e
example : tests check_51bd77633b37_30 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十三条（节选）　自治条例、单行条例的解释经常务委员会会议审议通过后，报全国人民代表大会常务委员会批准后生效。
报请批准或通过与结果记录
-/
def check_53969ad9ee78_63 : Rule :=
  ⟨"自治条例、单行条例的解释经常务委员会会议审议通过后，", "报", "全国人民代表大会常务委员会", "批准", .approval⟩
theorem rule_53969ad9ee78_63 (e : Evidence) :
    review check_53969ad9ee78_63 e = .confirmed ↔ e.scope check_53969ad9ee78_63.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_53969ad9ee78_63.send = .yes ∧ e.recipient check_53969ad9ee78_63.office = .yes ∧
      e.purpose check_53969ad9ee78_63.act = .yes ∧ outcome check_53969ad9ee78_63 e = .yes :=
  confirmed_iff check_53969ad9ee78_63 e
example : tests check_53969ad9ee78_63 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
