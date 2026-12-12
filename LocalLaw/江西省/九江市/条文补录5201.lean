import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第六条（节选）　湖长的具体设立、职责确定和工作机制，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_a29c84314523_6 : Rule :=
  ⟨"湖长的具体设立、职责确定和工作机制，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_a29c84314523_6 (e : Evidence) :
    review check_a29c84314523_6 e = .conforms ↔ aligned check_a29c84314523_6 e :=
  aligned_iff check_a29c84314523_6 e
example : tests check_a29c84314523_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第二十条（节选）　确需报废的水利工程，由市、县（市、区）人民政府（管委会）水行政主管部门按照国家和本省有关规定，组织安全鉴定和技术论证，按审批权限审批。
两类引用要求核对
-/
def check_100dfc0d8cc8_20 : Rule :=
  ⟨"确需报废的水利工程，由市、县（市、区）人民政府（管委会）水行政主管部门", "按照国家和本省有关规定", .national, (some .provincial), "组织安全鉴定和技术论证，按审批权限审批"⟩
theorem rule_100dfc0d8cc8_20 (e : Evidence) :
    review check_100dfc0d8cc8_20 e = .conforms ↔ aligned check_100dfc0d8cc8_20 e :=
  aligned_iff check_100dfc0d8cc8_20 e
example : tests check_100dfc0d8cc8_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
