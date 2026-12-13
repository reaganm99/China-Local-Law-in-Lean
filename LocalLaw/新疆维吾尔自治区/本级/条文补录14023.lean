import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第七条（节选）　县级以上人民政府有关行政主管部门和行业管理部门依照有关法律、法规的规定，在各自职责范围内，督促生产者、销售者依法生产、经营；
两类引用要求核对
-/
def check_8cdc854803cc_7 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门和行业管理部门", "依照有关法律、法规的规定", .laws, (some .regulations), "在各自职责范围内，督促生产者、销售者依法生产、经营"⟩
theorem rule_8cdc854803cc_7 (e : Evidence) :
    review check_8cdc854803cc_7 e = .conforms ↔ aligned check_8cdc854803cc_7 e :=
  aligned_iff check_8cdc854803cc_7 e
example : tests check_8cdc854803cc_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十六条（节选）　鼓励和支持科协按照国家和自治区有关规定建立学术交流、科学技术普及和奖励等项基金。
两类引用要求核对
-/
def check_ea2f880d44ee_26 : Rule :=
  ⟨"鼓励和支持科协", "按照国家和自治区有关规定", .national, (some .regional), "建立学术交流、科学技术普及和奖励等项基金"⟩
theorem rule_ea2f880d44ee_26 (e : Evidence) :
    review check_ea2f880d44ee_26 e = .conforms ↔ aligned check_ea2f880d44ee_26 e :=
  aligned_iff check_ea2f880d44ee_26 e
example : tests check_ea2f880d44ee_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
