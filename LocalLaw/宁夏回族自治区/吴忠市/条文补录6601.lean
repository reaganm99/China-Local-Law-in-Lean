import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第四十三条（节选）　村民建造住宅申请使用宅基地由村民会议或者村民代表会议讨论决定，
会议承办候选逐项核对
-/
def check_d03d68c0bed9_43 : Rule :=
  ⟨"村民建造住宅申请使用宅基地", "村民会议", "村民代表会议", "讨论决定"⟩
theorem rule_d03d68c0bed9_43 (e : Evidence) :
    review check_d03d68c0bed9_43 e = .found ↔ (e check_d03d68c0bed9_43).applicable = .yes ∧
      (documented check_d03d68c0bed9_43 e check_d03d68c0bed9_43.first ∨ documented check_d03d68c0bed9_43 e check_d03d68c0bed9_43.second) :=
  found_iff check_d03d68c0bed9_43 e
example : tests check_d03d68c0bed9_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
