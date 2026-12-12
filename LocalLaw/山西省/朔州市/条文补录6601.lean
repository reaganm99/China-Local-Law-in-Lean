import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十八条（节选）　代表职务被罢免或者终止的，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_6dfd6f3d15ff_58 : Rule :=
  ⟨"代表职务被罢免或者终止的，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_6dfd6f3d15ff_58 (e : Evidence) :
    review check_6dfd6f3d15ff_58 e = .found ↔ (e check_6dfd6f3d15ff_58).applicable = .yes ∧
      (documented check_6dfd6f3d15ff_58 e check_6dfd6f3d15ff_58.first ∨ documented check_6dfd6f3d15ff_58 e check_6dfd6f3d15ff_58.second) :=
  found_iff check_6dfd6f3d15ff_58 e
example : tests check_6dfd6f3d15ff_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
