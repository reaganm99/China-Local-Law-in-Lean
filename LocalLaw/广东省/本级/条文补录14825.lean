import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第七条（节选）　跨市、县的或者两个以上市、县共同生产作业的渔业水域、滩涂，由共同的上级渔业行政主管部门或者渔政监督管理机构监督管理，
机关承办候选逐项核对
-/
def check_47305c5ca850_7 : Rule :=
  ⟨"跨市、县的或者两个以上市、县共同生产作业的渔业水域、滩涂，", "共同的上级渔业行政主管部门", "渔政监督管理机构", "监督管理"⟩
theorem rule_47305c5ca850_7 (e : Evidence) :
    review check_47305c5ca850_7 e = .found ↔ (e check_47305c5ca850_7).applicable = .yes ∧
      (documented check_47305c5ca850_7 e check_47305c5ca850_7.first ∨ documented check_47305c5ca850_7 e check_47305c5ca850_7.second) :=
  found_iff check_47305c5ca850_7 e
example : tests check_47305c5ca850_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十五条（节选）　本条例规定的行政处罚，由县级以上人民政府渔业行政主管部门或者渔政监督管理机构决定。
机关承办候选逐项核对
-/
def check_47305c5ca850_45 : Rule :=
  ⟨"本条例规定的行政处罚，", "县级以上人民政府渔业行政主管部门", "渔政监督管理机构", "决定"⟩
theorem rule_47305c5ca850_45 (e : Evidence) :
    review check_47305c5ca850_45 e = .found ↔ (e check_47305c5ca850_45).applicable = .yes ∧
      (documented check_47305c5ca850_45 e check_47305c5ca850_45.first ∨ documented check_47305c5ca850_45 e check_47305c5ca850_45.second) :=
  found_iff check_47305c5ca850_45 e
example : tests check_47305c5ca850_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
