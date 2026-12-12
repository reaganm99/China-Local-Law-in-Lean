import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第三十六条（节选）　违反本条例规定，在左江花山岩画文化景观保护区域内实施违法建设活动的，由县级以上人民政府城乡规划建设主管部门或者国土资源主管部门按照管理权限依法予以处罚。
机关承办候选逐项核对
-/
def check_99fabc6ed951_36 : Rule :=
  ⟨"违反本条例规定，在左江花山岩画文化景观保护区域内实施违法建设活动的，", "县级以上人民政府城乡规划建设主管部门", "国土资源主管部门", "按照管理权限依法予以处罚"⟩
theorem rule_99fabc6ed951_36 (e : Evidence) :
    review check_99fabc6ed951_36 e = .found ↔ (e check_99fabc6ed951_36).applicable = .yes ∧
      (documented check_99fabc6ed951_36 e check_99fabc6ed951_36.first ∨ documented check_99fabc6ed951_36 e check_99fabc6ed951_36.second) :=
  found_iff check_99fabc6ed951_36 e
example : tests check_99fabc6ed951_36 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
