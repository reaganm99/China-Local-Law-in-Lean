import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第二十五条（节选）　违反本条例第二十一条规定的，由城市管理部门或者相关主管部门责令限期改正；
机关承办候选逐项核对
-/
def check_946462194ae8_25 : Rule :=
  ⟨"违反本条例第二十一条规定的，", "城市管理部门", "相关主管部门", "责令限期改正"⟩
theorem rule_946462194ae8_25 (e : Evidence) :
    review check_946462194ae8_25 e = .found ↔ (e check_946462194ae8_25).applicable = .yes ∧
      (documented check_946462194ae8_25 e check_946462194ae8_25.first ∨ documented check_946462194ae8_25 e check_946462194ae8_25.second) :=
  found_iff check_946462194ae8_25 e
example : tests check_946462194ae8_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
