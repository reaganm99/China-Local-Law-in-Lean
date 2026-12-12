import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十九条（节选）　生态环境主管部门和有关监督管理部门违反本条例规定，有不履行或者不正确履行监督管理职责行为的，由本级人民政府或者上级人民政府有关主管部门责令改正，
机关承办候选逐项核对
-/
def check_104cfee60a20_19 : Rule :=
  ⟨"生态环境主管部门和有关监督管理部门违反本条例规定，有不履行或者不正确履行监督管理职责行为的，", "本级人民政府", "上级人民政府有关主管部门", "责令改正"⟩
theorem rule_104cfee60a20_19 (e : Evidence) :
    review check_104cfee60a20_19 e = .found ↔ (e check_104cfee60a20_19).applicable = .yes ∧
      (documented check_104cfee60a20_19 e check_104cfee60a20_19.first ∨ documented check_104cfee60a20_19 e check_104cfee60a20_19.second) :=
  found_iff check_104cfee60a20_19 e
example : tests check_104cfee60a20_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
