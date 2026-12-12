import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十二条（节选）　立法规划和立法计划一般不作调整，在执行过程中需要对个别立法项目进行调整的，由市人民代表大会有关专门委员会或者常务委员会法制工作委员会提出意见，
机关承办候选逐项核对
-/
def check_64a97f9c26ef_12 : Rule :=
  ⟨"立法规划和立法计划一般不作调整，在执行过程中需要对个别立法项目进行调整的，", "市人民代表大会有关专门委员会", "常务委员会法制工作委员会", "提出意见"⟩
theorem rule_64a97f9c26ef_12 (e : Evidence) :
    review check_64a97f9c26ef_12 e = .found ↔ (e check_64a97f9c26ef_12).applicable = .yes ∧
      (documented check_64a97f9c26ef_12 e check_64a97f9c26ef_12.first ∨ documented check_64a97f9c26ef_12 e check_64a97f9c26ef_12.second) :=
  found_iff check_64a97f9c26ef_12 e
example : tests check_64a97f9c26ef_12 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十五条（节选）　国家工作人员违反移风易俗相关规定的，由监察机关或者相关部门处理。
机关承办候选逐项核对
-/
def check_80f7b6d93112_35 : Rule :=
  ⟨"国家工作人员违反移风易俗相关规定的，", "监察机关", "相关部门", "处理"⟩
theorem rule_80f7b6d93112_35 (e : Evidence) :
    review check_80f7b6d93112_35 e = .found ↔ (e check_80f7b6d93112_35).applicable = .yes ∧
      (documented check_80f7b6d93112_35 e check_80f7b6d93112_35.first ∨ documented check_80f7b6d93112_35 e check_80f7b6d93112_35.second) :=
  found_iff check_80f7b6d93112_35 e
example : tests check_80f7b6d93112_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
