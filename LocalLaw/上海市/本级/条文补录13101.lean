import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十二条（节选）　对侵害妇女合法权益的行为，任何组织和个人都有权予以劝阻、制止或者向有关部门提出控告或者检举。
并列主体的权利行使
-/
def check_60170d42a2fb_62 : Rule :=
  ⟨"对侵害妇女合法权益的行为，任何组织和个人都", [.organization, .individual], .right, "予以劝阻、制止或者向有关部门提出控告或者检举"⟩
theorem rule_60170d42a2fb_62 (e : Evidence) :
    assess check_60170d42a2fb_62 e = judge check_60170d42a2fb_62.mode .yes ↔ e.applied check_60170d42a2fb_62.context = .yes ∧
      (∃ c ∈ check_60170d42a2fb_62.categories, e.identity c = .yes) ∧ e.observed check_60170d42a2fb_62.action = .yes :=
  observed_iff check_60170d42a2fb_62 e
example : tests check_60170d42a2fb_62 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
