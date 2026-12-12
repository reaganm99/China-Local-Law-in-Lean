import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十一条（节选）　其中，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质的，应当经市城乡规划主管部门会同市文物主管部门批准，并依照有关法律、法规的规定办理相关手续；
两类引用要求核对
-/
def check_9134ee6f3886_31 : Rule :=
  ⟨"其中，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质的，应当经市城乡规划主管部门会同市文物主管部门批准，并", "依照有关法律、法规的规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_9134ee6f3886_31 (e : Evidence) :
    review check_9134ee6f3886_31 e = .conforms ↔ aligned check_9134ee6f3886_31 e :=
  aligned_iff check_9134ee6f3886_31 e
example : tests check_9134ee6f3886_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第十四条（节选）　河长制的工作机构、工作机制和工作职责，由市、县（区）人民政府按照国家和自治区有关规定，并结合本地实际确定。
两类引用要求核对
-/
def check_ced97e37df00_14 : Rule :=
  ⟨"河长制的工作机构、工作机制和工作职责，由市、县（区）人民政府", "按照国家和自治区有关规定", .national, (some .regional), "并结合本地实际确定"⟩
theorem rule_ced97e37df00_14 (e : Evidence) :
    review check_ced97e37df00_14 e = .conforms ↔ aligned check_ced97e37df00_14 e :=
  aligned_iff check_ced97e37df00_14 e
example : tests check_ced97e37df00_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
