import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第三十四条（节选）　因地下管线工程挖掘道路的，建设单位应当依法向市市政主管部门或者公路管理机构缴纳挖掘修复费，由市市政主管部门或者公路管理机构负责组织道路养护单位修复道路。
机关承办候选逐项核对
-/
def check_e5f1db6603dc_34 : Rule :=
  ⟨"因地下管线工程挖掘道路的，建设单位应当依法向市市政主管部门或者公路管理机构缴纳挖掘修复费，", "市市政主管部门", "公路管理机构", "负责组织道路养护单位修复道路"⟩
theorem rule_e5f1db6603dc_34 (e : Evidence) :
    review check_e5f1db6603dc_34 e = .found ↔ (e check_e5f1db6603dc_34).applicable = .yes ∧
      (documented check_e5f1db6603dc_34 e check_e5f1db6603dc_34.first ∨ documented check_e5f1db6603dc_34 e check_e5f1db6603dc_34.second) :=
  found_iff check_e5f1db6603dc_34 e
example : tests check_e5f1db6603dc_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
