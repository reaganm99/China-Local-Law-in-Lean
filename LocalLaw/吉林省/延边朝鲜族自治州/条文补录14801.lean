import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十七条（节选）　生产经营单位的特种作业人员必须按照国家有关规定经专门的安全作业培训，取得相应资格，方可上岗作业。
单类引用要求核对
-/
def check_485532ed9ccc_17 : Rule :=
  ⟨"生产经营单位的特种作业人员必须", "按照国家有关规定", .national, none, "经专门的安全作业培训，取得相应资格，方可上岗作业"⟩
theorem rule_485532ed9ccc_17 (e : Evidence) :
    review check_485532ed9ccc_17 e = .conforms ↔ aligned check_485532ed9ccc_17 e :=
  aligned_iff check_485532ed9ccc_17 e
example : tests check_485532ed9ccc_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
