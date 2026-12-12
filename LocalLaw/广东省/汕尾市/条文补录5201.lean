import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第二十五条（节选）　对企业失信行为采取惩戒措施的，按照有关法律法规规定执行。
两类引用要求核对
-/
def check_80f3ed62bca2_25 : Rule :=
  ⟨"对企业失信行为采取惩戒措施的，", "按照有关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_80f3ed62bca2_25 (e : Evidence) :
    review check_80f3ed62bca2_25 e = .conforms ↔ aligned check_80f3ed62bca2_25 e :=
  aligned_iff check_80f3ed62bca2_25 e
example : tests check_80f3ed62bca2_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十条（节选）　文明行为促进工作按照国家和省的规定纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系。
两类引用要求核对
-/
def check_91b5f1221b2f_30 : Rule :=
  ⟨"文明行为促进工作", "按照国家和省的规定", .national, (some .provincial), "纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系"⟩
theorem rule_91b5f1221b2f_30 (e : Evidence) :
    review check_91b5f1221b2f_30 e = .conforms ↔ aligned check_91b5f1221b2f_30 e :=
  aligned_iff check_91b5f1221b2f_30 e
example : tests check_91b5f1221b2f_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
