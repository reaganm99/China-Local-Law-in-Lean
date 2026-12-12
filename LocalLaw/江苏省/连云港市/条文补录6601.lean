import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十条（节选）　具体范围由县（区）市容环卫管理部门或者乡镇人民政府划定并公布。
机关承办候选逐项核对
-/
def check_0159163edfa0_10 : Rule :=
  ⟨"具体范围", "县（区）市容环卫管理部门", "乡镇人民政府", "划定并公布"⟩
theorem rule_0159163edfa0_10 (e : Evidence) :
    review check_0159163edfa0_10 e = .found ↔ (e check_0159163edfa0_10).applicable = .yes ∧
      (documented check_0159163edfa0_10 e check_0159163edfa0_10.first ∨ documented check_0159163edfa0_10 e check_0159163edfa0_10.second) :=
  found_iff check_0159163edfa0_10 e
example : tests check_0159163edfa0_10 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
