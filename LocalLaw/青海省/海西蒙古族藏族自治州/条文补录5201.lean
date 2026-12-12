import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第五条（节选）　国家综合性消防救援队、专职消防队依照国家规定承担重大灾害事故和其他以抢救遇险人员生命为主的应急救援工作，县级以上人民政府应当为国家综合性消防救援队、政府专职消防队开展应急救援工作配备相应的应急救援装备，并按事权合理保障工作经费。
单类引用要求核对
-/
def check_edf68f6de4a6_5 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队", "依照国家规定", .national, none, "承担重大灾害事故和其他以抢救遇险人员生命为主的应急救援工作，县级以上人民政府应当为国家综合性消防救援队、政府专职消防队开展应急救援工作配备相应的应急救援装备，并按事权合理保障工作经费"⟩
theorem rule_edf68f6de4a6_5 (e : Evidence) :
    review check_edf68f6de4a6_5 e = .conforms ↔ aligned check_edf68f6de4a6_5 e :=
  aligned_iff check_edf68f6de4a6_5 e
example : tests check_edf68f6de4a6_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
