import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第二十一条（节选）　市、县（市、区）人民政府城市供水行政主管部门应当按照国家有关规定，通过招标、竞争性谈判等方式确定公共供水单位，经本级人民政府批准后与公共供水单位签订供水经营协议。
单类引用要求核对
-/
def check_5800c291cb21_21 : Rule :=
  ⟨"市、县（市、区）人民政府城市供水行政主管部门应当", "按照国家有关规定", .national, none, "通过招标、竞争性谈判等方式确定公共供水单位，经本级人民政府批准后与公共供水单位签订供水经营协议"⟩
theorem rule_5800c291cb21_21 (e : Evidence) :
    review check_5800c291cb21_21 e = .conforms ↔ aligned check_5800c291cb21_21 e :=
  aligned_iff check_5800c291cb21_21 e
example : tests check_5800c291cb21_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
