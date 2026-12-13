import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十七条（节选）　行政机关收费、罚款不依法使用专用票据的，由其上级行政机关或者财政部门责令改正，
机关承办候选逐项核对
-/
def check_f9422a839238_67 : Rule :=
  ⟨"行政机关收费、罚款不依法使用专用票据的，", "其上级行政机关", "财政部门", "责令改正"⟩
theorem rule_f9422a839238_67 (e : Evidence) :
    review check_f9422a839238_67 e = .found ↔ (e check_f9422a839238_67).applicable = .yes ∧
      (documented check_f9422a839238_67 e check_f9422a839238_67.first ∨ documented check_f9422a839238_67 e check_f9422a839238_67.second) :=
  found_iff check_f9422a839238_67 e
example : tests check_f9422a839238_67 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十八条（节选）　行政机关、司法机关及其工作人员索取、收受他人财物，或者谋取其他利益的，由其上级主管机关或者监察机关依法给予行政处分。
机关承办候选逐项核对
-/
def check_f9422a839238_68 : Rule :=
  ⟨"行政机关、司法机关及其工作人员索取、收受他人财物，或者谋取其他利益的，", "其上级主管机关", "监察机关", "依法给予行政处分"⟩
theorem rule_f9422a839238_68 (e : Evidence) :
    review check_f9422a839238_68 e = .found ↔ (e check_f9422a839238_68).applicable = .yes ∧
      (documented check_f9422a839238_68 e check_f9422a839238_68.first ∨ documented check_f9422a839238_68 e check_f9422a839238_68.second) :=
  found_iff check_f9422a839238_68 e
example : tests check_f9422a839238_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
