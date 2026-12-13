import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四十五条（节选）　对全民健身设施建设、使用和全民健身活动中的违法行为，任何单位和个人均有权向体育主管部门或者其他有关部门投诉、举报。
并列主体的权利行使
-/
def check_1924b68527be_45 : Rule :=
  ⟨"对全民健身设施建设、使用和全民健身活动中的违法行为，任何单位和个人均", [.unit, .individual], .right, "向体育主管部门或者其他有关部门投诉、举报"⟩
theorem rule_1924b68527be_45 (e : Evidence) :
    assess check_1924b68527be_45 e = judge check_1924b68527be_45.mode .yes ↔ e.applied check_1924b68527be_45.context = .yes ∧
      (∃ c ∈ check_1924b68527be_45.categories, e.identity c = .yes) ∧ e.observed check_1924b68527be_45.action = .yes :=
  observed_iff check_1924b68527be_45 e
example : tests check_1924b68527be_45 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十条（节选）　任何单位和个人对违反本条例规定的行为，有权向地方金融监督管理部门投诉举报。
并列主体的权利行使
-/
def check_3654ed5b08b4_10 : Rule :=
  ⟨"任何单位和个人对违反本条例规定的行为，", [.unit, .individual], .right, "向地方金融监督管理部门投诉举报"⟩
theorem rule_3654ed5b08b4_10 (e : Evidence) :
    assess check_3654ed5b08b4_10 e = judge check_3654ed5b08b4_10.mode .yes ↔ e.applied check_3654ed5b08b4_10.context = .yes ∧
      (∃ c ∈ check_3654ed5b08b4_10.categories, e.identity c = .yes) ∧ e.observed check_3654ed5b08b4_10.action = .yes :=
  observed_iff check_3654ed5b08b4_10 e
example : tests check_3654ed5b08b4_10 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十条（节选）　任何单位或个人在自然保护区内活动，都必须遵守保护区的规定。
并列主体的行为义务
-/
def check_686679d1da66_30 : Rule :=
  ⟨"任何单位或个人在自然保护区内活动，都", [.unit, .individual], .duty, "遵守保护区的规定"⟩
theorem rule_686679d1da66_30 (e : Evidence) :
    assess check_686679d1da66_30 e = judge check_686679d1da66_30.mode .yes ↔ e.applied check_686679d1da66_30.context = .yes ∧
      (∃ c ∈ check_686679d1da66_30.categories, e.identity c = .yes) ∧ e.observed check_686679d1da66_30.action = .yes :=
  observed_iff check_686679d1da66_30 e
example : tests check_686679d1da66_30 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
