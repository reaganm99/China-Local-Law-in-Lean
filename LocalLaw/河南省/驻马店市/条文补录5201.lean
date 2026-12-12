import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十五条（节选）　从事城市公共汽车客运经营应当具备的条件，按照国家有关规定执行。
单类引用要求核对
-/
def check_a33f5a33cc2b_15 : Rule :=
  ⟨"从事城市公共汽车客运经营应当具备的条件，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a33f5a33cc2b_15 (e : Evidence) :
    review check_a33f5a33cc2b_15 e = .conforms ↔ aligned check_a33f5a33cc2b_15 e :=
  aligned_iff check_a33f5a33cc2b_15 e
example : tests check_a33f5a33cc2b_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十七条（节选）　生产、使用含挥发性有机物的原辅材料和产品，应当按照国家规定，在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放。
单类引用要求核对
-/
def check_814908832c88_17 : Rule :=
  ⟨"生产、使用含挥发性有机物的原辅材料和产品，应当", "按照国家规定", .national, none, "在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放"⟩
theorem rule_814908832c88_17 (e : Evidence) :
    review check_814908832c88_17 e = .conforms ↔ aligned check_814908832c88_17 e :=
  aligned_iff check_814908832c88_17 e
example : tests check_814908832c88_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第十八条（节选）　从事第十七条第一项、第二项规定的行为，应当依照法律、法规的规定，报有关主管部门批准。
两类引用要求核对
-/
def check_5feb71f4ca71_18 : Rule :=
  ⟨"从事第十七条第一项、第二项规定的行为，应当", "依照法律、法规的规定", .laws, (some .regulations), "报有关主管部门批准"⟩
theorem rule_5feb71f4ca71_18 (e : Evidence) :
    review check_5feb71f4ca71_18 e = .conforms ↔ aligned check_5feb71f4ca71_18 e :=
  aligned_iff check_5feb71f4ca71_18 e
example : tests check_5feb71f4ca71_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
