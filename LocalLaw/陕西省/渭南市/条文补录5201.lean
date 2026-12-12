import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十七条（节选）　确因特殊情况需要更名的，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_6bd8705c5241_27 : Rule :=
  ⟨"确因特殊情况需要更名的，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_6bd8705c5241_27 (e : Evidence) :
    review check_6bd8705c5241_27 e = .conforms ↔ aligned check_6bd8705c5241_27 e :=
  aligned_iff check_6bd8705c5241_27 e
example : tests check_6bd8705c5241_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十九条（节选）　生产、使用含挥发性有机物的原辅材料和产品，应当按照国家规定在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放。
单类引用要求核对
-/
def check_baec4ad0fda2_19 : Rule :=
  ⟨"生产、使用含挥发性有机物的原辅材料和产品，应当", "按照国家规定", .national, none, "在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放"⟩
theorem rule_baec4ad0fda2_19 (e : Evidence) :
    review check_baec4ad0fda2_19 e = .conforms ↔ aligned check_baec4ad0fda2_19 e :=
  aligned_iff check_baec4ad0fda2_19 e
example : tests check_baec4ad0fda2_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
