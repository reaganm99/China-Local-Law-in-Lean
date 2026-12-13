import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第四十九条（节选）　对主管责任人和直接责任人员由建设行政主管部门或有关部门给予行政处分。
机关承办候选逐项核对
-/
def check_904001405ac8_49 : Rule :=
  ⟨"对主管责任人和直接责任人员", "建设行政主管部门", "有关部门", "给予行政处分"⟩
theorem rule_904001405ac8_49 (e : Evidence) :
    review check_904001405ac8_49 e = .found ↔ (e check_904001405ac8_49).applicable = .yes ∧
      (documented check_904001405ac8_49 e check_904001405ac8_49.first ∨ documented check_904001405ac8_49 e check_904001405ac8_49.second) :=
  found_iff check_904001405ac8_49 e
example : tests check_904001405ac8_49 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
