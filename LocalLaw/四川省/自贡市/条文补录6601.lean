import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十七条（节选）　市人民政府提出的法规案，由市人民政府有关部门或者人民团体负责起草；
机关承办候选逐项核对
-/
def check_ae10cae5e257_17 : Rule :=
  ⟨"市人民政府提出的法规案，", "市人民政府有关部门", "人民团体", "负责起草"⟩
theorem rule_ae10cae5e257_17 (e : Evidence) :
    review check_ae10cae5e257_17 e = .found ↔ (e check_ae10cae5e257_17).applicable = .yes ∧
      (documented check_ae10cae5e257_17 e check_ae10cae5e257_17.first ∨ documented check_ae10cae5e257_17 e check_ae10cae5e257_17.second) :=
  found_iff check_ae10cae5e257_17 e
example : tests check_ae10cae5e257_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
