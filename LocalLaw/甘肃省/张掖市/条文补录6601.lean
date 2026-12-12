import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第十四条（节选）　立法规划和年度立法计划在实施中需要进行调整的，由市人民代表大会有关专门委员会或者常务委员会有关工作机构提出调整建议，
机关承办候选逐项核对
-/
def check_0c81645cd16c_14 : Rule :=
  ⟨"立法规划和年度立法计划在实施中需要进行调整的，", "市人民代表大会有关专门委员会", "常务委员会有关工作机构", "提出调整建议"⟩
theorem rule_0c81645cd16c_14 (e : Evidence) :
    review check_0c81645cd16c_14 e = .found ↔ (e check_0c81645cd16c_14).applicable = .yes ∧
      (documented check_0c81645cd16c_14 e check_0c81645cd16c_14.first ∨ documented check_0c81645cd16c_14 e check_0c81645cd16c_14.second) :=
  found_iff check_0c81645cd16c_14 e
example : tests check_0c81645cd16c_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
