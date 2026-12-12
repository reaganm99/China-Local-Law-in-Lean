import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第四十八条（节选）　违反本条例第三十条第一款规定的，由县（市）房地产行政主管部门或者区房屋安全主管部门责令限期改正；
机关承办候选逐项核对
-/
def check_706422380809_48 : Rule :=
  ⟨"违反本条例第三十条第一款规定的，", "县（市）房地产行政主管部门", "区房屋安全主管部门", "责令限期改正"⟩
theorem rule_706422380809_48 (e : Evidence) :
    review check_706422380809_48 e = .found ↔ (e check_706422380809_48).applicable = .yes ∧
      (documented check_706422380809_48 e check_706422380809_48.first ∨ documented check_706422380809_48 e check_706422380809_48.second) :=
  found_iff check_706422380809_48 e
example : tests check_706422380809_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
