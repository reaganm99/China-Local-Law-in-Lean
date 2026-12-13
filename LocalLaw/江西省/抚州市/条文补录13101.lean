import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十五条（节选）　任何单位和个人对违反门前三包管理规定的行为，可以向市、县（区）人民政府城市管理部门或者街道办事处、乡（镇）人民政府投诉、举报。
并列主体的可选行为
-/
def check_8a5e562fd23f_15 : Rule :=
  ⟨"任何单位和个人对违反门前三包管理规定的行为，", [.unit, .individual], .option, "向市、县（区）人民政府城市管理部门或者街道办事处、乡（镇）人民政府投诉、举报"⟩
theorem rule_8a5e562fd23f_15 (e : Evidence) :
    assess check_8a5e562fd23f_15 e = judge check_8a5e562fd23f_15.mode .yes ↔ e.applied check_8a5e562fd23f_15.context = .yes ∧
      (∃ c ∈ check_8a5e562fd23f_15.categories, e.identity c = .yes) ∧ e.observed check_8a5e562fd23f_15.action = .yes :=
  observed_iff check_8a5e562fd23f_15 e
example : tests check_8a5e562fd23f_15 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

end LocalLaw.Supplement
