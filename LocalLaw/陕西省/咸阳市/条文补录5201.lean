import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十六条（节选）　鼓励研究开发机构、高等院校按照国家有关规定健全横向经费管理制度，支持横向科研项目结余经费出资科技成果转化。
单类引用要求核对
-/
def check_736701d5a470_46 : Rule :=
  ⟨"鼓励研究开发机构、高等院校", "按照国家有关规定", .national, none, "健全横向经费管理制度，支持横向科研项目结余经费出资科技成果转化"⟩
theorem rule_736701d5a470_46 (e : Evidence) :
    review check_736701d5a470_46 e = .conforms ↔ aligned check_736701d5a470_46 e :=
  aligned_iff check_736701d5a470_46 e
example : tests check_736701d5a470_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
