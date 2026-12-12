import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十七条（节选）　有关行政管理机关违反本条例规定的，由其主管机关或者监察机关责令改正、通报批评；
机关承办候选逐项核对
-/
def check_7972b8d2b3c5_17 : Rule :=
  ⟨"有关行政管理机关违反本条例规定的，", "其主管机关", "监察机关", "责令改正、通报批评"⟩
theorem rule_7972b8d2b3c5_17 (e : Evidence) :
    review check_7972b8d2b3c5_17 e = .found ↔ (e check_7972b8d2b3c5_17).applicable = .yes ∧
      (documented check_7972b8d2b3c5_17 e check_7972b8d2b3c5_17.first ∨ documented check_7972b8d2b3c5_17 e check_7972b8d2b3c5_17.second) :=
  found_iff check_7972b8d2b3c5_17 e
example : tests check_7972b8d2b3c5_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
