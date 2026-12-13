import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十五条（节选）　对家具、电器等体积较大、整体性强或者需要拆分再处理的大件垃圾，单位和个人应当投放至村（居）民委员会、新村聚居点自主管理委员会指定的堆放收集点，或者通过预约收运服务单位收集。
并列主体的行为义务
-/
def check_e2921eecb814_15 : Rule :=
  ⟨"对家具、电器等体积较大、整体性强或者需要拆分再处理的大件垃圾，单位和个人", [.unit, .individual], .duty, "投放至村（居）民委员会、新村聚居点自主管理委员会指定的堆放收集点，或者通过预约收运服务单位收集"⟩
theorem rule_e2921eecb814_15 (e : Evidence) :
    assess check_e2921eecb814_15 e = judge check_e2921eecb814_15.mode .yes ↔ e.applied check_e2921eecb814_15.context = .yes ∧
      (∃ c ∈ check_e2921eecb814_15.categories, e.identity c = .yes) ∧ e.observed check_e2921eecb814_15.action = .yes :=
  observed_iff check_e2921eecb814_15 e
example : tests check_e2921eecb814_15 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
