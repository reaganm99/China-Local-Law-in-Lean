import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第十一条（节选）　市容管理责任区的具体范围，由所在地乡镇人民政府或者街道办事处负责划定，
机关承办候选逐项核对
-/
def check_08d869833df1_11 : Rule :=
  ⟨"市容管理责任区的具体范围，", "所在地乡镇人民政府", "街道办事处", "负责划定"⟩
theorem rule_08d869833df1_11 (e : Evidence) :
    review check_08d869833df1_11 e = .found ↔ (e check_08d869833df1_11).applicable = .yes ∧
      (documented check_08d869833df1_11 e check_08d869833df1_11.first ∨ documented check_08d869833df1_11 e check_08d869833df1_11.second) :=
  found_iff check_08d869833df1_11 e
example : tests check_08d869833df1_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
