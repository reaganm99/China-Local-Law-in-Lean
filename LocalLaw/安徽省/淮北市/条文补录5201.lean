import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第二十六条（节选）　物业服务收费实行政府指导价的，具体范围和收费标准由发展改革部门按照国家和省有关规定，根据物业服务成本变化情况等因素，每三年对物业服务等级的基准价和浮动幅度进行评估，并根据评估结果适时调整。
两类引用要求核对
-/
def check_edf1389b5a53_26 : Rule :=
  ⟨"物业服务收费实行政府指导价的，具体范围和收费标准由发展改革部门", "按照国家和省有关规定", .national, (some .provincial), "根据物业服务成本变化情况等因素，每三年对物业服务等级的基准价和浮动幅度进行评估，并根据评估结果适时调整"⟩
theorem rule_edf1389b5a53_26 (e : Evidence) :
    review check_edf1389b5a53_26 e = .conforms ↔ aligned check_edf1389b5a53_26 e :=
  aligned_iff check_edf1389b5a53_26 e
example : tests check_edf1389b5a53_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第三十条（节选）　民政部门依法对养老服务机构服务质量、安全、运营进行监督管理，会同市场监管部门推进养老服务标准化体系建设，按照国家规定，定期对养老机构的设施设备、人员配备、管理水平、服务质量、老年人及其家属满意度进行综合评定。
单类引用要求核对
-/
def check_3ac151d1dd43_30 : Rule :=
  ⟨"民政部门依法对养老服务机构服务质量、安全、运营进行监督管理，会同市场监管部门推进养老服务标准化体系建设，", "按照国家规定", .national, none, "定期对养老机构的设施设备、人员配备、管理水平、服务质量、老年人及其家属满意度进行综合评定"⟩
theorem rule_3ac151d1dd43_30 (e : Evidence) :
    review check_3ac151d1dd43_30 e = .conforms ↔ aligned check_3ac151d1dd43_30 e :=
  aligned_iff check_3ac151d1dd43_30 e
example : tests check_3ac151d1dd43_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
