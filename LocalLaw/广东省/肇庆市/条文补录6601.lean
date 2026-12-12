import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第九条（节选）　在七星岩景区保护、利用和管理工作中做出显著成绩的单位和个人，由市人民政府或者有关部门按照有关规定给予表扬和奖励。
机关承办候选逐项核对
-/
def check_ee056cda4e03_9 : Rule :=
  ⟨"在七星岩景区保护、利用和管理工作中做出显著成绩的单位和个人，", "市人民政府", "有关部门", "按照有关规定给予表扬和奖励"⟩
theorem rule_ee056cda4e03_9 (e : Evidence) :
    review check_ee056cda4e03_9 e = .found ↔ (e check_ee056cda4e03_9).applicable = .yes ∧
      (documented check_ee056cda4e03_9 e check_ee056cda4e03_9.first ∨ documented check_ee056cda4e03_9 e check_ee056cda4e03_9.second) :=
  found_iff check_ee056cda4e03_9 e
example : tests check_ee056cda4e03_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
