import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第三十四条（节选）　国家工作人员在技术市场管理工作中徇私舞弊、收受贿赂、玩忽职守、滥用职权的，由所在单位或者上级机关给予行政处分。
机关承办候选逐项核对
-/
def check_4bb0702fabce_34 : Rule :=
  ⟨"国家工作人员在技术市场管理工作中徇私舞弊、收受贿赂、玩忽职守、滥用职权的，", "所在单位", "上级机关", "给予行政处分"⟩
theorem rule_4bb0702fabce_34 (e : Evidence) :
    review check_4bb0702fabce_34 e = .found ↔ (e check_4bb0702fabce_34).applicable = .yes ∧
      (documented check_4bb0702fabce_34 e check_4bb0702fabce_34.first ∨ documented check_4bb0702fabce_34 e check_4bb0702fabce_34.second) :=
  found_iff check_4bb0702fabce_34 e
example : tests check_4bb0702fabce_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二十九条（节选）　档案管理人员滥用职权、玩忽职守、徇私舞弊，由其所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_0dff670eab84_29 : Rule :=
  ⟨"档案管理人员滥用职权、玩忽职守、徇私舞弊，", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_0dff670eab84_29 (e : Evidence) :
    review check_0dff670eab84_29 e = .found ↔ (e check_0dff670eab84_29).applicable = .yes ∧
      (documented check_0dff670eab84_29 e check_0dff670eab84_29.first ∨ documented check_0dff670eab84_29 e check_0dff670eab84_29.second) :=
  found_iff check_0dff670eab84_29 e
example : tests check_0dff670eab84_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
