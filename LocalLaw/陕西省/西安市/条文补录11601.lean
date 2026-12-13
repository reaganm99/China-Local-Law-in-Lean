import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十三条（节选）　保护利用方案及相关协议，应当根据不可移动文物的等级报上一级文物行政部门备案；涉及需要审批的事项，依照法律、法规的规定执行。
备案报送与收件事实
-/
def check_01dfc3440344_43 : Rule :=
  ⟨"保护利用方案及相关协议，应当根据不可移动文物的等级", "报", "上一级文物行政部门", "备案", .filing⟩
theorem rule_01dfc3440344_43 (e : Evidence) :
    review check_01dfc3440344_43 e = .confirmed ↔ e.scope check_01dfc3440344_43.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_01dfc3440344_43.send = .yes ∧ e.recipient check_01dfc3440344_43.office = .yes ∧
      e.purpose check_01dfc3440344_43.act = .yes ∧ outcome check_01dfc3440344_43 e = .yes :=
  confirmed_iff check_01dfc3440344_43 e
example : tests check_01dfc3440344_43 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十九条（节选）　按照本条例规定应当建设污水处理设施、再生水利用设施的工程项目，建设单位应当将污水处理设施、再生水利用设施设计方案报水行政主管部门审查。
送交审议或审核与办理记录
-/
def check_c71cad8116bb_19 : Rule :=
  ⟨"按照本条例规定应当建设污水处理设施、再生水利用设施的工程项目，建设单位应当将污水处理设施、再生水利用设施设计方案", "报", "水行政主管部门", "审查", .review⟩
theorem rule_c71cad8116bb_19 (e : Evidence) :
    review check_c71cad8116bb_19 e = .confirmed ↔ e.scope check_c71cad8116bb_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c71cad8116bb_19.send = .yes ∧ e.recipient check_c71cad8116bb_19.office = .yes ∧
      e.purpose check_c71cad8116bb_19.act = .yes ∧ outcome check_c71cad8116bb_19 e = .yes :=
  confirmed_iff check_c71cad8116bb_19 e
example : tests check_c71cad8116bb_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
