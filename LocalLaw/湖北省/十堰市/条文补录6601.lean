import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二十七条（节选）　违反本条例其他规定的行为，由古建筑群所在地文物行政部门或者有直接管理权限的部门依法处理。
机关承办候选逐项核对
-/
def check_9e6c0abf6ecb_27 : Rule :=
  ⟨"违反本条例其他规定的行为，", "古建筑群所在地文物行政部门", "有直接管理权限的部门", "依法处理"⟩
theorem rule_9e6c0abf6ecb_27 (e : Evidence) :
    review check_9e6c0abf6ecb_27 e = .found ↔ (e check_9e6c0abf6ecb_27).applicable = .yes ∧
      (documented check_9e6c0abf6ecb_27 e check_9e6c0abf6ecb_27.first ∨ documented check_9e6c0abf6ecb_27 e check_9e6c0abf6ecb_27.second) :=
  found_iff check_9e6c0abf6ecb_27 e
example : tests check_9e6c0abf6ecb_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
