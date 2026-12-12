import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十三条（节选）　生产、使用含挥发性有机物的原辅材料和产品，应当按照国家规定在密闭空间、设备中进行并安装、使用污染防治设施；
单类引用要求核对
-/
def check_4b13ea9cd0e2_13 : Rule :=
  ⟨"生产、使用含挥发性有机物的原辅材料和产品，应当", "按照国家规定", .national, none, "在密闭空间、设备中进行并安装、使用污染防治设施"⟩
theorem rule_4b13ea9cd0e2_13 (e : Evidence) :
    review check_4b13ea9cd0e2_13 e = .conforms ↔ aligned check_4b13ea9cd0e2_13 e :=
  aligned_iff check_4b13ea9cd0e2_13 e
example : tests check_4b13ea9cd0e2_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
