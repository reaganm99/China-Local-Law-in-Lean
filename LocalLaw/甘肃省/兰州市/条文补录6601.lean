import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十九条（节选）　政府投资建设的市政设施，应当由市政设施行政主管部门或者市政设施维护管理机构负责养护维修。
机关承办候选逐项核对
-/
def check_2d08586e9de8_19 : Rule :=
  ⟨"政府投资建设的市政设施，应当", "市政设施行政主管部门", "市政设施维护管理机构", "负责养护维修"⟩
theorem rule_2d08586e9de8_19 (e : Evidence) :
    review check_2d08586e9de8_19 e = .found ↔ (e check_2d08586e9de8_19).applicable = .yes ∧
      (documented check_2d08586e9de8_19 e check_2d08586e9de8_19.first ∨ documented check_2d08586e9de8_19 e check_2d08586e9de8_19.second) :=
  found_iff check_2d08586e9de8_19 e
example : tests check_2d08586e9de8_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十三条（节选）　雨水、污水管道的主次干管由市政设施行政主管部门或者市政设施维护管理机构负责养护维修；
机关承办候选逐项核对
-/
def check_2d08586e9de8_43 : Rule :=
  ⟨"雨水、污水管道的主次干管", "市政设施行政主管部门", "市政设施维护管理机构", "负责养护维修"⟩
theorem rule_2d08586e9de8_43 (e : Evidence) :
    review check_2d08586e9de8_43 e = .found ↔ (e check_2d08586e9de8_43).applicable = .yes ∧
      (documented check_2d08586e9de8_43 e check_2d08586e9de8_43.first ∨ documented check_2d08586e9de8_43 e check_2d08586e9de8_43.second) :=
  found_iff check_2d08586e9de8_43 e
example : tests check_2d08586e9de8_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
