import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第四十条（节选）　违反本条例第三十一条第二款规定，互联网租赁电动自行车运营企业未及时清理违规停放车辆，回收故障、破损车辆的，由城市管理部门或者综合行政执法部门责令改正；
机关承办候选逐项核对
-/
def check_1fb9812f3fb9_40 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，互联网租赁电动自行车运营企业未及时清理违规停放车辆，回收故障、破损车辆的，", "城市管理部门", "综合行政执法部门", "责令改正"⟩
theorem rule_1fb9812f3fb9_40 (e : Evidence) :
    review check_1fb9812f3fb9_40 e = .found ↔ (e check_1fb9812f3fb9_40).applicable = .yes ∧
      (documented check_1fb9812f3fb9_40 e check_1fb9812f3fb9_40.first ∨ documented check_1fb9812f3fb9_40 e check_1fb9812f3fb9_40.second) :=
  found_iff check_1fb9812f3fb9_40 e
example : tests check_1fb9812f3fb9_40 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
