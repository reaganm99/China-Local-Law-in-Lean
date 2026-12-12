import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第三十条（节选）　按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，应当依法申请取得排污许可证，按照排污许可证的规定排放污染物；
单类引用要求核对
-/
def check_bfeb50896226_30 : Rule :=
  ⟨"", "按照国家规定", .national, none, "实行排污许可管理的企业事业单位和其他生产经营者，应当依法申请取得排污许可证，按照排污许可证的规定排放污染物"⟩
theorem rule_bfeb50896226_30 (e : Evidence) :
    review check_bfeb50896226_30 e = .conforms ↔ aligned check_bfeb50896226_30 e :=
  aligned_iff check_bfeb50896226_30 e
example : tests check_bfeb50896226_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
