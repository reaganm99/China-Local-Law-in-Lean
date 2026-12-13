import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四十八条（节选）　国家工作人员在残疾评定过程中弄虚作假或者不依法核发残疾人证的，由所在单位或者上级机关责令改正，
机关承办候选逐项核对
-/
def check_37f5db8a9828_48 : Rule :=
  ⟨"国家工作人员在残疾评定过程中弄虚作假或者不依法核发残疾人证的，", "所在单位", "上级机关", "责令改正"⟩
theorem rule_37f5db8a9828_48 (e : Evidence) :
    review check_37f5db8a9828_48 e = .found ↔ (e check_37f5db8a9828_48).applicable = .yes ∧
      (documented check_37f5db8a9828_48 e check_37f5db8a9828_48.first ∨ documented check_37f5db8a9828_48 e check_37f5db8a9828_48.second) :=
  found_iff check_37f5db8a9828_48 e
example : tests check_37f5db8a9828_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
