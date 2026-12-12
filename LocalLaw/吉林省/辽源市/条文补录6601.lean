import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第四十三条（节选）　违反本条例规定，居（村）民委员会未依照法律、法规的规定履行法定职责的，由乡（镇）人民政府或者街道办事处责令改正。
机关承办候选逐项核对
-/
def check_81363e7a7b78_43 : Rule :=
  ⟨"违反本条例规定，居（村）民委员会未依照法律、法规的规定履行法定职责的，", "乡（镇）人民政府", "街道办事处", "责令改正"⟩
theorem rule_81363e7a7b78_43 (e : Evidence) :
    review check_81363e7a7b78_43 e = .found ↔ (e check_81363e7a7b78_43).applicable = .yes ∧
      (documented check_81363e7a7b78_43 e check_81363e7a7b78_43.first ∨ documented check_81363e7a7b78_43 e check_81363e7a7b78_43.second) :=
  found_iff check_81363e7a7b78_43 e
example : tests check_81363e7a7b78_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
