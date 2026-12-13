import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二条（节选）　自然人、法人和非法人组织等诉求人通过12345政务服务便民热线对涉及本市行政区域内的事项提出咨询、求助、投诉、举报、意见建议等，依法由有关机关、单位处理的活动以及热线管理相关工作，适用本条例。
明列经办方与办理记录
-/
def check_40881c0ebe39_2 : Rule :=
  ⟨"自然人、法人和非法人组织等诉求人通过12345政务服务便民热线对涉及本市行政区域内的事项提出咨询、求助、投诉、举报、意见建议等，依法", "有关机关、单位", .listed, "处理的活动以及热线管理相关工作，适用本条例"⟩
theorem rule_40881c0ebe39_2 (e : Evidence) :
    recorded check_40881c0ebe39_2 e = true ↔ e.inScope check_40881c0ebe39_2.context = true ∧
      e.sameMatter = true ∧ required check_40881c0ebe39_2 e :=
  recorded_iff check_40881c0ebe39_2 e
example : tests check_40881c0ebe39_2 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
