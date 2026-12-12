import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十五条（节选）　立法规划和立法计划在执行中需要调整的，由有关机关或者部门提出报告，
机关承办候选逐项核对
-/
def check_9a8ce6c14dde_15 : Rule :=
  ⟨"立法规划和立法计划在执行中需要调整的，", "有关机关", "部门", "提出报告"⟩
theorem rule_9a8ce6c14dde_15 (e : Evidence) :
    review check_9a8ce6c14dde_15 e = .found ↔ (e check_9a8ce6c14dde_15).applicable = .yes ∧
      (documented check_9a8ce6c14dde_15 e check_9a8ce6c14dde_15.first ∨ documented check_9a8ce6c14dde_15 e check_9a8ce6c14dde_15.second) :=
  found_iff check_9a8ce6c14dde_15 e
example : tests check_9a8ce6c14dde_15 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
