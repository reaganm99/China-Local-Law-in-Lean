import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第三条（节选）　文明行为促进工作按照国家和省的规定纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系。
两类引用要求核对
-/
def check_d797307f3cdf_3 : Rule :=
  ⟨"文明行为促进工作", "按照国家和省的规定", .national, (some .provincial), "纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系"⟩
theorem rule_d797307f3cdf_3 (e : Evidence) :
    review check_d797307f3cdf_3 e = .conforms ↔ aligned check_d797307f3cdf_3 e :=
  aligned_iff check_d797307f3cdf_3 e
example : tests check_d797307f3cdf_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十三条（节选）　磨刀山遗址的保护范围和建设控制地带依照有关法律、法规的规定划定并公布。
两类引用要求核对
-/
def check_ff5339fdfd24_13 : Rule :=
  ⟨"磨刀山遗址的保护范围和建设控制地带", "依照有关法律、法规的规定", .laws, (some .regulations), "划定并公布"⟩
theorem rule_ff5339fdfd24_13 (e : Evidence) :
    review check_ff5339fdfd24_13 e = .conforms ↔ aligned check_ff5339fdfd24_13 e :=
  aligned_iff check_ff5339fdfd24_13 e
example : tests check_ff5339fdfd24_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
