import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十条（节选）　县道、乡道、村道建设用地优先利用现有道路改建和扩建，确需新增农村公路用地的，按照国家和省的有关规定办理。
两类引用要求核对
-/
def check_561d2a8daa56_10 : Rule :=
  ⟨"县道、乡道、村道建设用地优先利用现有道路改建和扩建，确需新增农村公路用地的，", "按照国家和省的有关规定", .national, (some .provincial), "办理"⟩
theorem rule_561d2a8daa56_10 (e : Evidence) :
    review check_561d2a8daa56_10 e = .conforms ↔ aligned check_561d2a8daa56_10 e :=
  aligned_iff check_561d2a8daa56_10 e
example : tests check_561d2a8daa56_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第三十五条（节选）　县道、乡道、村道的日常养护及养护工程建设资金，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_561d2a8daa56_35 : Rule :=
  ⟨"县道、乡道、村道的日常养护及养护工程建设资金，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_561d2a8daa56_35 (e : Evidence) :
    review check_561d2a8daa56_35 e = .conforms ↔ aligned check_561d2a8daa56_35 e :=
  aligned_iff check_561d2a8daa56_35 e
example : tests check_561d2a8daa56_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
