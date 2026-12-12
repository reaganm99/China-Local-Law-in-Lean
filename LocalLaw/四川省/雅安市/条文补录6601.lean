import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第六条（节选）　在村（社区）确定村级河（湖）长的具体人数，由乡（镇）人民政府或者街道办事处根据实际情况提出，
机关承办候选逐项核对
-/
def check_8ed7f38ad01a_6 : Rule :=
  ⟨"在村（社区）确定村级河（湖）长的具体人数，", "乡（镇）人民政府", "街道办事处", "根据实际情况提出"⟩
theorem rule_8ed7f38ad01a_6 (e : Evidence) :
    review check_8ed7f38ad01a_6 e = .found ↔ (e check_8ed7f38ad01a_6).applicable = .yes ∧
      (documented check_8ed7f38ad01a_6 e check_8ed7f38ad01a_6.first ∨ documented check_8ed7f38ad01a_6 e check_8ed7f38ad01a_6.second) :=
  found_iff check_8ed7f38ad01a_6 e
example : tests check_8ed7f38ad01a_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
