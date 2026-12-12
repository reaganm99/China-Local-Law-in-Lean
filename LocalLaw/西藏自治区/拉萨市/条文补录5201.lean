import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第九条（节选）　新建、改建或者扩建公共建筑、住宅小区，应当按照国家有关规定，因地制宜并按照标准配建机动车停车场或者停车泊位，与主体工程同步设计、同步建设、同步投入使用。
单类引用要求核对
-/
def check_a19eb95e29a2_9 : Rule :=
  ⟨"新建、改建或者扩建公共建筑、住宅小区，应当", "按照国家有关规定", .national, none, "因地制宜并按照标准配建机动车停车场或者停车泊位，与主体工程同步设计、同步建设、同步投入使用"⟩
theorem rule_a19eb95e29a2_9 (e : Evidence) :
    review check_a19eb95e29a2_9 e = .conforms ↔ aligned check_a19eb95e29a2_9 e :=
  aligned_iff check_a19eb95e29a2_9 e
example : tests check_a19eb95e29a2_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十六条（节选）　在村庄规划区内进行企业建设、公共设施和公益事业建设的，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_b75d8a82e50c_26 : Rule :=
  ⟨"在村庄规划区内进行企业建设、公共设施和公益事业建设的，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_b75d8a82e50c_26 (e : Evidence) :
    review check_b75d8a82e50c_26 e = .conforms ↔ aligned check_b75d8a82e50c_26 e :=
  aligned_iff check_b75d8a82e50c_26 e
example : tests check_b75d8a82e50c_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
