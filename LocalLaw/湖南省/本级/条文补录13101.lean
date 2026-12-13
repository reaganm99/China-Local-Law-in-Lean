import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十九条（节选）　任何单位和个人在长株潭城市群区域规划范围内进行开发、建设活动，不得违反区域规划，并服从监督管理。
并列主体的禁止行为
-/
def check_e14b7212c4f1_19 : Rule :=
  ⟨"任何单位和个人在长株潭城市群区域规划范围内进行开发、建设活动，", [.unit, .individual], .ban, "违反区域规划，并服从监督管理"⟩
theorem rule_e14b7212c4f1_19 (e : Evidence) :
    assess check_e14b7212c4f1_19 e = judge check_e14b7212c4f1_19.mode .yes ↔ e.applied check_e14b7212c4f1_19.context = .yes ∧
      (∃ c ∈ check_e14b7212c4f1_19.categories, e.identity c = .yes) ∧ e.observed check_e14b7212c4f1_19.action = .yes :=
  observed_iff check_e14b7212c4f1_19 e
example : tests check_e14b7212c4f1_19 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第二十二条（节选）　公民、法人和其他组织对违反本条例和长株潭城市群区域规划的行为，有权向有关人民政府或者其相关行政主管部门举报。
并列主体的权利行使
-/
def check_e14b7212c4f1_22 : Rule :=
  ⟨"公民、法人和其他组织对违反本条例和长株潭城市群区域规划的行为，", [.citizen, .legalPerson, .otherOrganization], .right, "向有关人民政府或者其相关行政主管部门举报"⟩
theorem rule_e14b7212c4f1_22 (e : Evidence) :
    assess check_e14b7212c4f1_22 e = judge check_e14b7212c4f1_22.mode .yes ↔ e.applied check_e14b7212c4f1_22.context = .yes ∧
      (∃ c ∈ check_e14b7212c4f1_22.categories, e.identity c = .yes) ∧ e.observed check_e14b7212c4f1_22.action = .yes :=
  observed_iff check_e14b7212c4f1_22 e
example : tests check_e14b7212c4f1_22 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
