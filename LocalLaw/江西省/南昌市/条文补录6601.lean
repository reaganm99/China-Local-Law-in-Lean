import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第四十一条（节选）　违反本条例规定，擅自举办职业学校或者职业培训机构的，由教育行政部门或者劳动行政部门责令限期改正，
机关承办候选逐项核对
-/
def check_d4e08f31507b_41 : Rule :=
  ⟨"违反本条例规定，擅自举办职业学校或者职业培训机构的，", "教育行政部门", "劳动行政部门", "责令限期改正"⟩
theorem rule_d4e08f31507b_41 (e : Evidence) :
    review check_d4e08f31507b_41 e = .found ↔ (e check_d4e08f31507b_41).applicable = .yes ∧
      (documented check_d4e08f31507b_41 e check_d4e08f31507b_41.first ∨ documented check_d4e08f31507b_41 e check_d4e08f31507b_41.second) :=
  found_iff check_d4e08f31507b_41 e
example : tests check_d4e08f31507b_41 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第四条（节选）　符合授予荣誉市民称号条件的，由本市有关单位或者组织推荐，
机关承办候选逐项核对
-/
def check_84a2604601ac_4 : Rule :=
  ⟨"符合授予荣誉市民称号条件的，", "本市有关单位", "组织", "推荐"⟩
theorem rule_84a2604601ac_4 (e : Evidence) :
    review check_84a2604601ac_4 e = .found ↔ (e check_84a2604601ac_4).applicable = .yes ∧
      (documented check_84a2604601ac_4 e check_84a2604601ac_4.first ∨ documented check_84a2604601ac_4 e check_84a2604601ac_4.second) :=
  found_iff check_84a2604601ac_4 e
example : tests check_84a2604601ac_4 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
