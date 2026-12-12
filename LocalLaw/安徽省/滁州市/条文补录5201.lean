import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十一条（节选）　依照国家规定，建立和完善市场主体信用记录档案，规范市场主体信用认定及公示，建立健全信用修复、异议申诉等机制。
单类引用要求核对
-/
def check_3a4a2cfe2c46_41 : Rule :=
  ⟨"", "依照国家规定", .national, none, "建立和完善市场主体信用记录档案，规范市场主体信用认定及公示，建立健全信用修复、异议申诉等机制"⟩
theorem rule_3a4a2cfe2c46_41 (e : Evidence) :
    review check_3a4a2cfe2c46_41 e = .conforms ↔ aligned check_3a4a2cfe2c46_41 e :=
  aligned_iff check_3a4a2cfe2c46_41 e
example : tests check_3a4a2cfe2c46_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十三条（节选）　物业服务收费实行政府指导价的，具体范围和收费标准由市价格管理部门按照国家、省有关规定，根据物业服务成本变化情况等因素，定期对物业服务等级的基准价和浮动幅度进行评估，并根据评估结果适时调整。
两类引用要求核对
-/
def check_a25b383dc692_23 : Rule :=
  ⟨"物业服务收费实行政府指导价的，具体范围和收费标准由市价格管理部门", "按照国家、省有关规定", .national, (some .provincial), "根据物业服务成本变化情况等因素，定期对物业服务等级的基准价和浮动幅度进行评估，并根据评估结果适时调整"⟩
theorem rule_a25b383dc692_23 (e : Evidence) :
    review check_a25b383dc692_23 e = .conforms ↔ aligned check_a25b383dc692_23 e :=
  aligned_iff check_a25b383dc692_23 e
example : tests check_a25b383dc692_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
