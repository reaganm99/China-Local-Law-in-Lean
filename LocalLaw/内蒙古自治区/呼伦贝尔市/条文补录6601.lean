import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第十二条（节选）　立法规划和立法计划在执行中需要调整的，由有关机关或者部门提出报告，
机关承办候选逐项核对
-/
def check_84393de6381b_12 : Rule :=
  ⟨"立法规划和立法计划在执行中需要调整的，", "有关机关", "部门", "提出报告"⟩
theorem rule_84393de6381b_12 (e : Evidence) :
    review check_84393de6381b_12 e = .found ↔ (e check_84393de6381b_12).applicable = .yes ∧
      (documented check_84393de6381b_12 e check_84393de6381b_12.first ∨ documented check_84393de6381b_12 e check_84393de6381b_12.second) :=
  found_iff check_84393de6381b_12 e
example : tests check_84393de6381b_12 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
