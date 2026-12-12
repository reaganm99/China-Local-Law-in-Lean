import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十九条（节选）　对在教育教学等方面成绩优异的教师,由人民政府或者有关部门予以表彰和奖励。
机关承办候选逐项核对
-/
def check_95d79d4d917f_19 : Rule :=
  ⟨"对在教育教学等方面成绩优异的教师,", "人民政府", "有关部门", "予以表彰和奖励"⟩
theorem rule_95d79d4d917f_19 (e : Evidence) :
    review check_95d79d4d917f_19 e = .found ↔ (e check_95d79d4d917f_19).applicable = .yes ∧
      (documented check_95d79d4d917f_19 e check_95d79d4d917f_19.first ∨ documented check_95d79d4d917f_19 e check_95d79d4d917f_19.second) :=
  found_iff check_95d79d4d917f_19 e
example : tests check_95d79d4d917f_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三十条（节选）　财政部门及其工作人员未按照本条例规定组织实施预算绩效管理活动的，由其上级行政机关或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_a4cb8e30f921_30 : Rule :=
  ⟨"财政部门及其工作人员未按照本条例规定组织实施预算绩效管理活动的，", "其上级行政机关", "监察机关", "责令改正"⟩
theorem rule_a4cb8e30f921_30 (e : Evidence) :
    review check_a4cb8e30f921_30 e = .found ↔ (e check_a4cb8e30f921_30).applicable = .yes ∧
      (documented check_a4cb8e30f921_30 e check_a4cb8e30f921_30.first ∨ documented check_a4cb8e30f921_30 e check_a4cb8e30f921_30.second) :=
  found_iff check_a4cb8e30f921_30 e
example : tests check_a4cb8e30f921_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
