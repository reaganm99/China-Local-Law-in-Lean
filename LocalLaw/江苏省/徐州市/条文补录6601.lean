import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十四条（节选）　县（市）自然资源和规划主管部门对规划违法行为依法应当作出行政处罚而未作出处罚的，由其本级人民政府或者市自然资源和规划主管部门责令其作出行政处罚。
机关承办候选逐项核对
-/
def check_759c76a728db_44 : Rule :=
  ⟨"县（市）自然资源和规划主管部门对规划违法行为依法应当作出行政处罚而未作出处罚的，", "其本级人民政府", "市自然资源和规划主管部门", "责令其作出行政处罚"⟩
theorem rule_759c76a728db_44 (e : Evidence) :
    review check_759c76a728db_44 e = .found ↔ (e check_759c76a728db_44).applicable = .yes ∧
      (documented check_759c76a728db_44 e check_759c76a728db_44.first ∨ documented check_759c76a728db_44 e check_759c76a728db_44.second) :=
  found_iff check_759c76a728db_44 e
example : tests check_759c76a728db_44 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第十三条（节选）　新建、改建、扩建的城市各类地下管线工程的档案，由工程建设单位或者地下管线专业管理单位按照有关规定收集、保管，
机关承办候选逐项核对
-/
def check_e55ba3290d47_13 : Rule :=
  ⟨"新建、改建、扩建的城市各类地下管线工程的档案，", "工程建设单位", "地下管线专业管理单位", "按照有关规定收集、保管"⟩
theorem rule_e55ba3290d47_13 (e : Evidence) :
    review check_e55ba3290d47_13 e = .found ↔ (e check_e55ba3290d47_13).applicable = .yes ∧
      (documented check_e55ba3290d47_13 e check_e55ba3290d47_13.first ∨ documented check_e55ba3290d47_13 e check_e55ba3290d47_13.second) :=
  found_iff check_e55ba3290d47_13 e
example : tests check_e55ba3290d47_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
