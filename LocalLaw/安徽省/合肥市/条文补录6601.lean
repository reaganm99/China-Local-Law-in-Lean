import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五十九条（节选）　违反本条例第三十八条的规定，房屋所有人、使用人擅自改变建设工程规划许可证确定的房屋使用性质的，由城乡规划主管部门或者城市管理部门责令其限期恢复原使用性质，
机关承办候选逐项核对
-/
def check_17f0adbb0342_59 : Rule :=
  ⟨"违反本条例第三十八条的规定，房屋所有人、使用人擅自改变建设工程规划许可证确定的房屋使用性质的，", "城乡规划主管部门", "城市管理部门", "责令其限期恢复原使用性质"⟩
theorem rule_17f0adbb0342_59 (e : Evidence) :
    review check_17f0adbb0342_59 e = .found ↔ (e check_17f0adbb0342_59).applicable = .yes ∧
      (documented check_17f0adbb0342_59 e check_17f0adbb0342_59.first ∨ documented check_17f0adbb0342_59 e check_17f0adbb0342_59.second) :=
  found_iff check_17f0adbb0342_59 e
example : tests check_17f0adbb0342_59 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第六十二条（节选）　违反本条例规定的其他行为，由城乡规划主管部门或者城市管理部门依照法律、法规的规定予以处罚。
机关承办候选逐项核对
-/
def check_17f0adbb0342_62 : Rule :=
  ⟨"违反本条例规定的其他行为，", "城乡规划主管部门", "城市管理部门", "依照法律、法规的规定予以处罚"⟩
theorem rule_17f0adbb0342_62 (e : Evidence) :
    review check_17f0adbb0342_62 e = .found ↔ (e check_17f0adbb0342_62).applicable = .yes ∧
      (documented check_17f0adbb0342_62 e check_17f0adbb0342_62.first ∨ documented check_17f0adbb0342_62 e check_17f0adbb0342_62.second) :=
  found_iff check_17f0adbb0342_62 e
example : tests check_17f0adbb0342_62 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
