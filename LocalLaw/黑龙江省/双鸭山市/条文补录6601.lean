import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第二十三条（节选）　文化广电和旅游主管部门或者其他有关部门工作人员，在赫哲族鱼皮技艺保护利用和传承发展工作中滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，
机关承办候选逐项核对
-/
def check_deaf38dfb11d_23 : Rule :=
  ⟨"文化广电和旅游主管部门或者其他有关部门工作人员，在赫哲族鱼皮技艺保护利用和传承发展工作中滥用职权、玩忽职守、徇私舞弊的，", "本级人民政府", "上级人民政府有关部门", "责令改正"⟩
theorem rule_deaf38dfb11d_23 (e : Evidence) :
    review check_deaf38dfb11d_23 e = .found ↔ (e check_deaf38dfb11d_23).applicable = .yes ∧
      (documented check_deaf38dfb11d_23 e check_deaf38dfb11d_23.first ∨ documented check_deaf38dfb11d_23 e check_deaf38dfb11d_23.second) :=
  found_iff check_deaf38dfb11d_23 e
example : tests check_deaf38dfb11d_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
