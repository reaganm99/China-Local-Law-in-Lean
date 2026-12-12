import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十七条（节选）　违反本条例第二十条规定，建设单位未在该项目的显著位置永久公示绿化用地平面图、面积和限制性规定的，由住房城乡建设主管部门或者城市管理综合执法部门责令限期改正；
机关承办候选逐项核对
-/
def check_861956b7227f_37 : Rule :=
  ⟨"违反本条例第二十条规定，建设单位未在该项目的显著位置永久公示绿化用地平面图、面积和限制性规定的，", "住房城乡建设主管部门", "城市管理综合执法部门", "责令限期改正"⟩
theorem rule_861956b7227f_37 (e : Evidence) :
    review check_861956b7227f_37 e = .found ↔ (e check_861956b7227f_37).applicable = .yes ∧
      (documented check_861956b7227f_37 e check_861956b7227f_37.first ∨ documented check_861956b7227f_37 e check_861956b7227f_37.second) :=
  found_iff check_861956b7227f_37 e
example : tests check_861956b7227f_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十八条（节选）　违反本条例第二十七条、第二十八条、第三十条规定，擅自移植、砍伐树木的，由住房城乡建设主管部门或者城市管理综合执法部门责令改正、赔偿损失，
机关承办候选逐项核对
-/
def check_861956b7227f_38 : Rule :=
  ⟨"违反本条例第二十七条、第二十八条、第三十条规定，擅自移植、砍伐树木的，", "住房城乡建设主管部门", "城市管理综合执法部门", "责令改正、赔偿损失"⟩
theorem rule_861956b7227f_38 (e : Evidence) :
    review check_861956b7227f_38 e = .found ↔ (e check_861956b7227f_38).applicable = .yes ∧
      (documented check_861956b7227f_38 e check_861956b7227f_38.first ∨ documented check_861956b7227f_38 e check_861956b7227f_38.second) :=
  found_iff check_861956b7227f_38 e
example : tests check_861956b7227f_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
