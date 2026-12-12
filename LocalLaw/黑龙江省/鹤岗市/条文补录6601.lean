import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第二十七条（节选）　城市公厕行政主管部门及其工作人员违反本办法，由其上级管理部门或者所在单位责令改正；
机关承办候选逐项核对
-/
def check_1f9db7944e8a_27 : Rule :=
  ⟨"城市公厕行政主管部门及其工作人员违反本办法，", "其上级管理部门", "所在单位", "责令改正"⟩
theorem rule_1f9db7944e8a_27 (e : Evidence) :
    review check_1f9db7944e8a_27 e = .found ↔ (e check_1f9db7944e8a_27).applicable = .yes ∧
      (documented check_1f9db7944e8a_27 e check_1f9db7944e8a_27.first ∨ documented check_1f9db7944e8a_27 e check_1f9db7944e8a_27.second) :=
  found_iff check_1f9db7944e8a_27 e
example : tests check_1f9db7944e8a_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第三十三条（节选）　水行政主管部门或者其他有关部门、河道管理单位及其工作人员，不依法履行本条例规定的职责或者违反本条例规定，由本级人民政府或者上级主管部门责令改正，
机关承办候选逐项核对
-/
def check_b1c99735ff53_33 : Rule :=
  ⟨"水行政主管部门或者其他有关部门、河道管理单位及其工作人员，不依法履行本条例规定的职责或者违反本条例规定，", "本级人民政府", "上级主管部门", "责令改正"⟩
theorem rule_b1c99735ff53_33 (e : Evidence) :
    review check_b1c99735ff53_33 e = .found ↔ (e check_b1c99735ff53_33).applicable = .yes ∧
      (documented check_b1c99735ff53_33 e check_b1c99735ff53_33.first ∨ documented check_b1c99735ff53_33 e check_b1c99735ff53_33.second) :=
  found_iff check_b1c99735ff53_33 e
example : tests check_b1c99735ff53_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
