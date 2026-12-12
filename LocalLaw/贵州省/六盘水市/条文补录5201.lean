import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第九条（节选）　在生活垃圾分类管理工作以及相关综合利用活动中做出显著成绩的单位和个人，按照国家和省的有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_df16c6745c49_9 : Rule :=
  ⟨"在生活垃圾分类管理工作以及相关综合利用活动中做出显著成绩的单位和个人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_df16c6745c49_9 (e : Evidence) :
    review check_df16c6745c49_9 e = .conforms ↔ aligned check_df16c6745c49_9 e :=
  aligned_iff check_df16c6745c49_9 e
example : tests check_df16c6745c49_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
