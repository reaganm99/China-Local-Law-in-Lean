import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二十七条（节选）　高风险项目的作业人员，应当按照国家有关规定参加安全作业培训，取得专业资格证书后方可上岗。
单类引用要求核对
-/
def check_c815a808ddc9_27 : Rule :=
  ⟨"高风险项目的作业人员，应当", "按照国家有关规定", .national, none, "参加安全作业培训，取得专业资格证书后方可上岗"⟩
theorem rule_c815a808ddc9_27 (e : Evidence) :
    review check_c815a808ddc9_27 e = .conforms ↔ aligned check_c815a808ddc9_27 e :=
  aligned_iff check_c815a808ddc9_27 e
example : tests check_c815a808ddc9_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第九条（节选）　在沿海防护林建设、管理和保护工作中成绩显著的单位和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_ca4279ab4aa8_9 : Rule :=
  ⟨"在沿海防护林建设、管理和保护工作中成绩显著的单位和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_ca4279ab4aa8_9 (e : Evidence) :
    review check_ca4279ab4aa8_9 e = .conforms ↔ aligned check_ca4279ab4aa8_9 e :=
  aligned_iff check_ca4279ab4aa8_9 e
example : tests check_ca4279ab4aa8_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
