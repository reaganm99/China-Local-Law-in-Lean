import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十二条（节选）　各代表团审议法规案后，由民族与外事侨务委员会或者法制委员会根据各代表团和有关委员会的审议意见对法规草案进行审议，
机关承办候选逐项核对
-/
def check_8758a9f61eb9_22 : Rule :=
  ⟨"各代表团审议法规案后，", "民族与外事侨务委员会", "法制委员会", "根据各代表团和有关委员会的审议意见对法规草案进行审议"⟩
theorem rule_8758a9f61eb9_22 (e : Evidence) :
    review check_8758a9f61eb9_22 e = .found ↔ (e check_8758a9f61eb9_22).applicable = .yes ∧
      (documented check_8758a9f61eb9_22 e check_8758a9f61eb9_22.first ∨ documented check_8758a9f61eb9_22 e check_8758a9f61eb9_22.second) :=
  found_iff check_8758a9f61eb9_22 e
example : tests check_8758a9f61eb9_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
