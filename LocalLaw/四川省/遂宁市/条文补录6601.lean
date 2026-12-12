import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十七条（节选）　市人民政府提出的地方性法规案，由市级有关部门或者人民团体负责起草；
机关承办候选逐项核对
-/
def check_2b25cd94db11_17 : Rule :=
  ⟨"市人民政府提出的地方性法规案，", "市级有关部门", "人民团体", "负责起草"⟩
theorem rule_2b25cd94db11_17 (e : Evidence) :
    review check_2b25cd94db11_17 e = .found ↔ (e check_2b25cd94db11_17).applicable = .yes ∧
      (documented check_2b25cd94db11_17 e check_2b25cd94db11_17.first ∨ documented check_2b25cd94db11_17 e check_2b25cd94db11_17.second) :=
  found_iff check_2b25cd94db11_17 e
example : tests check_2b25cd94db11_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
