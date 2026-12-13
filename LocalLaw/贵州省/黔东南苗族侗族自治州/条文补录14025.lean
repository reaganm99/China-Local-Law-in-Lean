import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十四条（节选）　任何单位和个人有权对违反本条例的行为进行劝阻、举报和控告。
并列主体的权利行使
-/
def check_5a1b3fc336a1_14 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对违反本条例的行为进行劝阻、举报和控告"⟩
theorem rule_5a1b3fc336a1_14 (e : Evidence) :
    assess check_5a1b3fc336a1_14 e = judge check_5a1b3fc336a1_14.mode .yes ↔ e.applied check_5a1b3fc336a1_14.context = .yes ∧
      (∃ c ∈ check_5a1b3fc336a1_14.categories, e.identity c = .yes) ∧ e.observed check_5a1b3fc336a1_14.action = .yes :=
  observed_iff check_5a1b3fc336a1_14 e
example : tests check_5a1b3fc336a1_14 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第九条（节选）　对于破坏月亮山梯田及其保护设施的行为，任何单位和个人都有权予以劝阻、检举和控告。
并列主体的权利行使
-/
def check_97375c274624_9 : Rule :=
  ⟨"对于破坏月亮山梯田及其保护设施的行为，任何单位和个人都", [.unit, .individual], .right, "予以劝阻、检举和控告"⟩
theorem rule_97375c274624_9 (e : Evidence) :
    assess check_97375c274624_9 e = judge check_97375c274624_9.mode .yes ↔ e.applied check_97375c274624_9.context = .yes ∧
      (∃ c ∈ check_97375c274624_9.categories, e.identity c = .yes) ∧ e.observed check_97375c274624_9.action = .yes :=
  observed_iff check_97375c274624_9 e
example : tests check_97375c274624_9 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
