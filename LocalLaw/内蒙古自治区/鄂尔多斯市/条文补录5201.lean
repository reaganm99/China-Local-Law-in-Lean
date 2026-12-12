import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二十条（节选）　确需在草原上新建露天矿山的，按照国家、自治区有关规定执行。
两类引用要求核对
-/
def check_4a2dd4f781f3_20 : Rule :=
  ⟨"确需在草原上新建露天矿山的，", "按照国家、自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_4a2dd4f781f3_20 (e : Evidence) :
    review check_4a2dd4f781f3_20 e = .conforms ↔ aligned check_4a2dd4f781f3_20 e :=
  aligned_iff check_4a2dd4f781f3_20 e
example : tests check_4a2dd4f781f3_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
