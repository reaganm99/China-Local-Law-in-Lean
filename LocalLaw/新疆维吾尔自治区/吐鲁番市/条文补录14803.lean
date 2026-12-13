import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第三十二条（节选）　任何单位和个人有权劝阻、制止、投诉、举报不文明行为，并对文明行为促进工作提出意见建议。
并列主体的权利行使
-/
def check_830dcdfbbb1d_32 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "劝阻、制止、投诉、举报不文明行为，并对文明行为促进工作提出意见建议"⟩
theorem rule_830dcdfbbb1d_32 (e : Evidence) :
    assess check_830dcdfbbb1d_32 e = judge check_830dcdfbbb1d_32.mode .yes ↔ e.applied check_830dcdfbbb1d_32.context = .yes ∧
      (∃ c ∈ check_830dcdfbbb1d_32.categories, e.identity c = .yes) ∧ e.observed check_830dcdfbbb1d_32.action = .yes :=
  observed_iff check_830dcdfbbb1d_32 e
example : tests check_830dcdfbbb1d_32 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
