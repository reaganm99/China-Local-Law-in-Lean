import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第二十六条（节选）　对危害海绵城市设施的行为，单位和个人有权劝阻、制止并向有关部门举报。
并列主体的权利行使
-/
def check_e854c666f069_26 : Rule :=
  ⟨"对危害海绵城市设施的行为，单位和个人", [.unit, .individual], .right, "劝阻、制止并向有关部门举报"⟩
theorem rule_e854c666f069_26 (e : Evidence) :
    assess check_e854c666f069_26 e = judge check_e854c666f069_26.mode .yes ↔ e.applied check_e854c666f069_26.context = .yes ∧
      (∃ c ∈ check_e854c666f069_26.categories, e.identity c = .yes) ∧ e.observed check_e854c666f069_26.action = .yes :=
  observed_iff check_e854c666f069_26 e
example : tests check_e854c666f069_26 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
