import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十三条（节选）　行政机关收费、罚款不依法使用专用票据的，由其上级行政机关或者财政部门责令改正，
机关承办候选逐项核对
-/
def check_55bb1cc815a9_63 : Rule :=
  ⟨"行政机关收费、罚款不依法使用专用票据的，", "其上级行政机关", "财政部门", "责令改正"⟩
theorem rule_55bb1cc815a9_63 (e : Evidence) :
    review check_55bb1cc815a9_63 e = .found ↔ (e check_55bb1cc815a9_63).applicable = .yes ∧
      (documented check_55bb1cc815a9_63 e check_55bb1cc815a9_63.first ∨ documented check_55bb1cc815a9_63 e check_55bb1cc815a9_63.second) :=
  found_iff check_55bb1cc815a9_63 e
example : tests check_55bb1cc815a9_63 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
