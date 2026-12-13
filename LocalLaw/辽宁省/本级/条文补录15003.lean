import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十一条（节选）　对直接责任人和单位负责人由所在单位或者上级主管部门给予行政处分，
机关承办候选逐项核对
-/
def check_e4c371b8f299_41 : Rule :=
  ⟨"对直接责任人和单位负责人", "所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_e4c371b8f299_41 (e : Evidence) :
    review check_e4c371b8f299_41 e = .found ↔ (e check_e4c371b8f299_41).applicable = .yes ∧
      (documented check_e4c371b8f299_41 e check_e4c371b8f299_41.first ∨ documented check_e4c371b8f299_41 e check_e4c371b8f299_41.second) :=
  found_iff check_e4c371b8f299_41 e
example : tests check_e4c371b8f299_41 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
