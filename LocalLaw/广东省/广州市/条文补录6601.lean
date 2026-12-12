import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十七条（节选）　旅游经营者违反本条例第三十四条第二款、第三十七条第一款、第三十八条、第三十九条、第四十三条、第四十九条第一款、第五十六条第三款规定的，由相关行政管理部门或者司法机关按照有关法律、法规和规章的规定处理。
机关承办候选逐项核对
-/
def check_f7b9a5611aae_57 : Rule :=
  ⟨"旅游经营者违反本条例第三十四条第二款、第三十七条第一款、第三十八条、第三十九条、第四十三条、第四十九条第一款、第五十六条第三款规定的，", "相关行政管理部门", "司法机关", "按照有关法律、法规和规章的规定处理"⟩
theorem rule_f7b9a5611aae_57 (e : Evidence) :
    review check_f7b9a5611aae_57 e = .found ↔ (e check_f7b9a5611aae_57).applicable = .yes ∧
      (documented check_f7b9a5611aae_57 e check_f7b9a5611aae_57.first ∨ documented check_f7b9a5611aae_57 e check_f7b9a5611aae_57.second) :=
  found_iff check_f7b9a5611aae_57 e
example : tests check_f7b9a5611aae_57 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
