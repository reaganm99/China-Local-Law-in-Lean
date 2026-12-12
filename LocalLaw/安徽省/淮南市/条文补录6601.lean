import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第三十五条（节选）　城市管理行政执法部门及其工作人员不作为，城市管理行政执法部门和其他行政管理部门之间执法不协作、怠于协作的，由本级人民政府或者监察机关责令改正；
机关承办候选逐项核对
-/
def check_d5683fd7101c_35 : Rule :=
  ⟨"城市管理行政执法部门及其工作人员不作为，城市管理行政执法部门和其他行政管理部门之间执法不协作、怠于协作的，", "本级人民政府", "监察机关", "责令改正"⟩
theorem rule_d5683fd7101c_35 (e : Evidence) :
    review check_d5683fd7101c_35 e = .found ↔ (e check_d5683fd7101c_35).applicable = .yes ∧
      (documented check_d5683fd7101c_35 e check_d5683fd7101c_35.first ∨ documented check_d5683fd7101c_35 e check_d5683fd7101c_35.second) :=
  found_iff check_d5683fd7101c_35 e
example : tests check_d5683fd7101c_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
