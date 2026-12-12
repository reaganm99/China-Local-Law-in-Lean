import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第十条（节选）　业主的认定、业主以及业主组织的权利义务关系，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_f1658a0f6288_10 : Rule :=
  ⟨"业主的认定、业主以及业主组织的权利义务关系，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_f1658a0f6288_10 (e : Evidence) :
    review check_f1658a0f6288_10 e = .conforms ↔ aligned check_f1658a0f6288_10 e :=
  aligned_iff check_f1658a0f6288_10 e
example : tests check_f1658a0f6288_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十七条（节选）　安装、使用和维护固定电话、有线（数字）电视、宽带互联网，按照国家和省有关规定减免收费。
两类引用要求核对
-/
def check_2fd93f15a258_47 : Rule :=
  ⟨"安装、使用和维护固定电话、有线（数字）电视、宽带互联网，", "按照国家和省有关规定", .national, (some .provincial), "减免收费"⟩
theorem rule_2fd93f15a258_47 (e : Evidence) :
    review check_2fd93f15a258_47 e = .conforms ↔ aligned check_2fd93f15a258_47 e :=
  aligned_iff check_2fd93f15a258_47 e
example : tests check_2fd93f15a258_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第三条（节选）　其他畜禽养殖量折算标准按照国家和省有关规定执行。
两类引用要求核对
-/
def check_6d3924ce6023_3 : Rule :=
  ⟨"其他畜禽养殖量折算标准", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_6d3924ce6023_3 (e : Evidence) :
    review check_6d3924ce6023_3 e = .conforms ↔ aligned check_6d3924ce6023_3 e :=
  aligned_iff check_6d3924ce6023_3 e
example : tests check_6d3924ce6023_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
