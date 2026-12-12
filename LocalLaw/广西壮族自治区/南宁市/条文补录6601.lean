import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第二十八条（节选）　违反本条例规定的行为，由城市管理综合行政执法部门或者城镇排水主管部门责令限期改正，
机关承办候选逐项核对
-/
def check_67da9d6cf326_28 : Rule :=
  ⟨"违反本条例规定的行为，", "城市管理综合行政执法部门", "城镇排水主管部门", "责令限期改正"⟩
theorem rule_67da9d6cf326_28 (e : Evidence) :
    review check_67da9d6cf326_28 e = .found ↔ (e check_67da9d6cf326_28).applicable = .yes ∧
      (documented check_67da9d6cf326_28 e check_67da9d6cf326_28.first ∨ documented check_67da9d6cf326_28 e check_67da9d6cf326_28.second) :=
  found_iff check_67da9d6cf326_28 e
example : tests check_67da9d6cf326_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
