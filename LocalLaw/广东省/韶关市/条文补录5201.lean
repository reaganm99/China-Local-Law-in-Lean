import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第七条（节选）　传统村落的申报、认定和退出，按照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_da5f5b2408cd_7 : Rule :=
  ⟨"传统村落的申报、认定和退出，", "按照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_da5f5b2408cd_7 (e : Evidence) :
    review check_da5f5b2408cd_7 e = .conforms ↔ aligned check_da5f5b2408cd_7 e :=
  aligned_iff check_da5f5b2408cd_7 e
example : tests check_da5f5b2408cd_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
