import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十六条（节选）　翠屏山内的建设项目，应当按照法律、法规规定配套建设相应防治污染的设施，并与主体工程同时设计、同时施工、同时投入使用。
两类引用要求核对
-/
def check_17c773133541_16 : Rule :=
  ⟨"翠屏山内的建设项目，应当", "按照法律、法规规定", .laws, (some .regulations), "配套建设相应防治污染的设施，并与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_17c773133541_16 (e : Evidence) :
    review check_17c773133541_16 e = .conforms ↔ aligned check_17c773133541_16 e :=
  aligned_iff check_17c773133541_16 e
example : tests check_17c773133541_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
