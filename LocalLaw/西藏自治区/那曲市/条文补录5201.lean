import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第十八条（节选）　采集那曲冬虫夏草应当缴纳草原植被恢复费，具体缴纳标准及使用按照自治区有关规定执行。
单类引用要求核对
-/
def check_5972f075a288_18 : Rule :=
  ⟨"采集那曲冬虫夏草应当缴纳草原植被恢复费，具体缴纳标准及使用", "按照自治区有关规定", .regional, none, "执行"⟩
theorem rule_5972f075a288_18 (e : Evidence) :
    review check_5972f075a288_18 e = .conforms ↔ aligned check_5972f075a288_18 e :=
  aligned_iff check_5972f075a288_18 e
example : tests check_5972f075a288_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
