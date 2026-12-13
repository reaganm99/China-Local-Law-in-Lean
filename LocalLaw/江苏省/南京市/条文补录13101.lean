import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十一条（节选）　任何单位和个人都有权对违反第二十八条、第二十九条、第三十条的行为进行批评、劝阻和制止，并向有关单位举报。
并列主体的权利行使
-/
def check_b818cb4a569f_31 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "对违反第二十八条、第二十九条、第三十条的行为进行批评、劝阻和制止，并向有关单位举报"⟩
theorem rule_b818cb4a569f_31 (e : Evidence) :
    assess check_b818cb4a569f_31 e = judge check_b818cb4a569f_31.mode .yes ↔ e.applied check_b818cb4a569f_31.context = .yes ∧
      (∃ c ∈ check_b818cb4a569f_31.categories, e.identity c = .yes) ∧ e.observed check_b818cb4a569f_31.action = .yes :=
  observed_iff check_b818cb4a569f_31 e
example : tests check_b818cb4a569f_31 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第四条（节选）　一切组织和个人对扰乱旅游市场秩序和损害旅游者合法权益的行为，有权向旅游管理等有关部门举报和投诉。
并列主体的权利行使
-/
def check_8467310cf4b0_4 : Rule :=
  ⟨"一切组织和个人对扰乱旅游市场秩序和损害旅游者合法权益的行为，", [.organization, .individual], .right, "向旅游管理等有关部门举报和投诉"⟩
theorem rule_8467310cf4b0_4 (e : Evidence) :
    assess check_8467310cf4b0_4 e = judge check_8467310cf4b0_4.mode .yes ↔ e.applied check_8467310cf4b0_4.context = .yes ∧
      (∃ c ∈ check_8467310cf4b0_4.categories, e.identity c = .yes) ∧ e.observed check_8467310cf4b0_4.action = .yes :=
  observed_iff check_8467310cf4b0_4 e
example : tests check_8467310cf4b0_4 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
